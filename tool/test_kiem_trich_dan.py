#!/usr/bin/env python3
"""Tự kiểm tool/kiem_trich_dan.py — offline, fixture trong repo, không gọi mạng.

Chạy: python3 tool/test_kiem_trich_dan.py   (CI: bước cổng mã việc của
web-preview.yml chưa có dòng này vì workflow chỉ HUB sửa — xem yêu cầu HUB
trong PR CONTENT-008).
"""
from __future__ import annotations

import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import kiem_trich_dan as ktd  # noqa: E402

FIX = Path(__file__).resolve().parent / "fixtures" / "kiem_trich_dan"
F1 = FIX / "nho_utf8.mul.xml"
F2 = FIX / "nho_utf16.mul.xml"


def van_ban(path: Path) -> str:
    return ktd.chuan_hoa(ktd.xml_sang_chu(ktd.giai_ma_xml(path.read_bytes())))


class DoiChieu(unittest.TestCase):
    """5 ca bắt buộc của phiếu: khớp đủ, thiếu đoạn, sai thứ tự, …pe…, UTF-16."""

    def test_khop_du(self):
        r = ktd.doi_chieu(van_ban(F1), "“Alañhi vo, kālāmā, kaṅkhituṃ alaṃ vicikicchituṃ.”")
        self.assertEqual(r["ket_qua"], "KHỚP")
        self.assertEqual(r["tim"], r["tong"])

    def test_thieu_mot_doan(self):
        r = ktd.doi_chieu(
            van_ban(F1),
            "Alañhi vo, kālāmā, kaṅkhituṃ. … Câu này không có trong file.",
        )
        self.assertEqual(r["ket_qua"], "MỘT PHẦN")
        self.assertEqual(len(r["thieu"]), 1)
        self.assertIn("câu này không có trong file", r["thieu"][0])
        self.assertIn("lệch sau", r["chi_tiet"][0])

    def test_sai_thu_tu(self):
        # File có đoạn A trước đoạn B; fact đưa B trước A → A tìm được,
        # B không còn đứng sau A → mất thứ tự.
        r = ktd.doi_chieu(
            van_ban(F1),
            "Etha tumhe, kālāmā, mā anussavena. … Alañhi vo, kālāmā, kaṅkhituṃ.",
        )
        self.assertEqual(r["ket_qua"], "MỘT PHẦN")
        self.assertEqual(r["tim"], 1)
        self.assertTrue(r["thieu"])

    def test_pe(self):
        fact = "Etha tumhe, kālāmā…pe… mā paramparāya."
        doan = ktd.tach_doan(fact)
        self.assertEqual(len(doan), 2)          # `pe` không thành đoạn
        self.assertNotIn("pe", doan)
        r = ktd.doi_chieu(van_ban(F1), fact)
        self.assertEqual(r["ket_qua"], "KHỚP")

    def test_utf16(self):
        self.assertNotEqual(F2.read_bytes()[:2], F1.read_bytes()[:2])
        r = ktd.doi_chieu(van_ban(F2), "Alañhi vo, kālāmā, kaṅkhituṃ alaṃ vicikicchituṃ.")
        self.assertEqual(r["ket_qua"], "KHỚP")

    def test_so_ke_khong_ngan_doan(self):
        # Số CST 119 nằm giữa hai câu: loại <p rend="hangnum"> thì vẫn KHỚP.
        r = ktd.doi_chieu(
            van_ban(F1),
            "Vamate vudakaṃ nissesaṃ, na tattha parirakkhati. Tatheva yācake disvā, "
            "hīnamukkaṭṭhamajjhime;",
        )
        self.assertEqual(r["ket_qua"], "KHỚP")

    def test_ngat_gach_thanh_mot_tu(self):
        # "sarīṃsapa- <note>…</note> samphassānaṃ" trong CST = một từ ghép.
        r = ktd.doi_chieu(
            van_ban(F1),
            "Ḍaṃsamakasavātātapasarīṃsapasamphassānaṃ paṭighātāya.",
        )
        self.assertEqual(r["ket_qua"], "KHỚP")


class Sandhi(unittest.TestCase):
    def check(self, source, fact, expected="KHỚP"):
        self.assertEqual(ktd.doi_chieu(ktd.chuan_hoa(source), fact)["ket_qua"], expected)

    def test_nti_hai_chieu(self):
        for quote in ["’", "’’", "”", '"', "'"]:
            a = "taṃ tesaṃ maṅgalamuttama" + quote + "nti."
            b = "taṃ tesaṃ maṅgalamuttamaṃ”ti."
            with self.subTest(quote=quote):
                self.check(a, b)
                self.check(b, a)

    def test_i_ti_hai_chieu(self):
        self.check("sammāsamādhī’’ti.", "sammāsamādhi”ti.")
        self.check("sammāsamādhi”ti.", "sammāsamādhī’ti.")

    def test_doan_dung_truoc_ti(self):
        self.check("ayaṃ vuccati sammāsamādhī’’ti.", "ayaṃ vuccati sammāsamādhi.")
        # Không làm hỏng đoạn vốn khớp và kết thúc bằng ī trước ti.
        self.check("evamakkhāyī’’ti.", "evamakkhāyī.")

    def test_khong_che_loi_dau_dai(self):
        for a, b in [("suvaco", "sūvaco"), ("muni", "munī"),
                     ("sammāsamādhi", "sammāsamādhī"),
                     ("kālaṅkareyya", "kālaṃ kareyya")]:
            self.check(a, b, "KHÔNG KHỚP")
            self.check(b, a, "KHÔNG KHỚP")

    def test_khong_tu_bo_ti(self):
        self.check("santo ācikkhate muni.", "santo ācikkhate muni’ti.", "KHÔNG KHỚP")
        self.check("abbhā muttova candimā.", "abbhā muttova candimā’ti.", "KHÔNG KHỚP")
        self.check("maṅgalamuttamanti.", "maṅgalamuttamaṃ”ti.", "KHÔNG KHỚP")

    def test_sandhi_van_giu_thu_tu(self):
        self.check("sammāsamādhī’’ti. paṭhamaṃ.",
                   "paṭhamaṃ … sammāsamādhi”ti.", "MỘT PHẦN")
        self.check("sammāsamādhī’’ti.",
                   "sammāsamādhi”ti … sammāsamādhi”ti", "MỘT PHẦN")


class DocFile(unittest.TestCase):
    def test_note_bi_loai(self):
        # Câu chứa đúng ranh giới quanh <note>: nếu giữ chú thích sẽ KHÔNG KHỚP.
        r = ktd.doi_chieu(
            van_ban(F1),
            "Kaṅkhanīyeva pana vo ṭhāne vicikicchā uppannā.",
        )
        self.assertEqual(r["ket_qua"], "KHỚP")

    def test_khong_khop(self):
        r = ktd.doi_chieu(van_ban(F1), "Một câu hoàn toàn khác không có ở đây.")
        self.assertEqual(r["ket_qua"], "KHÔNG KHỚP")

    def test_giai_ma_utf16_co_bom(self):
        s = ktd.giai_ma_xml(F2.read_bytes())
        self.assertIn("Kālāmasuttaṃ", s)

    def test_giai_ma_utf8(self):
        s = ktd.giai_ma_xml(F1.read_bytes())
        self.assertIn("Kālāmasuttaṃ", s)


class TachVaChuanHoa(unittest.TestCase):
    def test_tach_doan(self):
        self.assertEqual(len(ktd.tach_doan("A…B…C")), 3)
        self.assertEqual(len(ktd.tach_doan("A…pe…B")), 2)
        self.assertEqual(ktd.tach_doan("…A…"), ["a"])   # đoạn rỗng bị bỏ

    def test_chuan_hoa(self):
        # NFC gộp chữ rời; bỏ dấu câu/ngoặc kể cả ‘ ’ “ ”; gộp khoảng trắng.
        self.assertEqual(ktd.chuan_hoa("“Buddhaṃ!”  saraṇaṃ…"), "buddhaṃ saraṇaṃ")
        self.assertEqual(ktd.chuan_hoa("bhagavā’ti"), "bhagavā ti")
        self.assertEqual(ktd.chuan_hoa("É"), "é")


class Nguon(unittest.TestCase):
    def test_doc_source_note_nhieu_khoa(self):
        # dc4: "SN 56.21, 56.11, 56.31 (s0305m)" → 3 citation, 1 mã.
        m = ktd.doc_source_note("… — SN 56.21, 56.11, 56.31 (s0305m), trích …")
        self.assertEqual(m, {"SN 56.21": {"s0305m"}, "SN 56.11": {"s0305m"},
                             "SN 56.31": {"s0305m"}})

    def test_doc_source_note_cst_so(self):
        # dc10: "AN 3.89 (CST [90], s0402m2), DN 16 (s0102m)".
        m = ktd.doc_source_note("— AN 3.89 (CST [90], s0402m2), DN 16 (s0102m), trích")
        self.assertEqual(m, {"AN 3.89": {"s0402m2"}, "DN 16": {"s0102m"}})

    def test_doc_source_note_khp_bang_sn(self):
        # snp1.8: "Khp 9 = Sn 1.8 (CST s0501m)" → cả hai khóa trỏ một mã.
        m = ktd.doc_source_note("— Khp 9 = Sn 1.8 (CST s0501m), trích")
        self.assertEqual(m, {"Khp 9": {"s0501m"}, "Sn 1.8": {"s0501m"}})

    def test_doc_source_note_ten_dai(self):
        # dc14: "Buddhavaṃsa 2 (s0511m; số kệ theo CST)" → khóa 'Bv 2'.
        m = ktd.doc_source_note("— Buddhavaṃsa 2 (s0511m; số kệ theo CST), trích")
        self.assertEqual(m, {"Bv 2": {"s0511m"}})

    def test_doc_source_note_khong_ma(self):
        self.assertEqual(ktd.doc_source_note("Khp 5, đối chiếu qua opentipitaka.org"), {})


class DinhDang(unittest.TestCase):
    bit = {"ref": "AN 3.65 · AN 11.15"}

    def test_van_xuoi_dung(self):
        lv = {"citation": "AN 3.65", "citation_full": "Aṅguttara Nikāya 3.65 · …"}
        self.assertEqual(ktd.dinh_dang_lech(self.bit, lv), [])

    def test_van_xuoi_sai_dang(self):
        lv = {"citation": "AN 3.65 (CST [66])", "citation_full": "…"}
        lech = ktd.dinh_dang_lech(self.bit, lv)
        self.assertTrue(any("SuttaCentral" in x for x in lech))

    def test_ke_thieu_nhan_cst(self):
        lv = {"citation": "Sn 1.1", "citation_full": "Sutta Nipāta 1.1, kệ 1"}
        lech = ktd.dinh_dang_lech({"ref": "Sn 1.1"}, lv)
        self.assertTrue(any("(CST)" in x for x in lech))

    def test_ke_thieu_so_ke(self):
        lv = {"citation": "Sn 2.4", "citation_full": "Sutta Nipāta 2.4 · Khuddakapāṭha 5"}
        lech = ktd.dinh_dang_lech({"ref": "Sn 2.4"}, lv)
        self.assertTrue(any("số kệ" in x for x in lech))

    def test_citation_khong_khop_ref(self):
        lv = {"citation": "SN 46.9", "citation_full": "…"}
        lech = ktd.dinh_dang_lech({"ref": "SN 46.5"}, lv)
        self.assertTrue(any("ref" in x for x in lech))


class ChayToanBo(unittest.TestCase):
    """Chạy end-to-end offline: fetcher giả, ghi báo cáo vào thư mục tạm."""

    BIT = {
        "id": "bitmau",
        "ref": "AN 3.65",
        "source_note": "Pali: CST (VRI) — AN 3.65 (CST s9999m), trích thử.",
        "intelligence_programs": [
            {"level": 1,
             "fact_pali": "“Alañhi vo, kālāmā, kaṅkhituṃ alaṃ vicikicchituṃ.”",
             "citation": "AN 3.65",
             "citation_full": "Aṅguttara Nikāya 3.65 · Kālāma"},
            {"level": 2,
             "fact_pali": "Câu này nằm ngoài nguồn. … Và câu thứ hai cũng vậy.",
             "citation": "AN 3.65",
             "citation_full": "Aṅguttara Nikāya 3.65 · Kālāma"},
        ],
    }

    def goc_mau(self, tmp: str) -> Path:
        root = Path(tmp)
        (root / "assets/data").mkdir(parents=True)
        (root / "assets/data/bitmau.json").write_text(
            json.dumps(self.BIT, ensure_ascii=False), encoding="utf-8")
        return root

    @staticmethod
    def fetcher(code: str) -> bytes:
        if code != "s9999m":
            raise RuntimeError(f"404: {code}")
        return F1.read_bytes()

    def test_chay_khop_va_khong_khop(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = self.goc_mau(tmp)
            rows = ktd.chay(root, Path(tmp) / "cache", fetcher=self.fetcher)
            self.assertEqual(len(rows), 2)
            self.assertEqual(rows[0]["ket_qua"], "KHỚP")
            self.assertEqual(rows[1]["ket_qua"], "KHÔNG KHỚP")

    def test_khong_mo_duoc_nguon(self):
        bit = dict(self.BIT, intelligence_programs=[self.BIT["intelligence_programs"][0]])

        def loi(code: str) -> bytes:
            raise RuntimeError("mạng lỗi: không tải được")

        with tempfile.TemporaryDirectory() as tmp:
            root = self.goc_mau(tmp)
            (root / "assets/data/bitmau.json").write_text(
                json.dumps(bit, ensure_ascii=False), encoding="utf-8")
            rows = ktd.chay(root, Path(tmp) / "cache", fetcher=loi)
            self.assertEqual(rows[0]["ket_qua"], "KHÔNG MỞ ĐƯỢC NGUỒN")
            self.assertIn("mạng lỗi", rows[0]["ghi_chu"])

    def test_ghi_bao_cao(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = self.goc_mau(tmp)
            rows = ktd.chay(root, Path(tmp) / "cache", fetcher=self.fetcher)
            md = ktd.bao_cao(rows, "2026-12-10")
            self.assertIn("chưa có chữ ký học giả", md)
            self.assertIn("| KHỚP | 1 |", md)
            self.assertIn("| KHÔNG KHỚP | 1 |", md)
            self.assertIn("bitmau#1", md)
            out = root / ktd.BAN_BAO_CAO
            out.parent.mkdir(parents=True, exist_ok=True)
            out.write_text(md, encoding="utf-8")
            self.assertTrue(out.exists())


def main() -> int:
    unittest.main(verbosity=2)
    return 0


if __name__ == "__main__":
    sys.exit(main())
