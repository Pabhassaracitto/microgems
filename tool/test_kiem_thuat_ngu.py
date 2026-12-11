#!/usr/bin/env python3
"""Test nhỏ cho tool/kiem_thuat_ngu.py."""
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import kiem_thuat_ngu as k  # noqa: E402

with tempfile.TemporaryDirectory() as d:
    lst = Path(d, "ds.txt")
    lst.write_text("# tiêu đề\nmn1#1\tC\tMN 1\nmn1#2\tC\tMN 1\nmn2#1\tC\tMN 2\n", encoding="utf-8")
    ok = Path(d, "ok.md")
    ok.write_text("Mã: X\n\nmn1#1: GIỮ — khớp\nmn1#2: ĐỔI: “a” → “b” | nguồn: mn1.html, đoạn 3 | lệch\n"
                  "mn2#1: KHÔNG CÓ BẢN MC — không có file\n", encoding="utf-8")
    assert k.main([str(ok), str(lst)]) == 0
    bad = Path(d, "bad.md")
    bad.write_text("mn1#1: GIỮ\nmn1#2: ĐỔI: “a” “b”\nmn9#1: GIỮ — x\n", encoding="utf-8")
    assert k.main([str(bad), str(lst)]) == 1
print("test_kiem_thuat_ngu: XANH")
