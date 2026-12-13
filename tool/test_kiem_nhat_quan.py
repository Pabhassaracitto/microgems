#!/usr/bin/env python3
"""Test nhỏ cho tool/kiem_nhat_quan.py (THƯ-29, chỉ đọc)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import kiem_nhat_quan as k  # noqa: E402

fails = []


def check(ten, dieu_kien):
    if not dieu_kien:
        fails.append(ten)


# 1) so khớp theo ranh giới từ: "sanh" đứng riêng, không khớp trong từ khác
re_sanh = k.bien_the_regex(["sinh", "sanh"], False)
check("khớp sanh riêng", re_sanh.findall("sát sanh và sanh già") == ["sanh", "sanh"])
check("không khớp trong từ dài", re_sanh.findall("sanhh") == [])

# 2) đề xuất dạng đa số, giữ chữ hoa đầu câu
muc = [
    ("a1", "fact_vi", 1, "Sinh, già, bệnh. Sinh diệt.", ""),
    ("a1", "fact_vi", 2, "Sanh là khổ.", ""),
    ("a1", "fact_vi", 3, "Sanh diệt.", ""),
    ("a1", "name_vi", None, "Kinh A", ""),
]
ds = k.tim_lech(muc)
check("sanh -> sinh", any(d["hien_tai"] == "Sanh" and d["de_xuat"] == "Sinh" for d in ds))
check("hai dòng sanh báo lệch", sum(1 for d in ds if d["hien_tai"].lower() == "sanh") == 2)

# 3) dấu lược khớp Pali thì GIỮ; không khớp thì XEM TAY
muc2 = [
    ("b1", "fact_vi", 1, "Mắt… tai.", "Cakkhu … sotaṃ …pe… ghānaṃ."),
    ("b1", "fact_vi", 2, "Tai… mũi.", "Sotaṃ rūpaṃ."),
]
ds2 = k.tim_lech(muc2)
check("… có lược trong Pali thì GIỮ", any(d["de_xuat"] == "GIỮ" and d["dong"] == "b1#1" for d in ds2))
check("… không có lược thì XEM TAY", any(d["de_xuat"] == "XEM TAY" and d["dong"] == "b1#2" for d in ds2))

# 4) dòng chừa và dòng trích nguyên văn bản Ngài không bị đề xuất sửa chính tả
check("NGUYEN_VAN_MC giữ dc2#3", "dc2#3" in k.NGUYEN_VAN_MC)
check("CHUA có mn2#2, mn7#1, dc11#3", {"mn2#2", "mn7#1", "dc11#3"} <= k.CHUA)

# 5) kho thật: đọc được, không sửa file dữ liệu (chỉ đọc)
muc_that = k.nap_du_lieu()
check("kho thật có fact_vi", any(t == "fact_vi" for _b, t, _l, _x, _p in muc_that))
check("báo cáo sinh được", "CONTENT-029" in k.bao_cao(muc_that))

if fails:
    print("LỖI:", ", ".join(fails))
    sys.exit(1)
print("OK: test_kiem_nhat_quan")
