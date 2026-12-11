#!/usr/bin/env python3
"""Máy kiểm trích dẫn Pali — CONTENT-008-KIEM-TRICH-DAN (bản Verified_Citations_v1).

Kiểm từng `fact_pali` của 154 level trong `assets/data/*.json` có nằm trong
file CST của bài kinh được trích hay không:

  - Tên file CST lấy từ `source_note` của Bit (mã dạng `sXXXXm…`; kệ Sn/Bv có
    mã riêng — đọc kỹ `source_note`). Bit không nêu mã thì ghi rõ suy ra ở đâu,
    không im lặng đoán (xem ``MA_SUY_RA``).
  - File tải **từng file** từ `VipassanaTech/tipitaka-xml` qua `gh api`
    (repo gốc ~860 MB, KHÔNG clone), cache ở `~/.cache/microgems_tipitaka/`.
    File XML **không được commit**.
  - File có khi UTF-8, có khi UTF-16 (khai báo trong header có khi cũ) → tự
    nhận dạng bằng BOM và bằng cách đếm ký tự NUL.
  - Chú thích `<note>` của CST (tham chiếu xen giữa như "(saṃyuttanikāye)",
    biến thể ghi trong ngoặc) bị LOẠI khỏi văn bản đối chiếu: `fact_pali` trích
    văn chính, không trích chú thích biên tập.
  - Thiết bị đánh số của CST — `<p rend="hangnum">`, `<hi rend="paranum">`
    (số kệ/đoạn) — cũng bị LOẠI: đó là số tham khảo, không phải văn kinh;
    `fact_pali` không trích số. Giữ số thì các câu vượt qua ranh giới kệ sẽ
    báo lệch giả.
  - Chuẩn hoá cả hai phía: NFC, chữ thường, bỏ dấu câu và ngoặc (kể cả ‘ ’ “ ”),
    bỏ dấu ngắt `- ` (ngắt dòng/ghi chú trong CST: "sapa- <note>…</note> sam"
    thành "sapasam"), gộp khoảng trắng.
  - `fact_pali` tách đoạn tại `…` và `…pe…`; **mỗi đoạn phải tìm thấy, đúng
    thứ tự** trong file.

Kết quả mỗi dòng: KHỚP · MỘT PHẦN · KHÔNG KHỚP · KHÔNG MỞ ĐƯỢC NGUỒN.
Kiểm thêm định dạng trích dẫn theo D36 §2: văn xuôi (DN/MN/SN/AN) dùng số
SuttaCentral, kệ ghi nhãn "(CST)" và số kệ theo CST, `citation` khớp `ref` của
Bit. Lệch định dạng ghi vào báo cáo cho HUB sửa — **không** sửa `assets/data/**`.

Chạy:
    python3 tool/kiem_trich_dan.py            # 154 level → báo cáo + CSV
    python3 tool/test_kiem_trich_dan.py       # test offline (fixture trong repo)

Chỉ thư viện chuẩn. Báo cáo là **bản máy kiểm, chưa có chữ ký học giả**.
"""
from __future__ import annotations

import argparse
import csv
import json
import re
import subprocess
import sys
import unicodedata
import xml.etree.ElementTree as ET
from datetime import date
from pathlib import Path

ROOT_MAC_DINH = Path(__file__).resolve().parent.parent
THU_MAU = "VipassanaTech/tipitaka-xml"
CACHE_MAC_DINH = Path.home() / ".cache" / "microgems_tipitaka"
BAN_BAO_CAO = Path("docs/review/kiem_trich_dan/Verified_Citations_v1.md")
BAN_CSV = Path("docs/review/kiem_trich_dan/Verified_Citations_v1.csv")

KET_QUA = ("KHỚP", "MỘT PHẦN", "KHÔNG KHỚP", "KHÔNG MỞ ĐƯỢC NGUỒN")

# source_note không nêu mã CST: chỉ dùng bảng suy ra CÓ GHI CHÚ, không đoán im.
# snp2.4: source_note ghi "Khp 5, đối chiếu qua opentipitaka.org +
# VipassanaTech/tipitaka-xml" mà không kèm mã; mã Khp = s0501m rút từ
# source_note của dc1 ("Khp 1 (s0501m)"), snp1.8 ("Khp 9 = Sn 1.8 (CST s0501m)"),
# snp2.1 ("Khp 6 = Sn 2.1 (CST s0501m)") trong cùng bộ dữ liệu.
MA_SUY_RA: dict[str, dict[str, list[str]]] = {
    "snp2.4": {"Sn 2.4": ["s0501m"], "Khp 5": ["s0501m"]},
}

CODE_RE = re.compile(r"s\d{4}m\d*")
NIK_RE = re.compile(
    r"\b(Buddhavaṃsa|Khuddakapāṭha|Sutta Nipāta|Dhammapada|Theragāthā"
    r"|DN|MN|SN|AN|Khp|Sn|Bv|Dhp|Thag|Ud|Iti)\s+(\d+(?:\.\d+)?)"
)
TIEP_RE = re.compile(r"(?:\s*,\s*(\d+(?:\.\d+)?))+")
VAN_XUOI_RE = re.compile(r"^(DN|MN|SN|AN)\s+\d")
KE_RE = re.compile(r"^(Khp|Sn|Bv|Dhp|Thag|Ud|Iti)\b")
KE_CAN_SO_RE = re.compile(r"^(Sn|Bv|Dhp|Thag)\b")

# Đổi tên dài → tên gọn (giữ đúng chữ hoa/thường: Sn ≠ SN).
DOI_TEN = {
    "Buddhavaṃsa": "Bv",
    "Khuddakapāṭha": "Khp",
    "Sutta Nipāta": "Sn",
    "Dhammapada": "Dhp",
    "Theragāthā": "Thag",
}


# ── Chuẩn hoá và tách đoạn ──────────────────────────────────────────────


def chuan_hoa(s: str) -> str:
    """NFC, chữ thường, bỏ dấu câu/ngoặc (kể cả ‘ ’ “ ”), gộp khoảng trắng.

    Dấu ngắt `- ` (ngắt dòng hoặc đứng cạnh chú thích trong CST) được bỏ hẳn
    kèm khoảng trắng theo sau, vì đó là ngắt bản in chứ không phải văn bản:
    "sarīṃsapa- <note>…</note> samphassānaṃ" → "sarīṃsapasamphassānaṃ".
    """
    s = unicodedata.normalize("NFC", s).lower()
    # Chỉ tại ranh giới ngoặc + ti/nti: không bỏ ti hay dấu dài nói chung.
    # a’nti = aṃ”ti; ī’ti = i”ti (sandhi iti).
    s = re.sub(r"a[’”\"']+nti\b", "aṃ ti", s)
    s = re.sub(r"-\s+", "", s)
    s = "".join(ch if ch.isalnum() or ch.isspace() else " " for ch in s)
    return " ".join(s.split())


def tach_doan(fact: str) -> list[str]:
    """Tách `fact_pali` tại `…` và `…pe…` thành các đoạn đã chuẩn hoá.

    `…pe…` là lược trong nguyên bản: bỏ `pe`, các đoạn hai bên vẫn phải tìm
    thấy đúng thứ tự. Đoạn rỗng (do dấu … ở đầu/cuối) bị bỏ.
    """
    parts = re.split(r"…\s*pe\s*…|…", fact)
    return [d for d in (chuan_hoa(p) for p in parts) if d]


# ── Đọc file CST ────────────────────────────────────────────────────────


def giai_ma_xml(data: bytes) -> str:
    """Giải mã bytes XML: UTF-16 (BOM hoặc không BOM) hay UTF-8."""
    if data[:2] in (b"\xff\xfe", b"\xfe\xff"):
        return data.decode("utf-16")
    head = data[:400]
    if head.count(0) > max(8, len(head) // 10):
        # UTF-16 không BOM: chọn chiều lẻ/chẵn cho nhiều chữ cái ASCII nhất.
        tot = None
        diem_tot = -1
        for enc in ("utf-16-le", "utf-16-be"):
            try:
                s = data.decode(enc)
            except UnicodeDecodeError:
                continue
            if "\x00" in s or "�" in s:
                continue
            diem = sum(ch.isascii() and ch.isalpha() for ch in s[:2000])
            if diem > diem_tot:
                tot, diem_tot = s, diem
        if tot is None:
            raise ValueError("UTF-16 không có BOM nhưng không giải mã được")
        return tot
    try:
        return data.decode("utf-8-sig")
    except UnicodeDecodeError:
        return data.decode("utf-16")


def _walk(el: ET.Element) -> str:
    """Gộp text của cây XML, bỏ thiết bị biên tập của CST.

    Loại: `<note>` (chú thích/tham chiếu xen giữa), `<p rend="hangnum">` và
    `<hi rend="paranum">` (số kệ/đoạn tham khảo). Giữ head/p/hi khác.
    """
    if el.tag == "note":
        return ""
    if el.tag == "p" and el.get("rend") == "hangnum":
        return ""
    if el.tag == "hi" and el.get("rend") == "paranum":
        return ""
    parts = [el.text or ""]
    for child in el:
        parts.append(_walk(child))
        parts.append(child.tail or "")
    return "".join(parts)


def xml_sang_chu(xml: str) -> str:
    """XML → chuỗi văn bản đối chiếu (loại <note>, giữ head/p/hi)."""
    try:
        root = ET.fromstring(xml)
    except ET.ParseError:
        # Phòng hờ: gỡ thẻ bằng regex, vẫn loại <note> và số hangnum/paranum.
        xml = re.sub(r"<note[^>]*>.*?</note>", "", xml, flags=re.S | re.I)
        xml = re.sub(r'<p[^>]*rend="hangnum"[^>]*>.*?</p>', "", xml,
                     flags=re.S | re.I)
        xml = re.sub(r'<hi[^>]*rend="paranum"[^>]*>.*?</hi>', "", xml,
                     flags=re.S | re.I)
        return re.sub(r"<[^>]+>", "", xml)
    return _walk(root)


def tai_file(code: str, cache: Path, fetcher=None) -> bytes:
    """Tải `romn/<code>.mul.xml` (gh api, không clone) có cache ở `cache`."""
    path = cache / f"{code}.mul.xml"
    if path.exists() and path.stat().st_size > 0:
        return path.read_bytes()
    if fetcher is not None:
        data = fetcher(code)
    else:
        r = subprocess.run(
            [
                "gh", "api",
                "-H", "Accept: application/vnd.github.raw",
                f"repos/{THU_MAU}/contents/romn/{code}.mul.xml",
            ],
            capture_output=True,
        )
        if r.returncode != 0:
            err = r.stderr.decode("utf-8", "replace").strip().splitlines()
            raise RuntimeError("gh api lỗi: " + (err[-1] if err else "lỗi lạ"))
        data = r.stdout
    if not data:
        raise RuntimeError("nguồn trả về rỗng")
    cache.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)
    return data


# ── Nguồn: source_note → mã CST ────────────────────────────────────────


def ten_cst(ten: str) -> str:
    """Đổi tên dài về tên gọn (Buddhavaṃsa → Bv), giữ chữ hoa/thường."""
    ten = " ".join(ten.split())
    for dai, ngan in DOI_TEN.items():
        if ten.startswith(dai + " ") or ten == dai:
            return ngan + ten[len(dai):]
    return ten


def khoa_trich_dan(cit: str) -> str:
    """Khóa so khớp cho một citation ('Bv 2', 'Sn 1.8', 'AN 3.65'…)."""
    return ten_cst(" ".join((cit or "").split()))


def doan_trong_nhan(nhan: str) -> list[str]:
    """Các citation trong một đoạn text đứng trước mã CST.

    Ví dụ: "SN 56.21, 56.11, 56.31 (" → SN 56.21, SN 56.11, SN 56.31;
           "Khp 9 = Sn 1.8 (CST " → Khp 9, Sn 1.8.
    """
    out: list[str] = []
    for m in NIK_RE.finditer(nhan):
        khoa = khoa_trich_dan(f"{m.group(1)} {m.group(2)}")
        out.append(khoa)
        tiep = TIEP_RE.match(nhan, m.end())
        if tiep:
            for so in re.findall(r"\d+(?:\.\d+)?", tiep.group(0)):
                out.append(khoa_trich_dan(f"{m.group(1)} {so}"))
    return out


def doc_source_note(note: str) -> dict[str, set[str]]:
    """`source_note` → {kho citation: {mã CST}}. Đọc mọi mã `sXXXXm…` trong note."""
    mapping: dict[str, set[str]] = {}
    prev = 0
    for m in CODE_RE.finditer(note):
        nhan = note[prev:m.start()]
        for khoa in doan_trong_nhan(nhan):
            mapping.setdefault(khoa, set()).add(m.group(0))
        prev = m.end()
    return mapping


# ── Đối chiếu và định dạng ──────────────────────────────────────────────


def chi_tiet_lech(van_ban: str, doan: str, pos: int) -> str:
    """Mô tả điểm lệch đầu tiên của `doan` khi tìm từ `pos` trong `van_ban`.

    Tìm đoạn dài nhất của `doan` vẫn khớp, rồi trích bối cảnh fact/file quanh
    ký tự kế tiếp — người đọc thấy ngay chỗ hai bên khác nhau.
    """
    lo, hi = 0, len(doan)
    while lo < hi:
        mid = (lo + hi + 1) // 2
        if van_ban.find(doan[:mid], pos) >= 0:
            lo = mid
        else:
            hi = mid - 1
    if lo == 0:
        return f"không khớp chữ nào: fact {rut_ngan(doan, 50)!r}"
    i = van_ban.find(doan[:lo], pos)
    truoc = rut_ngan(doan[max(0, lo - 18):lo + 32])
    file_s = rut_ngan(van_ban[i + max(0, lo - 18):i + lo + 32])
    return f"lệch sau {lo}/{len(doan)}: fact '…{truoc}' / file '…{file_s}'"


def doi_chieu(van_ban: str, fact: str) -> dict:
    """Tìm từng đoạn của `fact` trong `van_ban` (đã chuẩn hoá), đúng thứ tự."""
    doan = tach_doan(fact)
    if not doan:
        return {"ket_qua": "KHÔNG KHỚP", "thieu": [],
                "chi_tiet": ["fact_pali rỗng sau chuẩn hoá"], "tim": 0, "tong": 0}
    pos = 0
    thieu: list[str] = []
    chi_tiet: list[str] = []
    tim = 0
    for d in doan:
        i = van_ban.find(d, pos)
        end = i + len(d)
        if i < 0:
            # i + iti có thể thành ī’ti. Chỉ cho phép ngay trước ti;
            # đoạn trích kết thúc trước ti cũng hợp lệ (dc5#3).
            words = d.split()
            parts = []
            for j, word in enumerate(words):
                part = re.escape(word)
                if word != "ti" and word.endswith(("i", "ī")):
                    if j + 1 < len(words) and words[j + 1] == "ti":
                        part = part[:-1] + "[iī]"
                    elif j == len(words) - 1:
                        part = part[:-1] + r"[iī](?= ti\b)"
                parts.append(part)
            pattern = " ".join(parts)
            match = re.search(pattern, van_ban[pos:])
            if match:
                i, end = pos + match.start(), pos + match.end()
        if i < 0:
            thieu.append(d)
            chi_tiet.append(chi_tiet_lech(van_ban, d, pos))
        else:
            pos = end
            tim += 1
    if tim == len(doan):
        ket = "KHỚP"
    elif tim == 0:
        ket = "KHÔNG KHỚP"
    else:
        ket = "MỘT PHẦN"
    return {"ket_qua": ket, "thieu": thieu, "chi_tiet": chi_tiet,
            "tim": tim, "tong": len(doan)}


def dinh_dang_lech(bit: dict, lv: dict) -> list[str]:
    """Lệch định dạng trích dẫn theo D36 §2 (không đụng dữ liệu)."""
    lech: list[str] = []
    cit = (lv.get("citation") or "").strip()
    full = (lv.get("citation_full") or "").strip()
    parts = [p.strip() for p in (bit.get("ref") or "").split("·")]
    if cit not in parts:
        lech.append(f"citation `{cit}` không khớp `ref` của Bit")
    if VAN_XUOI_RE.match(cit):
        if not re.fullmatch(r"(DN|MN|SN|AN) \d+(\.\d+)?", cit):
            lech.append("số văn xuôi không theo dạng SuttaCentral (D36 §2)")
    elif KE_RE.match(cit):
        if "(CST)" not in full:
            lech.append("kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)")
        if KE_CAN_SO_RE.match(cit) and "kệ" not in full:
            lech.append("citation_full thiếu số kệ theo CST (D36 §2)")
    return lech


# ── Chạy 154 level ──────────────────────────────────────────────────────


def chay(root: Path, cache: Path, fetcher=None) -> list[dict]:
    """Đọc mọi level trong `root/assets/data`, đối chiếu với file CST."""
    rows: list[dict] = []
    memo: dict[str, str] = {}
    data_dir = root / "assets" / "data"
    for path in sorted(data_dir.glob("*.json")):
        if path.name == "index.json":
            continue
        bit = json.loads(path.read_text(encoding="utf-8"))
        bit_id = bit.get("id", path.stem)
        note_map = doc_source_note(bit.get("source_note") or "")
        for khoa, codes in MA_SUY_RA.get(bit_id, {}).items():
            note_map.setdefault(khoa, set()).update(codes)
        for lv in bit.get("intelligence_programs", []):
            cit = (lv.get("citation") or "").strip()
            khoa = khoa_trich_dan(cit)
            codes = sorted(note_map.get(khoa, []))
            suy_ra = khoa in MA_SUY_RA.get(bit_id, {})
            ghi: list[str] = []
            if suy_ra:
                ghi.append("mã CST suy ra (source_note không nêu mã)")
            ket_qua = ""
            file_ct = ""
            tim = tong = 0
            thieu: list[str] = []
            chi_tiet: list[str] = []
            if not codes:
                ket_qua = "KHÔNG MỞ ĐƯỢC NGUỒN"
                ghi.append(f"không tra được mã CST từ source_note cho `{cit}`")
            else:
                ung_vien: list[tuple[str, dict]] = []
                loi_mo: list[str] = []
                for code in codes:
                    try:
                        if code not in memo:
                            data = tai_file(code, cache, fetcher=fetcher)
                            memo[code] = chuan_hoa(xml_sang_chu(giai_ma_xml(data)))
                        ung_vien.append((code, doi_chieu(memo[code], lv.get("fact_pali") or "")))
                    except Exception as e:  # noqa: BLE001 — lỗi mở nguồn ghi rõ
                        loi_mo.append(f"{code}: {e}")
                if not ung_vien:
                    ket_qua = "KHÔNG MỞ ĐƯỢC NGUỒN"
                    ghi.extend(loi_mo)
                else:
                    # Ưu tiên kết quả tốt nhất (KHỚP > MỘT PHẦN > KHÔNG KHỚP).
                    thu_tu = {k: i for i, k in enumerate(KET_QUA)}
                    ung_vien.sort(key=lambda uc: thu_tu[uc[1]["ket_qua"]])
                    file_ct, kq = ung_vien[0]
                    ket_qua = kq["ket_qua"]
                    tim, tong, thieu = kq["tim"], kq["tong"], kq["thieu"]
                    chi_tiet = kq["chi_tiet"]
                    if loi_mo:
                        ghi.append("mở được: " + ", ".join(sorted(u[0] for u in ung_vien))
                                   + " · lỗi: " + "; ".join(loi_mo))
            lech_dd = dinh_dang_lech(bit, lv)
            if ket_qua == "MỘT PHẦN" and thieu:
                ghi.append("thiếu đoạn: " + " / ".join(rut_ngan(d) for d in thieu))
                if chi_tiet:
                    ghi.append(chi_tiet[0])
            elif ket_qua == "KHÔNG KHỚP":
                ghi.append("không tìm thấy đoạn nào"
                           + (" — " + chi_tiet[0] if chi_tiet else ""))
            ghi.extend(lech_dd)
            rows.append(
                {
                    "dong": f"{bit_id}#{lv.get('level', '?')}",
                    "cit": cit,
                    "file": f"{file_ct} · {tim}/{tong} đoạn" if file_ct else "—",
                    "ket_qua": ket_qua,
                    "ghi_chu": "; ".join(ghi),
                    "_lech_dd": lech_dd,
                }
            )
    return rows


def rut_ngan(s: str, gioi: int = 70) -> str:
    return s if len(s) <= gioi else s[:gioi] + "…"


# ── Báo cáo ─────────────────────────────────────────────────────────────


def dem(rows: list[dict]) -> dict[str, int]:
    out = {k: 0 for k in KET_QUA}
    for r in rows:
        out[r["ket_qua"]] = out.get(r["ket_qua"], 0) + 1
    return out


def bao_cao(rows: list[dict], ngay: str) -> str:
    d = dem(rows)
    tong = len(rows)
    lech_dd = [r for r in rows if r["_lech_dd"]]
    lech_kq = [r for r in rows if r["ket_qua"] != "KHỚP"]
    out: list[str] = []
    out.append("# Verified_Citations_v1 — Máy kiểm trích dẫn Pali "
               f"({tong} level)\n")
    out.append("> **Bản máy kiểm, chưa có chữ ký học giả.**\n")
    out.append(f"> Chạy ngày {ngay}: `python3 tool/kiem_trich_dan.py` · "
               f"test: `python3 tool/test_kiem_trich_dan.py`\n")
    out.append(f"> Nguồn: `{THU_MAU}` — `romn/<mã>.mul.xml`, tải **từng file** "
               "qua `gh api` (không clone), cache ở "
               "`~/.cache/microgems_tipitaka/` (không commit XML).\n")
    out.append("> Quy cách: `fact_pali` tách đoạn tại `…` và `…pe…`; chuẩn hoá "
               "NFC + chữ thường + chuẩn hoá sandhi a’nti/aṃ”ti, ī’ti/i”ti tại ranh giới ngoặc + bỏ dấu câu/ngoặc + gộp khoảng trắng; mỗi đoạn "
               "phải tìm thấy **đúng thứ tự** trong file CST. Loại khỏi văn bản "
               "đối chiếu: chú thích `<note>` và thiết bị đánh số CST "
               "(`<p rend=\"hangnum\">`, `<hi rend=\"paranum\">`) — fact trích "
               "văn chính, không trích chú thích và số tham khảo; dấu ngắt `- ` "
               "bị bỏ kèm khoảng trắng (ngắt bản in).\n")
    out.append("\n## Tóm tắt\n")
    out.append("| Kết quả | Số dòng |\n|---|---|")
    for k in KET_QUA:
        out.append(f"| {k} | {d[k]} |")
    out.append(f"| **Tổng** | **{tong}** |")
    out.append("")
    out.append(f"Kiểm thêm định dạng trích dẫn (D36 §2): **{tong - len(lech_dd)}** "
               f"dòng đúng · **{len(lech_dd)}** dòng lệch (xem mục đề xuất HUB).\n")
    out.append("\n## Bảng chi tiết\n")
    out.append("| bit#level | citation | file CST + đoạn | kết quả | ghi chú |")
    out.append("|---|---|---|---|---|")
    for r in rows:
        cc = r["ghi_chu"].replace("|", "\\|")
        out.append(f"| {r['dong']} | {r['cit']} | {r['file']} | {r['ket_qua']} | {cc} |")
    out.append("\n## Lệch kết quả — cần người mở lại nguồn\n")
    if not lech_kq:
        out.append("Không có: cả %d dòng đều KHỚP." % tong)
    else:
        out.append(f"{len(lech_kq)} dòng chưa phải KHỚP:\n")
        for r in lech_kq:
            out.append(f"- **{r['dong']}** ({r['cit']}) → {r['ket_qua']} — "
                       f"{r['ghi_chu'] or 'xem bảng'}")
    out.append("\n## Lệch định dạng — đề xuất HUB sửa (con không sửa `assets/data/**`)\n")
    if not lech_dd:
        out.append("Không có.")
    else:
        out.append(f"{len(lech_dd)} dòng lệch D36 §2:\n")
        for r in lech_dd:
            out.append(f"- **{r['dong']}** ({r['cit']}): " + "; ".join(r["_lech_dd"]))
        out.append("\nĐề xuất: bổ sung nhãn `(CST)` và số kệ vào `citation_full` "
                   "các dòng kệ (Sn/Bv/Khp…), giữ nguyên `citation`/`ref`.")
    out.append("\n## Cách chạy lại\n")
    out.append("```bash")
    out.append("python3 tool/kiem_trich_dan.py         # ghi báo cáo + CSV này")
    out.append("python3 tool/test_kiem_trich_dan.py    # test offline, fixture trong repo")
    out.append("```")
    out.append("")
    return "\n".join(out)


def ghi_csv(rows: list[dict], path: Path) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    with open(path, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.writer(f)
        w.writerow(["dong", "citation", "file_cst_doan", "ket_qua", "ghi_chu"])
        for r in rows:
            w.writerow([r["dong"], r["cit"], r["file"], r["ket_qua"], r["ghi_chu"]])


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description="Máy kiểm trích dẫn Pali (Verified_Citations_v1)")
    ap.add_argument("--root", type=Path, default=ROOT_MAC_DINH,
                    help="gốc repo (mặc định: nơi chứa tool/)")
    ap.add_argument("--cache", type=Path, default=CACHE_MAC_DINH,
                    help="thư mục cache file CST")
    ap.add_argument("--khong-ghi", action="store_true",
                    help="chỉ in tóm tắt, không ghi báo cáo")
    args = ap.parse_args(argv)

    rows = chay(args.root, args.cache)
    if not rows:
        print("Không đọc được level nào — kiểm lại assets/data.", file=sys.stderr)
        return 1
    d = dem(rows)
    print(f"Đã kiểm {len(rows)} level: "
          + " · ".join(f"{k} {d[k]}" for k in KET_QUA))
    if len(rows) != 154:
        print(f"⚠️ mong đợi 154 dòng, nhận {len(rows)} — dữ liệu đổi?",
              file=sys.stderr)
    lech_dd = sum(1 for r in rows if r["_lech_dd"])
    print(f"Lệch định dạng D36 §2: {lech_dd} dòng (ghi vào báo cáo cho HUB).")
    if not args.khong_ghi:
        md = args.root / BAN_BAO_CAO
        md.parent.mkdir(parents=True, exist_ok=True)
        md.write_text(bao_cao(rows, date.today().isoformat()), encoding="utf-8")
        ghi_csv(rows, args.root / BAN_CSV)
        print(f"Đã ghi {md.relative_to(args.root)} và {BAN_CSV.as_posix()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
