#!/usr/bin/env python3
"""Tự kiểm tool/hoi_dong.py (chạy: python3 tool/test_hoi_dong.py)."""
import csv
import io
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hoi_dong  # noqa: E402
from content_sheet import COLUMNS  # noqa: E402


def make_review(d: Path) -> None:
    rows = {"A": [("snp2.4", 1), ("snp2.4", 2)], "D": [("dc6", 3)]}
    for g, items in rows.items():
        with open(d / f"review_nhom_{g}.csv", "w", encoding="utf-8-sig", newline="") as f:
            w = csv.DictWriter(f, fieldnames=COLUMNS)
            w.writeheader()
            for b, lv in items:
                w.writerow({"bit_id": b, "level": lv, "fact_vi": "x", "qa_status": "self_checked"})


def cell(d: Path, g: str, key: str, col: str) -> str:
    with open(d / f"review_nhom_{g}.csv", encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f):
            if f"{r['bit_id']}#{r['level']}" == key:
                return r[col]
    raise KeyError(key)


class T(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.d = Path(self.tmp.name)
        make_review(self.d)

    def tearDown(self):
        self.tmp.cleanup()

    def vfile(self, name, text):
        p = self.d / name
        p.write_text(text, encoding="utf-8")
        return p

    def run_cli(self, *args):
        buf = io.StringIO()
        with redirect_stdout(buf):
            rc = hoi_dong.main(["--review-dir", str(self.d), *args])
        return rc, buf.getvalue()

    def test_gop_fills_column_across_groups(self):
        f = self.vfile("a.md", "Cột: ai_1\n\nsnp2.4#1: ĐẠT\n- `dc6#3`: SAI: sai số kinh\n")
        rc, out = self.run_cli("gop", str(f))
        self.assertEqual(rc, 0, out)
        self.assertEqual(cell(self.d, "A", "snp2.4#1", "ai_1"), "ĐẠT")
        self.assertEqual(cell(self.d, "D", "dc6#3", "ai_1"), "SAI: sai số kinh")

    def test_missing_column_header_is_error_and_writes_nothing(self):
        f = self.vfile("a.md", "snp2.4#1: ĐẠT\n")
        rc, out = self.run_cli("gop", str(f))
        self.assertEqual(rc, 1)
        self.assertEqual(cell(self.d, "A", "snp2.4#1", "ai_1"), "")

    def test_bad_verdict_word(self):
        f = self.vfile("a.md", "Cột: ai_1\nsnp2.4#1: Tốt\n")
        self.assertEqual(self.run_cli("gop", str(f))[0], 1)

    def test_unknown_key(self):
        f = self.vfile("a.md", "Cột: ai_1\nmn999#1: ĐẠT\n")
        self.assertEqual(self.run_cli("gop", str(f))[0], 1)

    def test_no_overwrite_without_flag(self):
        self.run_cli("gop", str(self.vfile("a.md", "Cột: ai_1\nsnp2.4#1: ĐẠT\n")))
        f2 = self.vfile("b.md", "Cột: ai_1\nsnp2.4#1: SỬA: đổi chữ\n")
        self.assertEqual(self.run_cli("gop", str(f2))[0], 1)
        self.assertEqual(cell(self.d, "A", "snp2.4#1", "ai_1"), "ĐẠT")
        self.assertEqual(self.run_cli("gop", "--ghi-de", str(f2))[0], 0)
        self.assertEqual(cell(self.d, "A", "snp2.4#1", "ai_1"), "SỬA: đổi chữ")

    def test_two_files_same_column_rejected(self):
        f1 = self.vfile("a.md", "Cột: ai_2\nsnp2.4#2: ĐẠT\n")
        f2 = self.vfile("b.md", "Cột: ai_2\nsnp2.4#2: ĐẠT\n")
        rc, out = self.run_cli("gop", str(f1), str(f2))
        self.assertEqual(rc, 1)
        self.assertIn("cùng điền một cột", out)

    def test_dry_run_writes_nothing(self):
        f = self.vfile("a.md", "Cột: ai_1\nsnp2.4#1: ĐẠT\n")
        self.assertEqual(self.run_cli("gop", "--thu", str(f))[0], 0)
        self.assertEqual(cell(self.d, "A", "snp2.4#1", "ai_1"), "")

    def test_po_requires_two_clean_passes(self):
        self.run_cli("gop", str(self.vfile("a.md", "Cột: ai_1\nsnp2.4#1: ĐẠT\nsnp2.4#2: ĐẠT\n")),
                     str(self.vfile("b.md", "Cột: ai_2\nsnp2.4#1: ĐẠT\nsnp2.4#2: SỬA: x\n")))
        lst = self.vfile("po.txt", "snp2.4#1\nsnp2.4#2 x\n")
        rc, out = self.run_cli("po", str(lst))
        self.assertEqual(rc, 0, out)
        self.assertEqual(cell(self.d, "A", "snp2.4#1", "po_xac_nhan"), "x")
        self.assertEqual(cell(self.d, "A", "snp2.4#2", "po_xac_nhan"), "")

    def test_tinh_trang_runs(self):
        rc, out = self.run_cli("tinh-trang")
        self.assertEqual(rc, 0)
        self.assertIn("Tổng", out)


if __name__ == "__main__":
    unittest.main(verbosity=1)
