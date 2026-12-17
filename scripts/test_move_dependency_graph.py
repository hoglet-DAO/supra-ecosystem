#!/usr/bin/env python3
"""Tests for scripts/move_dependency_graph.py (stdlib unittest only)."""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import move_dependency_graph as mdg


class MoveDependencyGraphTests(unittest.TestCase):
    def test_use_targets_simple_and_members(self):
        self.assertEqual(mdg.use_targets("0x1::coin"), ["0x1::coin"])
        self.assertEqual(mdg.use_targets("0x1::coin::Coin"), ["0x1::coin"])
        self.assertEqual(mdg.use_targets("supra_framework::string::String"), ["supra_framework::string"])

    def test_use_targets_groups(self):
        self.assertEqual(
            mdg.use_targets("0x1::{coin, string}"), ["0x1::coin", "0x1::string"]
        )
        self.assertEqual(
            mdg.use_targets("0x1::coin::{Coin, CoinStore}"), ["0x1::coin"]
        )
        self.assertEqual(
            sorted(mdg.use_targets("0x1::{coin::{Coin}, string}")),
            ["0x1::coin", "0x1::string"],
        )

    def test_canonical_resolves_named_address(self):
        named = {"dex": "0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48"}
        self.assertEqual(
            mdg.canonical("dex", "router", named),
            "0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::router",
        )
        self.assertEqual(mdg.canonical("unknown", "router", named), "unknown::router")

    def test_normalize_address(self):
        self.assertEqual(mdg.normalize_address("0x0DC6"), "0xdc6")
        self.assertIsNone(mdg.normalize_address("_"))
        self.assertIsNone(mdg.normalize_address("not-hex"))


if __name__ == "__main__":
    unittest.main()
