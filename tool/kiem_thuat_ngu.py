#!/usr/bin/env python3
"""Kiểm file rà thuật ngữ (THƯ-21/22, D39).

  python3 tool/kiem_thuat_ngu.py docs/review/thuat_ngu/<MÃ>.md docs/review/thuat_ngu/danh_sach_<AB|CD>.txt

Mỗi khoá trong danh sách phải có đúng một dòng, bắt đầu bằng một trong ba dạng:
  <bit>#<level>: GIỮ — <lý do ngắn>
  <bit>#<level>: ĐỔI: “cụm cũ” → “cụm mới” | nguồn: <file sc-data>, đoạn <n>
  <bit>#<level>: KHÔNG CÓ BẢN MC — <lý do>
"""
from __future__ import annotations

import re
import sys
import unicodedata
from pathlib import Path

LINE = re.compile(r"^\s*(?:[-*]\s*)?`?([a-z][a-z0-9.]*#\d+)`?\s*:\s*(GIỮ|ĐỔI|KHÔNG CÓ BẢN MC)\b(.*)$")


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print(__doc__)
        return 2
    report, listing = Path(argv[0]), Path(argv[1])
    want = [ln.split("\t")[0] for ln in listing.read_text(encoding="utf-8").splitlines()
            if ln.strip() and not ln.startswith("#")]
    seen: dict[str, str] = {}
    errs: list[str] = []
    for n, raw in enumerate(report.read_text(encoding="utf-8").splitlines(), 1):
        m = LINE.match(unicodedata.normalize("NFC", raw))
        if not m:
            continue
        key, kind, rest = m.groups()
        if key in seen:
            errs.append(f"dòng {n}: {key} lặp lại")
        seen[key] = kind
        if key not in want:
            errs.append(f"dòng {n}: {key} không có trong danh sách")
        if kind == "ĐỔI" and ("→" not in rest or "nguồn:" not in rest):
            errs.append(f"dòng {n}: {key} ĐỔI phải có “cũ” → “mới” và 'nguồn:'")
        if kind != "ĐỔI" and not rest.strip(" —-:"):
            errs.append(f"dòng {n}: {key} {kind} thiếu lý do")
    missing = [k for k in want if k not in seen]
    for k in missing:
        errs.append(f"thiếu {k}")
    for e in errs:
        print(f"⚠️  {e}")
    counts = {k: sum(1 for v in seen.values() if v == k) for k in ("GIỮ", "ĐỔI", "KHÔNG CÓ BẢN MC")}
    print(f"{report.name}: {len(seen)}/{len(want)} dòng · " + " · ".join(f"{k} {v}" for k, v in counts.items())
          + f" · {len(errs)} lỗi")
    return 1 if errs else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
