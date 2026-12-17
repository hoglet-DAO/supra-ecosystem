#!/usr/bin/env python3
"""Build a dependency graph of the Move modules in this repo.

Parses `module` declarations, `use` imports and `friend` declarations from
every .move file, resolves named addresses through each package's Move.toml,
and writes:
  move-graph/graph.json       nodes + edges (machine readable)
  move-graph/graph.html       self-contained interactive force-directed view
  move-graph/GRAPH_REPORT.md  summary (most imported modules, external deps)

stdlib only; requires Python 3.11+ (tomllib).
"""

import argparse
import html
import json
import re
import tomllib
from collections import Counter, defaultdict
from pathlib import Path

MODULE_RE = re.compile(r"^\s*module\s+([A-Za-z_][\w]*|0x[0-9a-fA-F]+)\s*::\s*(\w+)")
USE_RE = re.compile(r"^\s*use\s+([^;]+);")
FRIEND_RE = re.compile(r"^\s*friend\s+([A-Za-z_][\w]*|0x[0-9a-fA-F]+)\s*::\s*(\w+)")
SKIP_DIRS = {".git", "graphify-out", "move-graph", "target", "build"}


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
    return "0x%x" % int(text, 16)


def load_named_addresses(root):
    """Map package dir -> {alias: canonical address}."""
    packages = {}
    for toml_path in sorted(root.rglob("Move.toml")):
        if SKIP_DIRS & set(toml_path.relative_to(root).parts):
            continue
        try:
            data = tomllib.loads(toml_path.read_text(encoding="utf-8"))
        except (OSError, tomllib.TOMLDecodeError):
            continue
        named = {}
        for alias, value in data.get("addresses", {}).items():
            addr = normalize_address(value)
            if addr is not None:
                named[alias] = addr
        packages[toml_path.parent] = named
    return packages


def package_for(path, root, packages):
    """Nearest ancestor package directory of a Move file."""
    current = path.parent
    while current != root.parent:
        if current in packages:
            return current
        current = current.parent
    return root


def resolve(alias, named):
    if alias.startswith("0x"):
        return normalize_address(alias)
    if alias in named:
        return named[alias]
    for key, value in named.items():
        if key.lower() == alias.lower():
            return value
    return None


def canonical(alias, module, named):
    addr = resolve(alias, named)
    prefix = addr if addr else alias
    return f"{prefix}::{module}"


def use_targets(spec):
    """Module paths imported by one `use` spec (handles nested groups)."""
    spec = spec.strip()
    if "{" not in spec:
        parts = [p.strip() for p in spec.split("::")]
        return ["::".join(parts[:2])] if len(parts) >= 2 else []
    prefix, _, rest = spec.partition("{")
    prefix = prefix.rstrip(":")
    inner = rest.rsplit("}", 1)[0]
    items, depth, current = [], 0, ""
    for char in inner:
        if char == "," and depth == 0:
            items.append(current.strip())
            current = ""
            continue
        if char == "{":
            depth += 1
        elif char == "}":
            depth -= 1
        current += char
    if current.strip():
        items.append(current.strip())
    targets = []
    for item in items:
        combined = (prefix + "::" + item) if prefix else item
        if "{" in combined:
            targets.extend(use_targets(combined))
        elif prefix.count("::") == 0 and prefix:
            # use 0x1::{coin, string}; -> modules of the address
            targets.append(prefix + "::" + item.split("::")[0].strip())
        else:
            parts = [p.strip() for p in combined.split("::")]
            if len(parts) >= 2:
                targets.append("::".join(parts[:2]))
    return list(dict.fromkeys(targets))


def is_test_path(path, root):
    rel = path.relative_to(root)
    return "tests" in rel.parts or path.stem.startswith("test_")


def collect(root):
    packages = load_named_addresses(root)
    nodes, edges = {}, Counter()
    for path in sorted(root.rglob("*.move")):
        if SKIP_DIRS & set(path.relative_to(root).parts):
            continue
        named = packages.get(package_for(path, root, packages), {})
        source = None
        for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
            match = MODULE_RE.match(line)
            if match and source is None:
                source = canonical(match.group(1), match.group(2), named)
                nodes.setdefault(source, {"id": source, "file": str(path.relative_to(root)),
                                          "test": is_test_path(path, root)})
                continue
            match = USE_RE.match(line)
            if match and source:
                for target in use_targets(match.group(1)):
                    alias, _, module = target.partition("::")
                    edges[(source, canonical(alias, module, named))] += 1
                continue
            match = FRIEND_RE.match(line)
            if match and source:
                edges[(source, canonical(match.group(1), match.group(2), named))] += 1
    # ensure every edge endpoint is a node
    for source, target in edges:
        nodes.setdefault(source, {"id": source, "file": "", "test": False})
        nodes.setdefault(target, {"id": target, "file": "", "test": False})
    return nodes, edges


def write_html(nodes, edges, out_path):
    data = {
        "nodes": [{"id": n["id"], "test": n["test"]} for n in nodes.values()],
        "links": [{"source": s, "target": t, "weight": w} for (s, t), w in edges.items()],
    }
    payload = json.dumps(data, separators=(",", ":")).replace("</", "<\\/")
    out_path.write_text(HTML_TEMPLATE.replace("__DATA__", payload), encoding="utf-8")


HTML_TEMPLATE = """<!doctype html>
<html><head><meta charset="utf-8"><title>Move dependency graph</title>
<style>
 body{margin:0;background:#0d1117;color:#c9d1d9;font:13px system-ui,sans-serif;overflow:hidden}
 canvas{display:block}
 #hud{position:fixed;top:8px;left:8px;background:#161b22cc;padding:8px 12px;border-radius:6px;line-height:1.5}
 #tip{position:fixed;bottom:8px;left:8px;background:#161b22cc;padding:6px 10px;border-radius:6px;max-width:60vw;display:none}
 input{background:#0d1117;border:1px solid #30363d;color:#c9d1d9;border-radius:4px;padding:3px 6px;width:220px}
</style></head><body>
<canvas id="c"></canvas>
<div id="hud"><b>Move dependency graph</b><br><span id="stats"></span><br>
filter: <input id="q" placeholder="module or package name"></div>
<div id="tip"></div>
<script>
const DATA = __DATA__;
const nodes = DATA.nodes.map(n => Object.assign({}, n, {x: Math.random()*800, y: Math.random()*600, vx:0, vy:0}));
const byId = new Map(nodes.map(n => [n.id, n]));
const links = DATA.links.map(l => Object.assign({}, l, {s: byId.get(l.source), t: byId.get(l.target)})).filter(l => l.s && l.t);
const c = document.getElementById('c'), ctx = c.getContext('2d');
let W, H; function resize(){ W = c.width = innerWidth; H = c.height = innerHeight; }
addEventListener('resize', resize); resize();
document.getElementById('stats').textContent = nodes.length + ' modules, ' + links.length + ' import edges';
let filter = '', hover = null, drag = null;
document.getElementById('q').addEventListener('input', e => filter = e.target.value.toLowerCase());
const visible = n => !filter || n.id.toLowerCase().includes(filter);
function tick(){
  const vis = nodes.filter(visible);
  for (const n of vis){
    let fx = 0, fy = 0;
    for (const m of vis){ if (m === n) continue;
      let dx = n.x-m.x, dy = n.y-m.y, d2 = dx*dx+dy*dy+1;
      if (d2 < 40000){ const d = Math.sqrt(d2); fx += dx/d*80/d; fy += dy/d*80/d; } }
    fx += (W/2-n.x)*0.002; fy += (H/2-n.y)*0.002;
    n.vx = (n.vx+fx)*0.85; n.vy = (n.vy+fy)*0.85;
  }
  for (const l of links){ if (!visible(l.s) || !visible(l.t)) continue;
    let dx = l.t.x-l.s.x, dy = l.t.y-l.s.y, d = Math.sqrt(dx*dx+dy*dy)+1;
    let f = (d-90)*0.02/d; dx*=f; dy*=f;
    l.s.vx += dx; l.s.vy += dy; l.t.vx -= dx; l.t.vy -= dy; }
  for (const n of vis){ if (n === drag) continue; n.x += n.vx; n.y += n.vy; }
}
function draw(){
  ctx.clearRect(0,0,W,H);
  const vis = new Set(nodes.filter(visible));
  ctx.strokeStyle = '#30363d'; ctx.lineWidth = 1;
  for (const l of links){ if (!vis.has(l.s) || !vis.has(l.t)) continue;
    ctx.beginPath(); ctx.moveTo(l.s.x,l.s.y); ctx.lineTo(l.t.x,l.t.y); ctx.stroke(); }
  for (const n of vis){
    const r = n === hover ? 6 : n.test ? 2 : 4;
    ctx.fillStyle = n.test ? '#484f58' : n === hover ? '#f0883e' : '#58a6ff';
    ctx.beginPath(); ctx.arc(n.x,n.y,r,0,7); ctx.fill(); }
}
c.addEventListener('mousemove', e => {
  hover = null;
  for (const n of nodes){ if ((n.x-e.clientX)**2 + (n.y-e.clientY)**2 < 60) hover = n; }
  const tip = document.getElementById('tip');
  if (hover){ tip.style.display = 'block'; tip.textContent = hover.id; } else tip.style.display = 'none';
  if (drag) { drag.x = e.clientX; drag.y = e.clientY; }
});
c.addEventListener('mousedown', () => drag = hover);
c.addEventListener('mouseup', () => drag = null);
(function loop(){ tick(); draw(); requestAnimationFrame(loop); })();
</script></body></html>"""


def write_report(nodes, edges, root, out_path):
    imported = Counter(target for _, target in edges)
    external = Counter(
        target.split("::")[0] for _, target in edges if not nodes.get(target, {}).get("file")
    )
    declared = {n for n in nodes if nodes[n]["file"]}
    lines = [
        "# Move dependency graph",
        "",
        f"- modules declared: {len(declared)}",
        f"- modules referenced but not declared locally: {len(set(nodes) - declared)}",
        f"- import edges: {sum(edges.values())}",
        "",
        "## Most imported modules",
        "",
    ]
    for name, count in imported.most_common(15):
        lines.append(f"- `{name}` ({count})")
    lines += ["", "## External addresses referenced", ""]
    for name, count in external.most_common(15):
        lines.append(f"- `{name}` ({count} imports)")
    out_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", default=".", help="repository root (default: cwd)")
    parser.add_argument("--out", default="move-graph", help="output directory")
    args = parser.parse_args()
    root = Path(args.root).resolve()
    out = root / args.out
    out.mkdir(parents=True, exist_ok=True)
    nodes, edges = collect(root)
    graph = {
        "nodes": sorted(nodes.values(), key=lambda n: n["id"]),
        "edges": [
            {"source": s, "target": t, "weight": w}
            for (s, t), w in sorted(edges.items())
        ],
    }
    (out / "graph.json").write_text(json.dumps(graph, indent=2, ensure_ascii=False), encoding="utf-8")
    write_html(nodes, edges, out / "graph.html")
    write_report(nodes, edges, root, out / "GRAPH_REPORT.md")
    declared = sum(1 for n in nodes.values() if n["file"])
    print(f"wrote {out}/graph.json, graph.html, GRAPH_REPORT.md "
          f"({declared} modules, {len(edges)} edges)")


if __name__ == "__main__":
    main()
