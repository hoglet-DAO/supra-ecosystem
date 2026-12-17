#!/usr/bin/env python3
"""Compare local Move module declarations against Supra mainnet RPC modules.

Requires Python 3.11+ (uses the stdlib ``tomllib``).
"""

import argparse
import json
import re
import sys
import tomllib
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST = Path(__file__).resolve().parent / "protocol_addresses.json"
RPC_BASE = "https://rpc-mainnet.supra.com/rpc/v1"
MODULE_RE = re.compile(r"\bmodule\s+([A-Za-z_][A-Za-z0-9_]*)\s*::\s*([A-Za-z_][A-Za-z0-9_]*)")


def normalize_address(value):
    if not isinstance(value, str):
        return None
    text = value.strip().lower()
    if not text or text == "_":
        return None
    if not text.startswith("0x"):
        text = "0x" + text
    if not re.fullmatch(r"0x[0-9a-f]+", text):
        return None
    return int(text, 16)


def is_test_module(name):
    return (
        name == "test"
        or name.startswith("test_")
        or name.startswith("tests_")
        or name.endswith("_test")
        or name.endswith("_tests")
        or "_test_" in name
    )


def parse_move_toml(path):
    try:
        return tomllib.loads(path.read_text(encoding="utf-8"))
    except (OSError, tomllib.TOMLDecodeError):
        return {}


def collect_local_modules(folder):
    """Map normalized address int -> set of local module names under folder."""
    local = {}
    for toml_path in sorted(folder.rglob("Move.toml")):
        package_dir = toml_path.parent
        data = parse_move_toml(toml_path)
        named = {}
        for name, value in data.get("addresses", {}).items():
            addr = normalize_address(value)
            if addr is not None:
                named[name] = addr
        if not named:
            continue
        sources = package_dir / "sources"
        if not sources.is_dir():
            continue
        for move_path in sorted(sources.rglob("*.move")):
            if "tests" in move_path.relative_to(package_dir).parts:
                continue
            text = move_path.read_text(encoding="utf-8", errors="replace")
            text = re.sub(r"//[^\n]*", "", text)
            for match in MODULE_RE.finditer(text):
                named_addr, module_name = match.groups()
                addr = named.get(named_addr)
                if addr is None or is_test_module(module_name):
                    continue
                local.setdefault(addr, set()).add(module_name)
    return local


def extract_module_names(payload):
    if not isinstance(payload, dict):
        raise ValueError("invalid RPC response: expected a JSON object")
    if "error" in payload:
        raise ValueError(f"RPC error: {payload['error']}")
    block = payload.get("Modules")
    if not isinstance(block, dict):
        raise ValueError("invalid RPC response: missing Modules object")
    items = block.get("modules")
    if not isinstance(items, list):
        raise ValueError("invalid RPC response: Modules.modules is not a list")
    names = []
    for item in items:
        name = None
        if isinstance(item, list) and len(item) >= 2 and isinstance(item[1], dict):
            name = item[1].get("name")
        elif isinstance(item, dict):
            name = item.get("name")
        if not name and isinstance(item, list) and item and isinstance(item[0], str):
            if "::" in item[0]:
                name = item[0].rsplit("::", 1)[1]
        if name:
            names.append(name)
    return names, block.get("cursor")


def fetch_onchain_modules(address):
    modules = set()
    cursor = None
    seen_cursors = set()
    while True:
        url = f"{RPC_BASE}/accounts/{address}/modules"
        if cursor:
            url += "?" + urllib.parse.urlencode({"start": cursor})
        request = urllib.request.Request(
            url,
            headers={"User-Agent": "curl/8.5.0", "Accept": "application/json"},
        )
        with urllib.request.urlopen(request, timeout=30) as response:
            payload = json.load(response)
        names, next_cursor = extract_module_names(payload)
        if not names:
            break
        modules.update(name for name in names if not is_test_module(name))
        if not next_cursor or next_cursor in seen_cursors:
            break
        seen_cursors.add(next_cursor)
        cursor = next_cursor
    return modules


def audit_address(entry, label, address, local):
    result = {
        "protocol": entry["protocol"],
        "folder": entry["folder"],
        "label": label,
        "address": address,
    }
    addr_int = normalize_address(address)
    local_modules = set(local.get(addr_int, set())) if addr_int is not None else set()
    try:
        onchain_modules = fetch_onchain_modules(address)
    except (urllib.error.URLError, urllib.error.HTTPError, OSError, ValueError) as exc:
        result.update({"error": str(exc), "local_count": len(local_modules)})
        return result
    result.update(
        {
            "onchain_count": len(onchain_modules),
            "local_count": len(local_modules),
            "missing": sorted(onchain_modules - local_modules),
            "extra": sorted(local_modules - onchain_modules),
        }
    )
    return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", action="store_true", help="emit JSON output")
    args = parser.parse_args()

    entries = json.loads(MANIFEST.read_text(encoding="utf-8"))
    grouped = {}
    failed = False
    local_cache = {}

    for entry in entries:
        folder = ROOT / entry["folder"]
        if entry["folder"] not in local_cache:
            local_cache[entry["folder"]] = collect_local_modules(folder) if folder.is_dir() else {}
        local = local_cache[entry["folder"]]
        for label, address in entry.get("addresses", {}).items():
            result = audit_address(entry, label, address, local)
            if "error" in result:
                failed = True
            grouped.setdefault(entry["protocol"], []).append(result)

    if args.json:
        print(json.dumps(grouped, indent=2, sort_keys=True))
    else:
        for protocol, results in grouped.items():
            for item in results:
                print(
                    f"{protocol}  {item['folder']}  {item['label']}  {item['address']}"
                    f"  [{item.get('onchain_count', '-')} on-chain / {item['local_count']} local]"
                )
                if "error" in item:
                    print(f"  ERR {item['error']}")
                    continue
                print("  missing (" + str(len(item["missing"])) + "): " + (", ".join(item["missing"]) or "-"))
                print("  extra (" + str(len(item["extra"])) + "): " + (", ".join(item["extra"]) or "-"))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
