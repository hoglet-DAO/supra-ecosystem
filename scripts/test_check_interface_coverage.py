#!/usr/bin/env python3
"""Tests for scripts/check_interface_coverage.py (stdlib unittest only)."""

import io
import json
import sys
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check_interface_coverage as coverage


class FakeResponse(io.BytesIO):
    def __enter__(self):
        return self

    def __exit__(self, *args):
        self.close()


def fake_urlopen(pages, urls):
    remaining = list(pages)

    def _open(request, timeout=30):
        urls.append(request.full_url)
        return FakeResponse(json.dumps(remaining.pop(0)).encode())

    return _open


class CheckInterfaceCoverageTests(unittest.TestCase):
    def test_normalize_address(self):
        canonical = "0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8"
        self.assertEqual(
            coverage.normalize_address("0xDC694898DFF98A1B0447E0992D0413E123EA80DA1021D464A4FBAF0265870D8"),
            int(canonical, 16),
        )
        self.assertEqual(
            coverage.normalize_address("dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8"),
            int(canonical, 16),
        )
        self.assertIsNone(coverage.normalize_address("_"))
        self.assertIsNone(coverage.normalize_address(""))
        self.assertIsNone(coverage.normalize_address("not-hex"))
        self.assertIsNone(coverage.normalize_address(None))

    def test_is_test_module(self):
        for name in ("test", "test_util", "tests_pool", "acl_test", "acl_tests", "poel_test_helpers"):
            self.assertTrue(coverage.is_test_module(name), name)
        for name in ("tick_math", "atest_pool", "latest_pool", "testimony"):
            self.assertFalse(coverage.is_test_module(name), name)

    def test_extract_module_names_real_rpc_shape(self):
        payload = {
            "Modules": {
                "modules": [
                    ["0xabc::poel", {"address": "abc", "name": "poel"}],
                    ["0xabc::config", {"address": "abc", "name": "config"}],
                    ["0xabc::fallback", {"address": "abc"}],
                ],
                "cursor": "cursor-1",
            }
        }
        names, cursor = coverage.extract_module_names(payload)
        self.assertEqual(names, ["poel", "config", "fallback"])
        self.assertEqual(cursor, "cursor-1")

    def test_extract_module_names_fails_closed_on_malformed_payload(self):
        with self.assertRaises(ValueError):
            coverage.extract_module_names({})
        with self.assertRaises(ValueError):
            coverage.extract_module_names({"Modules": None})
        with self.assertRaises(ValueError):
            coverage.extract_module_names({"Modules": {"modules": "nope"}})
        with self.assertRaises(ValueError):
            coverage.extract_module_names({"error": "boom"})

    def test_http_200_error_payload_is_reported_as_error_not_empty_audit(self):
        urls = []
        pages = [{"error": "boom"}]
        with mock.patch.object(coverage.urllib.request, "urlopen", side_effect=fake_urlopen(pages, urls)):
            with self.assertRaises(ValueError):
                coverage.fetch_onchain_modules("0x1")
        local = {1: {"a"}}
        with mock.patch.object(coverage.urllib.request, "urlopen", side_effect=fake_urlopen([{"error": "boom"}], urls)):
            result = coverage.audit_address({"protocol": "p", "folder": "f"}, "label", "0x1", local)
        self.assertIn("error", result)
        self.assertNotIn("extra", result)
        self.assertNotIn("missing", result)

    def test_fetch_onchain_modules_pages_until_empty(self):
        pages = [
            {
                "Modules": {
                    "modules": [
                        ["0x1::a", {"name": "a"}],
                        ["0x1::test_helper", {"name": "test_helper"}],
                    ],
                    "cursor": "c1",
                }
            },
            {
                "Modules": {
                    "modules": [
                        ["0x1::b", {"name": "b"}],
                        ["0x1::c", {"name": "c"}],
                    ],
                    "cursor": "c2",
                }
            },
            {"Modules": {"modules": [], "cursor": "c3"}},
        ]
        urls = []
        with mock.patch.object(coverage.urllib.request, "urlopen", side_effect=fake_urlopen(pages, urls)):
            modules = coverage.fetch_onchain_modules("0x1")
        self.assertEqual(modules, {"a", "b", "c"})
        self.assertEqual(len(urls), 3)
        self.assertTrue(urls[0].endswith("/accounts/0x1/modules"))
        self.assertTrue(urls[1].endswith("/accounts/0x1/modules?start=c1"))
        self.assertTrue(urls[2].endswith("/accounts/0x1/modules?start=c2"))

    def test_fetch_onchain_modules_stops_on_repeated_cursor(self):
        pages = [
            {"Modules": {"modules": [["0x1::a", {"name": "a"}]], "cursor": "same"}},
            {"Modules": {"modules": [["0x1::b", {"name": "b"}]], "cursor": "same"}},
        ]
        urls = []
        with mock.patch.object(coverage.urllib.request, "urlopen", side_effect=fake_urlopen(pages, urls)):
            modules = coverage.fetch_onchain_modules("0x1")
        self.assertEqual(modules, {"a", "b"})
        self.assertEqual(len(urls), 2)

    def test_manifest_addresses_are_canonical_64_hex(self):
        entries = json.loads(coverage.MANIFEST.read_text(encoding="utf-8"))
        for entry in entries:
            for label, address in entry["addresses"].items():
                self.assertRegex(address, r"^0x[0-9a-f]{64}$", f"{entry['folder']} {label}")


if __name__ == "__main__":
    unittest.main()
