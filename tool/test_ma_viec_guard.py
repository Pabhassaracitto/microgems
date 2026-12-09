#!/usr/bin/env python3
"""Thử PHÁ cổng ma_viec_guard: mỗi kiểu phá phải ĐỎ (exit 1), phục hồi thì XANH.

Chạy: python3 tool/test_ma_viec_guard.py   (CI: bước ngay sau checkout)
"""
from __future__ import annotations

import contextlib
import io
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import ma_viec_guard as g  # noqa: E402

REPO = Path(__file__).resolve().parent.parent
FILES = [g.SYNC, g.PROMPTS, *sorted(
    p.relative_to(REPO) for p in (REPO / g.LANES).glob("*.md"))]


def run_check(root: Path) -> int:
    with contextlib.redirect_stdout(io.StringIO()), \
            contextlib.redirect_stderr(io.StringIO()):
        return g.main(["--check", "--root", str(root)])


class Base(unittest.TestCase):
    def setUp(self) -> None:
        self.tmp = Path(tempfile.mkdtemp())
        for rel in FILES:
            dst = self.tmp / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy(REPO / rel, dst)

    def tearDown(self) -> None:
        shutil.rmtree(self.tmp)

    def edit(self, rel: Path, old: str, new: str, count: int = 1) -> None:
        p = self.tmp / rel
        s = p.read_text(encoding="utf-8")
        self.assertIn(old, s, f"mẫu phá không khớp: {old[:50]}")
        p.write_text(s.replace(old, new, count), encoding="utf-8")


class TestCheck(Base):
    def test_ban_sach_xanh(self):
        self.assertEqual(run_check(self.tmp), 0)

    def test_thieu_file_van_xanh_va_khong_tu_tao(self):
        empty = Path(tempfile.mkdtemp())
        try:
            self.assertEqual(run_check(empty), 0)
            self.assertFalse((empty / g.SYNC).exists())
        finally:
            shutil.rmtree(empty)

    def test_pha_1_nhan_doi_dong_bang(self):
        p = self.tmp / g.SYNC
        lines = p.read_text(encoding="utf-8").splitlines(keepends=True)
        i = next(k for k, l in enumerate(lines) if l.startswith("| `IMG-001-BIT-49`"))
        lines.insert(i + 1, lines[i])
        p.write_text("".join(lines), encoding="utf-8")
        self.assertEqual(run_check(self.tmp), 1)

    def test_pha_2_khai_bao_lech_1_ky_tu(self):
        self.edit(g.PROMPTS, "Mã việc: WEB-001-OFFLINE-SIZE", "Mã việc: WEB-001-OFFLlNE-SIZE")
        self.assertEqual(run_check(self.tmp), 1)

    def test_pha_3_xoa_cau_xung_danh(self):
        self.edit(g.PROMPTS, "CON NHẬN `TEST-001-ANDROID-CI` — nhánh", "Con nhận việc — nhánh")
        self.assertEqual(run_check(self.tmp), 1)

    def test_pha_4_ma_rac(self):
        self.edit(g.SYNC, "| `HUB-001-ORCHESTRATE` |", "| `XX-1-rac` |")
        self.assertEqual(run_check(self.tmp), 1)

    def test_pha_5_vung_khong_hop_le(self):
        self.edit(g.SYNC, "| `HUB-001-ORCHESTRATE` |", "| `FOO-001-ORCHESTRATE` |")
        self.assertEqual(run_check(self.tmp), 1)

    def test_pha_6_prompt_mo_coi(self):
        p = self.tmp / g.SYNC
        s = p.read_text(encoding="utf-8").splitlines(keepends=True)
        p.write_text("".join(l for l in s if not l.startswith("| `IMG-001-BIT-49`")),
                     encoding="utf-8")
        self.assertEqual(run_check(self.tmp), 1)


class TestPR(Base):
    def pr(self, title: str, body: str, head: str) -> int:
        with contextlib.redirect_stdout(io.StringIO()):
            return 1 if g.check_pr(self.tmp, title, body, head).errors else 0

    H = "arena/ab12cd34-microgems"

    def test_dung(self):
        self.assertEqual(self.pr("IMG-001-BIT-49 — Ảnh 49 Bit",
                                 f"**CON NHẬN `IMG-001-BIT-49` — nhánh `{self.H}`**", self.H), 0)

    def test_khong_backtick_van_dung(self):
        self.assertEqual(self.pr("IMG-001-BIT-49 — Ảnh",
                                 f"CON NHẬN IMG-001-BIT-49 — nhánh {self.H}", self.H), 0)

    def test_lech_nhanh(self):
        self.assertEqual(self.pr("IMG-001-BIT-49 — Ảnh",
                                 "CON NHẬN `IMG-001-BIT-49` — nhánh `arena/ffff0000-microgems`",
                                 self.H), 1)

    def test_lech_ma(self):
        self.assertEqual(self.pr("IMG-001-BIT-49 — Ảnh",
                                 f"CON NHẬN `WEB-001-OFFLINE-SIZE` — nhánh `{self.H}`", self.H), 1)

    def test_thieu_cau_khai(self):
        self.assertEqual(self.pr("IMG-001-BIT-49 — Ảnh", "đã làm xong", self.H), 1)

    def test_mau_chua_dien(self):
        self.assertEqual(self.pr("IMG-001-BIT-49 — Ảnh",
                                 "**CON NHẬN `<MÃ VIỆC>` — nhánh `arena/<sha>-microgems`**",
                                 self.H), 1)

    def test_tieu_de_khong_ma(self):
        self.assertEqual(self.pr("Ảnh 49 Bit",
                                 f"CON NHẬN `IMG-001-BIT-49` — nhánh `{self.H}`", self.H), 1)

    def test_ma_chua_mo(self):
        self.assertEqual(self.pr("IMG-002-ICON — icon",
                                 f"CON NHẬN `IMG-002-ICON` — nhánh `{self.H}`", self.H), 1)


if __name__ == "__main__":
    unittest.main(verbosity=2)
