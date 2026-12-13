#!/usr/bin/env python3
"""Rà nhất quán chữ Việt toàn gói (THƯ-29, CONTENT-029-NHAT-QUAN-VI). CHỈ ĐỌC.

  python3 tool/kiem_nhat_quan.py                 # in báo cáo markdown ra màn hình
  python3 tool/kiem_nhat_quan.py --bao-cao FILE  # ghi báo cáo ra FILE

Quét `fact_vi`, `chu_giai_vi` (mỗi level) và `name_vi` (mỗi bit) trong assets/data/*.json.
Không sửa dữ liệu nào. Mỗi chỗ lệch được xếp loại:
  - CƠ HỌC: chỉ đổi chính tả / dấu câu / dạng viết, không đổi nghĩa (giữ qa_status theo D38);
  - GIỮ: dấu “…” khớp chỗ lược trong fact_pali (D36 §3 không đổi câu);
  - CHỪA: dòng đang chấm vòng 7 (mn2#2, mn7#1, dc11#3). Chỉ ghi nhận, không đề xuất.
Mọi sửa đổi ý (D32) được viết tay trong báo cáo, không sinh tự động ở đây.
"""
from __future__ import annotations

import glob
import json
import os
import re
import sys
import unicodedata
from collections import Counter, defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA_GLOB = os.path.join(ROOT, "assets", "data", "*.json")

# Dòng đang được Hội đồng chấm vòng 7 (THƯ-25/26): không đề xuất (D38).
CHUA = {"mn2#2", "mn7#1", "dc11#3"}

# Dòng trích NGUYÊN VĂN bản dịch HT. Thích Minh Châu (D39, Thầy duyệt thẳng): giữ nguyên
# chính tả của bản trích (ví dụ “sát sanh”), không đề xuất sửa.
NGUYEN_VAN_MC = {"dc2#3", "dc11#3"}

# Bảng cặp biến thể. Mỗi nhóm: (tên, [biến thể], phân biệt hoa-thường?)
# Biến thể so khớp theo ranh giới từ (chữ Việt tính là \w). Cờ False: không phân biệt
# hoa-thường (Sanh = sanh). Cờ True: phân biệt (dùng cho Đức Phật / đức Phật).
NHOM = [
    ("sinh/sanh", ["sinh", "sanh"], False),
    ("Niết-bàn/Niết bàn", ["niết-bàn", "niết bàn"], False),
    ("tỳ-khưu/tỷ-kheo/tỳ kheo", ["tỳ-khưu", "tỳ khưu", "tỷ-kheo", "tỳ-kheo", "tỷ kheo", "tỳ kheo"], False),
    ("Như Lai/Như-lai", ["như lai", "như-lai"], False),
    ("Đức Phật/đức Phật", ["Đức Phật", "đức Phật"], True),
    ("Thế Tôn/Thế-Tôn", ["thế tôn", "thế-tôn"], False),
    ("sa-môn/sa môn", ["sa-môn", "sa môn"], False),
    ("bà-la-môn/bà la môn", ["bà-la-môn", "bà la môn"], False),
]

TRUONG_TEXT = ("fact_vi", "chu_giai_vi")


def nap_du_lieu():
    """Trả về danh sách (bit_id, truong, level|None, văn bản, fact_pali|None)."""
    muc = []
    for path in sorted(glob.glob(DATA_GLOB)):
        if os.path.basename(path) == "index.json":
            continue
        with open(path, encoding="utf-8") as f:
            bit = json.load(f)
        bid = bit["id"]
        muc.append((bid, "name_vi", None, bit.get("name_vi", "") or "", None))
        for p in bit.get("intelligence_programs", []):
            for truong in TRUONG_TEXT:
                muc.append((bid, truong, p["level"], p.get(truong, "") or "", p.get("fact_pali", "") or ""))
    return muc


def ma_dong(bid, level):
    return bid if level is None else f"{bid}#{level}"


def bien_the_regex(bien, ci):
    alt = "|".join(re.escape(b) for b in sorted(bien, key=len, reverse=True))
    flags = 0 if ci else re.IGNORECASE  # ci=True: phân biệt hoa-thường
    return re.compile(r"(?<!\w)(?:" + alt + r")(?!\w)", flags)


def dem_nhom(muc):
    """Đếm biến thể trong từng nhóm. Trả về {tên nhóm: Counter(biến thể -> số lần)}."""
    ket = {}
    for ten, bien, ci in NHOM:
        re_ = bien_the_regex(bien, ci)
        dem = Counter()
        for _bid, _truong, _lv, text, _pali in muc:
            for m in re_.finditer(text):
                dem[m.group() if ci else m.group().lower()] += 1
        ket[ten] = dem
    return ket


def dem_dau(muc):
    dem = Counter()
    for _bid, truong, _lv, text, _pali in muc:
        if truong not in TRUONG_TEXT:
            continue
        dem["… (U+2026)"] += text.count("…")
        dem["... (ba chấm)"] += text.count("...")
        dem["“ ” (ngoặc kép cong)"] += text.count("“") + text.count("”")
        dem['" (ngoặc kép thẳng)'] += text.count('"')
    return dem


def tim_lech(muc):
    """Sinh danh sách chỗ lệch: dict(dong, truong, hien_tai, de_xuat, loai, ly_do)."""
    ds = []
    # 1) biến thể chính tả theo nhóm: đề xuất dạng đa số (bỏ dòng trích nguyên văn MC và dòng chừa)
    for ten, bien, ci in NHOM:
        dem = dem_nhom(muc)[ten]
        if not dem:
            continue
        chuan = max(dem.items(), key=lambda kv: kv[1])[0]
        re_ = bien_the_regex(bien, ci)
        for bid, truong, lv, text, _pali in muc:
            if not re_.search(text):
                continue
            for m in re_.finditer(text):
                cur = m.group()
                if (cur if ci else cur.lower()) == chuan:
                    continue
                if ma_dong(bid, lv) in NGUYEN_VAN_MC:
                    continue
                prop = chuan
                if not ci and cur[:1].isupper():
                    prop = prop[:1].upper() + prop[1:]
                ds.append(dict(dong=ma_dong(bid, lv), truong=truong, hien_tai=cur, de_xuat=prop,
                               loai="CƠ HỌC", ly_do=f"chính tả, nhóm {ten}, dạng đa số “{chuan}”"))
    # 2) dấu ba chấm “…” / “...”: giữ nếu fact_pali có chỗ lược tương ứng
    for bid, truong, lv, text, pali in muc:
        if truong not in TRUONG_TEXT:
            continue
        if "..." in text:
            ds.append(dict(dong=ma_dong(bid, lv), truong=truong, hien_tai="...", de_xuat="…",
                           loai="CƠ HỌC", ly_do="dấu lược chuẩn là “…”"))
        if "…" in text:
            co_luoc = bool(pali) and ("…" in pali or "…pe…" in pali or " pe " in pali)
            ds.append(dict(dong=ma_dong(bid, lv), truong=truong, hien_tai="…",
                           de_xuat="GIỮ" if co_luoc else "XEM TAY",
                           loai="GIỮ" if co_luoc else "ĐỔI Ý?",
                           ly_do="fact_pali có chỗ lược tương ứng" if co_luoc
                           else "không thấy chỗ lược trong Pali, cần người viết câu thay"))
    # 3) ngoặc kép thẳng " trong fact_vi / chu_giai_vi: đề xuất “ ” theo thứ tự mở/đóng
    for bid, truong, lv, text, _pali in muc:
        if truong not in TRUONG_TEXT or '"' not in text:
            continue
        ds.append(dict(dong=ma_dong(bid, lv), truong=truong, hien_tai='"',
                       de_xuat="“ ” (mở/đóng)", loai="CƠ HỌC",
                       ly_do="ngoặc kép thẳng, gói dùng ngoặc cong “ ”"))
    return ds


def bao_cao(muc):
    out = []
    p = out.append
    p("# CONTENT-029 — Báo cáo nhất quán chữ Việt (chỉ đề xuất)")
    p("")
    p("Sinh bởi `python3 tool/kiem_nhat_quan.py` (chỉ đọc, không sửa `assets/data/**`).")
    p("")
    p("## 1. Bảng đếm biến thể")
    p("")
    for ten, dem in dem_nhom(muc).items():
        p(f"**{ten}**: " + (", ".join(f"`{k}` {v}" for k, v in dem.most_common()) or "không có"))
        p("")
    p("**Dấu câu và ngoặc:** " + ", ".join(f"{k} {v}" for k, v in dem_dau(muc).most_common()))
    p("")
    ds = tim_lech(muc)
    chung = [d for d in ds if d["dong"] not in CHUA and d["dong"] not in NGUYEN_VAN_MC]
    p("## 2. Chỗ lệch (không tính dòng đang chấm vòng 7)")
    p("")
    p("| Dòng | Trường | Hiện tại → Đề xuất | Loại | Lý do |")
    p("|---|---|---|---|---|")
    for d in sorted(chung, key=lambda d: (d["dong"], d["truong"], d["hien_tai"])):
        p(f"| {d['dong']} | {d['truong']} | `{d['hien_tai']}` → `{d['de_xuat']}` | {d['loai']} | {d['ly_do']} |")
    p("")
    p("## 3. Dòng chừa (đang chấm vòng 7, D38)")
    p("")
    for d in sorted(ds, key=lambda d: d["dong"]):
        if d["dong"] in CHUA:
            p(f"- {d['dong']} · {d['truong']}: `{d['hien_tai']}` — chỉ ghi nhận, đề xuất sau khi hết vòng.")
    p("")
    p("")
    p("Dòng trích nguyên văn bản HT. Thích Minh Châu (D39), giữ chính tả của bản trích, không đề xuất: "
      + ", ".join(sorted(NGUYEN_VAN_MC)) + ".")
    tong = Counter(d["loai"] for d in chung)
    p("## 4. Tổng")
    p("")
    p(f"- Chỗ lệch cần xem (không tính chừa): {len(chung)}")
    p("- Theo loại: " + ", ".join(f"{k}: {v}" for k, v in tong.most_common()))
    return "\n".join(out) + "\n"


def main(argv):
    muc = nap_du_lieu()
    text = bao_cao(muc)
    if len(argv) == 2 and argv[0] == "--bao-cao":
        with open(argv[1], "w", encoding="utf-8") as f:
            f.write(text)
        print(f"đã ghi {argv[1]}")
        return 0
    if argv:
        print(__doc__)
        return 2
    sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
