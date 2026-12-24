#!/usr/bin/env python3
"""Test cho tool/goi_duyet_po.py (CONTENT-030-GOI-DUYET-PO).

Chạy: python3 tool/test_goi_duyet_po.py
"""
from __future__ import annotations

import hashlib
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import goi_duyet_po as g  # noqa: E402


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


class TestGoiDuyetPo(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.index, cls.data = g.build_all()
        cls.eligible = {
            group: [item["key"] for item in cls.data[group]["items"]]
            for group in g.GROUPS
        }
        cls.total = sum(len(keys) for keys in cls.eligible.values())
        # Đếm độc lập từ CSV (không qua is_eligible): ≥ 2 ĐẠT, không SỬA/SAI,
        # chưa PO x. Số này giảm dần khi Thầy duyệt, nên test không ghim cứng.
        import csv
        cls.expected = {}
        for group in g.GROUPS:
            path = g.REVIEW / f"review_nhom_{group}.csv"
            n = 0
            with open(path, encoding="utf-8-sig", newline="") as f:
                for row in csv.DictReader(f):
                    v = [g.nfc(row.get(c) or "").strip().upper() for c in ("ai_1", "ai_2", "ai_3")]
                    po = g.nfc(row.get("po_xac_nhan") or "").strip().lower()
                    if (sum(x.startswith("ĐẠT") for x in v) >= 2
                            and not any(x.startswith(("SỬA", "SAI")) for x in v)
                            and po not in g.PO_OK):
                        n += 1
            cls.expected[group] = n
        cls.before = {
            path: digest(path)
            for group in g.GROUPS
            for path in (g.REVIEW / f"review_nhom_{group}.csv",)
        }

    # ------------------------------------------------------------------ data
    def test_total_matches_csv(self):
        # v21: 150 dòng; v22 (sau vòng 7): 153 dòng; giảm dần khi PO duyệt.
        self.assertEqual(self.total, sum(self.expected.values()))
        self.assertLessEqual(self.total, 154)

    def test_group_counts(self):
        self.assertEqual(
            {group: len(keys) for group, keys in self.eligible.items()},
            self.expected,
        )

    def test_every_item_is_eligible(self):
        for group, payload in self.data.items():
            for item in payload["items"]:
                self.assertTrue(g.is_eligible(item["row"]), f"{group}: {item['key']}")

    def test_no_item_is_already_approved(self):
        for group, payload in self.data.items():
            for item in payload["items"]:
                po = g.nfc(item["row"].get("po_xac_nhan") or "").lower()
                self.assertNotIn(po, g.PO_OK, f"{group}: {item['key']}")

    def test_no_item_is_only_self_checked(self):
        # Ba dòng chỉ có self_checked (không có kết luận ai_*) không được lọt vào gói.
        only_self = {
            group: {
                g.item_key(row)
                for row in data["rows"]
                if not g.votes(row)
            }
            for group, data in self.data.items()
        }
        for group, payload in self.data.items():
            for item in payload["items"]:
                self.assertNotIn(item["key"], only_self[group], f"{group}: {item['key']}")

    def test_items_have_required_fields(self):
        for group, payload in self.data.items():
            for item in payload["items"]:
                text = "\n".join(item["lines"])
                self.assertIn("- [ ] **", text)
                self.assertIn("**Pali:**", text)
                self.assertIn("**Việt:**", text)
                self.assertIn("**Trích dẫn:**", text)
                self.assertIn("**Hội đồng:**", text)

    def test_package_does_not_modify_sources(self):
        with tempfile.TemporaryDirectory() as tmp:
            g.write_package(Path(tmp), self.index, self.data)
        for group in g.GROUPS:
            self.assertEqual(
                digest(g.REVIEW / f"review_nhom_{group}.csv"),
                self.before[g.REVIEW / f"review_nhom_{group}.csv"],
            )

    # ---------------------------------------------------------------- output
    def test_generate_package(self):
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            stats = g.write_package(out, self.index, self.data)
            files = sorted(out.glob("GOI_DUYET_*.md"))
            self.assertTrue(files)
            n_files = sum(len(g.split_chunks(self.data[gr]["items"])) for gr in g.GROUPS
                          if self.data[gr]["items"])
            self.assertEqual(len(files), n_files)

            count = 0
            for path in files:
                text = path.read_text(encoding="utf-8")
                n = text.count("- [ ]")
                self.assertLessEqual(n, g.MAX_ITEMS, f"{path.name}: {n} dòng")
                self.assertGreater(n, 0, path.name)
                count += n
                self.assertIn("**Hội đồng:**", text)
            self.assertEqual(count, self.total)

            readme = (out / "README.md").read_text(encoding="utf-8")
            self.assertIn(str(self.total), readme)
            for group in g.GROUPS:
                self.assertIn(group, readme)
                sizes = stats[group]["sizes"]
                self.assertEqual(sum(sizes), self.expected[group])
                if sizes:
                    self.assertLessEqual(max(sizes) - min(sizes), 1)  # chia cân bằng

    def test_split_only_when_over_limit(self):
        import math
        for group in g.GROUPS:
            n = len(self.data[group]["items"])
            want = 1 if n <= g.MAX_ITEMS else math.ceil(n / g.MAX_ITEMS)
            self.assertEqual(len(g.split_chunks(self.data[group]["items"])), want, group)
        for group in g.GROUPS:
            for chunk in g.split_chunks(self.data[group]["items"]):
                self.assertLessEqual(len(chunk), g.MAX_ITEMS)

    # --------------------------------------------------------------- listing
    def test_listing_sample_sentence(self):
        keys, warnings = g.build_listing(
            "duyệt hết A trừ snp2.4#7, sn56.11#2", self.data
        )
        self.assertEqual(warnings, [])
        expected = [
            key for key in self.eligible["A"]
            if key not in {"snp2.4#7", "sn56.11#2"}
        ]
        self.assertEqual(keys, expected)

    def test_listing_multiple_groups(self):
        keys, _ = g.build_listing("duyệt hết A, B", self.data)
        self.assertEqual(keys, self.eligible["A"] + self.eligible["B"])

    def test_listing_all_groups(self):
        keys, _ = g.build_listing("duyệt hết", self.data)
        self.assertEqual(keys, sum((self.eligible[group] for group in g.GROUPS), []))

    def test_listing_unknown_exception_is_warned(self):
        keys, warnings = g.build_listing("duyệt hết A trừ snp9.9#1", self.data)
        self.assertEqual(keys, self.eligible["A"])
        self.assertTrue(any("snp9.9#1" in warning for warning in warnings))

    def test_listing_does_not_confuse_keys_with_groups(self):
        groups, excludes = g.parse_approval("duyệt hết A trừ dc2#3")
        self.assertEqual(groups, ["A"])
        self.assertEqual(excludes, ["dc2#3"])

    def test_listing_writes_po_format(self):
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            keys, _, path = g.write_listing(out, "duyệt hết C", self.data)
            self.assertEqual(path, out / "danh_sach_po.txt")
            lines = path.read_text(encoding="utf-8").splitlines()
            self.assertEqual(lines, keys)
            self.assertEqual(lines, self.eligible["C"])
            for line in lines:
                self.assertRegex(line, r"^[a-z][a-z0-9.]*#\d+$")


if __name__ == "__main__":
    unittest.main(verbosity=2)
