#!/usr/bin/env python3
"""Tự kiểm tool/xuat_verified.py — offline, dùng dữ liệu + CSV trong repo.

Chạy: python3 tool/test_xuat_verified.py

Không gọi mạng: kết quả máy kiểm lấy từ
`docs/review/kiem_trich_dan/Verified_Citations_v1.csv` (đã commit). Phần PDF
chỉ chạy khi máy có `reportlab` (và `pypdf` để đọc lại); thiếu thì bỏ qua
bằng `skipTest`, không làm đỏ bộ test của máy không cài thư viện.

Bắt buộc theo phiếu CONTENT-027-VERIFIED-V2: đủ 154 mục · đúng thứ tự theo
`assets/data/index.json` · không thiếu `fact_pali` (nguyên văn) · có ô ký
“Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú” · chạy không cần mạng.
"""
from __future__ import annotations

import ast
import csv
import json
import re
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))
import xuat_verified as xv  # noqa: E402

MD_V2 = ROOT / xv.MD_OUT_TUONG_DOI
PDF_V2 = ROOT / xv.PDF_OUT_TUONG_DOI
O_KY = xv.O_KY


def du_lieu_goc() -> tuple[int, list[dict]]:
    """Đọc thẳng JSON (không qua tool) để đối chiếu độc lập."""
    index = json.loads((ROOT / xv.INDEX_TUONG_DOI).read_text(encoding="utf-8"))
    rows: list[dict] = []
    for rel in index["bits"]:
        bit = json.loads((ROOT / rel).read_text(encoding="utf-8"))
        for lv in bit["intelligence_programs"]:
            rows.append(
                {
                    "dong": f"{bit['id']}#{lv['level']}",
                    "fact_pali": lv["fact_pali"],
                    "fact_vi": lv["fact_vi"],
                    "citation_full": lv["citation_full"],
                }
            )
    return index["version"], rows


VERSION, GOC = du_lieu_goc()
KQ = xv.doc_csv(ROOT / xv.CSV_V1_TUONG_DOI)
MD = xv.build_md(
    xv.doc_index(ROOT)[1], KQ, "2026-12-13", "fada649", VERSION
)


class DocDuLieu(unittest.TestCase):
    def test_du_154_level(self):
        _, entries = xv.doc_index(ROOT)
        self.assertEqual(len(entries), 154)
        self.assertEqual(len(GOC), 154)

    def test_dung_thu_tu_index(self):
        _, entries = xv.doc_index(ROOT)
        self.assertEqual([e["dong"] for e in entries], [g["dong"] for g in GOC])
        # Thứ tự theo index.json, không theo bảng chữ cái: Bit đầu snp2.4.
        self.assertEqual(entries[0]["dong"], "snp2.4#1")
        self.assertEqual(entries[-1]["dong"], "dn31#3")

    def test_khong_thieu_fact_pali(self):
        _, entries = xv.doc_index(ROOT)
        for e in entries:
            with self.subTest(dong=e["dong"]):
                self.assertTrue(e["fact_pali"].strip())
                self.assertTrue(e["fact_vi"].strip())
                self.assertTrue(e["citation_full"].strip())

    def test_csv_v1_la_nguon_offline(self):
        self.assertTrue((ROOT / xv.CSV_V1_TUONG_DOI).exists())
        self.assertEqual(len(KQ), 154)
        self.assertEqual(
            {k: v["ket_qua"] for k, v in KQ.items()},
            {k: "KHỚP" for k in KQ},
        )

    def test_khong_can_mang(self):
        # Đường chính chỉ đọc CSV trong repo; máy kiểm (cần mạng) là dự phòng.
        kq = xv.lay_ket_qua_may(ROOT, ROOT / xv.CSV_V1_TUONG_DOI)
        self.assertEqual(len(kq), 154)
        # Module chỉ import thư viện chuẩn ở cấp đầu file (reportlab import
        # trong build_pdf, chỉ gọi khi xuất PDF).
        cay = ast.parse((Path(__file__).parent / "xuat_verified.py")
                        .read_text(encoding="utf-8"))
        for nut in cay.body:
            if isinstance(nut, (ast.Import, ast.ImportFrom)):
                ten = getattr(nut, "module", None) or nut.names[0].name
                self.assertNotIn(ten.split(".")[0], {"reportlab", "fpdf", "requests"})


class BanMarkdown(unittest.TestCase):
    def test_du_154_muc_dung_thu_tu(self):
        heads = re.findall(r"^### (\S+#\d+) — ", MD, flags=re.M)
        self.assertEqual(len(heads), 154)
        self.assertEqual(heads, [g["dong"] for g in GOC])

    def test_pali_nguyen_van_khong_doi(self):
        for g in GOC:
            with self.subTest(dong=g["dong"]):
                self.assertIn(g["fact_pali"], MD)
                self.assertIn(g["fact_vi"], MD)

    def test_co_o_ky_cho_tung_muc(self):
        self.assertEqual(MD.count(f"{O_KY}: "), 154)
        self.assertIn("Học giả Pali", MD)
        self.assertIn("☐ đúng ☐ cần sửa", MD)

    def test_trang_dau_va_trang_ky_cuoi(self):
        self.assertIn(xv.DONG_BAN_NHAP, MD)                    # BẢN NHÁP
        self.assertIn("Phạm vi và nguồn", MD)
        self.assertIn("VipassanaTech/tipitaka-xml", MD)        # nguồn CST
        self.assertIn(f"version {VERSION}", MD)                # phiên bản gói
        self.assertIn("commit Git đã xuất", MD)
        self.assertIn("Quy cách so khớp (chép từ v1)", MD)
        self.assertEqual(MD.count("## Trang ký cuối"), 1)
        self.assertIn("Học giả Pali", MD)
        self.assertIn("Pabhassara Citto", MD)
        for nhan in ("Họ và tên", "Chữ ký", "Ngày ký"):
            self.assertIn(nhan, MD)

    def test_tom_tat_khop_v1(self):
        self.assertIn("| KHỚP | 154 |", MD)
        self.assertIn("| **Tổng** | **154** |", MD)
        self.assertIn("Không có dòng nào lệch", MD)


class DongLechKhongBiGiau(unittest.TestCase):
    def test_dong_khong_khop_in_dam_va_ghi_ro(self):
        kq = dict(KQ)
        kq["mn2#2"] = dict(kq["mn2#2"], ket_qua="MỘT PHẦN",
                           ghi_chu="thiếu đoạn 2")
        md = xv.build_md(xv.doc_index(ROOT)[1], kq, "2026-12-13", "abc1234",
                         VERSION)
        self.assertIn("**MỘT PHẦN** ⚠️", md)
        self.assertIn("**1 dòng chưa phải KHỚP**", md)
        self.assertIn("| MỘT PHẦN | 1 |", md)
        self.assertIn("- **mn2#2** → **MỘT PHẦN**", md)
        # Đếm kết quả: 153 KHỚP + 1 lệch.
        d = xv.dem_ket_qua(xv.doc_index(ROOT)[1], kq)
        self.assertEqual(d["KHỚP"], 153)
        self.assertEqual(d["MỘT PHẦN"], 1)

    def test_thieu_ket_qua_thi_khong_mo_duoc_nguon(self):
        kq = dict(KQ)
        kq.pop("mn2#2")
        md = xv.build_md(xv.doc_index(ROOT)[1], kq, "2026-12-13", "abc1234",
                         VERSION)
        d = xv.dem_ket_qua(xv.doc_index(ROOT)[1], kq)
        self.assertEqual(d["KHÔNG MỞ ĐƯỢC NGUỒN"], 1)
        self.assertIn("| KHÔNG MỞ ĐƯỢC NGUỒN | 1 |", md)


class BanPdf(unittest.TestCase):
    """Chỉ chạy khi có reportlab; PDF phải ≤ 2 MB và đủ 154 mục."""

    def setUp(self):
        try:
            import reportlab  # noqa: F401
        except ImportError:
            self.skipTest("máy không có reportlab — bỏ qua phần PDF")

    def test_pdf_du_154_muc_va_o_ky(self):
        _, entries = xv.doc_index(ROOT)
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp) / "v2.pdf"
            xv.build_pdf(entries, KQ, "2026-12-13", "fada649", VERSION, out, ROOT)
            self.assertTrue(out.exists())
            self.assertLessEqual(out.stat().st_size, xv.GIOI_HAN_PDF)
            try:
                from pypdf import PdfReader
            except ImportError:
                return  # không đọc lại được thì thôi, đã kiểm dung lượng
            pages = [p.extract_text() or "" for p in PdfReader(str(out)).pages]
        txt = " ".join(pages)
        self.assertGreater(len(pages), 50)
        # Bỏ dòng đầu/cuối trang (bị chen vào giữa chữ khi trích xuất).
        txt = re.sub(
            r"MicroGems — Verified_Citations_v2 — BẢN NHÁP — CHƯA CÓ CHỮ KÝ"
            r"|commit \S+ · index\.json v\d+|Trang \d+|\d{4}-\d{2}-\d{2}",
            " ", txt,
        )
        gon = re.sub(r"\s+", " ", txt)
        self.assertEqual(len(re.findall(r"\b(?:\w[\w.]*#\d+)\b", gon)), 154)
        # 154 ô ký (có dấu ":" sau đó) + 1 lần nhắc ở phần "Cách ký" trang đầu.
        self.assertEqual(gon.count(O_KY + ": "), 154)
        self.assertEqual(gon.count(O_KY), 155)
        # Dòng "BẢN NHÁP" chỉ ở trang đầu; đầu/cuối trang đã bị bỏ ở trên.
        self.assertEqual(gon.count(xv.DONG_BAN_NHAP), 1)
        for g in GOC:
            with self.subTest(dong=g["dong"]):
                self.assertIn(re.sub(r"\s+", " ", g["fact_pali"]), gon)
        for c in "āīūṃṅñṭḍṇḷ":
            self.assertIn(c, gon)
        self.assertIn("Trang ký cuối", gon)
        self.assertIn("Pabhassara Citto", gon)


class TepTrongRepo(unittest.TestCase):
    """Nếu đã xuất bản trong repo thì kiểm nhanh tính chất của file đã commit."""

    def test_md_da_xuat_co_154_muc(self):
        if not MD_V2.exists():
            self.skipTest("chưa xuất Verified_Citations_v2.md")
        md = MD_V2.read_text(encoding="utf-8")
        self.assertEqual(len(re.findall(r"^### (\S+#\d+) — ", md, flags=re.M)),
                         154)
        self.assertIn(xv.DONG_BAN_NHAP, md)

    def test_pdf_da_xuat_nho_hon_2mb(self):
        if not PDF_V2.exists():
            self.skipTest("chưa xuất Verified_Citations_v2.pdf")
        self.assertLessEqual(PDF_V2.stat().st_size, xv.GIOI_HAN_PDF)


if __name__ == "__main__":
    unittest.main(verbosity=2)
