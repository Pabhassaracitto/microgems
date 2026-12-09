#!/usr/bin/env python3
"""Gộp kết luận Hội đồng AI (D32) từ các agent Arena vào bảng duyệt.

Mỗi agent thành viên hội đồng (lane CONTENT-0xx-HOIDONG-…) nộp ĐÚNG MỘT file
`docs/review/hoi_dong/<MÃ>.md`, theo mẫu:

    Cột: ai_1
    Nhóm: A, D
    Mô hình: <tên mô hình nếu Arena hiển thị, nếu không thì "không hiển thị">

    snp2.4#1: ĐẠT
    snp2.4#2: SỬA: <đề xuất cụ thể>
    dc6#3: SAI: <lỗi và dẫn chứng>

HUB chạy:

    python3 tool/hoi_dong.py gop docs/review/hoi_dong/<MÃ>.md [...]   # điền cột ai_N
    python3 tool/hoi_dong.py po  danh_sach_po.txt                       # điền po_xac_nhan = x
    python3 tool/hoi_dong.py tinh-trang                                 # đếm theo nhóm
    # rồi với từng bảng đã đổi:
    python3 tool/content_sheet.py import docs/review/review_nhom_X.csv

Luật an toàn:
  - Ô ai_N đã có nội dung KHÁC thì không ghi đè (trừ khi có --ghi-de).
  - Một file chỉ điền một cột; hai file khác nhau không được cùng một cột cho
    cùng một dòng (lỗi), để hai thành viên luôn là hai kết luận độc lập.
  - Mỗi dòng kết luận phải bắt đầu bằng ĐẠT / SỬA / SAI.
  - `po` chỉ đánh x cho dòng đã có ≥ 2 ĐẠT và không có SỬA/SAI.
Mã thoát: 0 = ổn, 1 = có lỗi (không ghi gì), 2 = sai cách gọi.
"""
from __future__ import annotations

import argparse
import csv
import re
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from content_sheet import COUNCIL, COUNCIL_MIN, verdict  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
REVIEW = ROOT / "docs" / "review"
GROUPS = "ABCD"

COL_RE = re.compile(r"^\s*(?:\*\*)?C[oộ]t(?:\*\*)?\s*:\s*`?(ai_[123])`?", re.I)
LINE_RE = re.compile(r"^\s*(?:[-*]\s*)?`?([a-z][a-z0-9.]*)#(\d+)`?\s*:\s*(.+?)\s*$")


def nfc(s: str) -> str:
    return unicodedata.normalize("NFC", s.strip())


def sheet_paths(review: Path) -> dict[str, Path]:
    return {g: review / f"review_nhom_{g}.csv" for g in GROUPS
            if (review / f"review_nhom_{g}.csv").exists()}


def read_sheet(path: Path) -> tuple[list[str], list[dict]]:
    with open(path, encoding="utf-8-sig", newline="") as f:
        r = csv.DictReader(f)
        return list(r.fieldnames or []), list(r)


def write_sheet(path: Path, fields: list[str], rows: list[dict]) -> None:
    with open(path, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        w.writerows(rows)


def parse_verdicts(path: Path) -> tuple[str | None, dict[str, str], list[str]]:
    """(cột, {bit#level: kết luận}, lỗi)."""
    col, got, errs = None, {}, []
    for n, raw in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        m = COL_RE.match(raw)
        if m and col is None:
            col = m.group(1).lower()
            continue
        m = LINE_RE.match(raw)
        if not m:
            continue
        key = f"{m.group(1)}#{int(m.group(2))}"
        text = nfc(m.group(3))
        if verdict(text) is None:
            errs.append(f"{path.name}:{n}: {key} phải bắt đầu bằng ĐẠT / SỬA / SAI")
            continue
        if key in got and got[key] != text:
            errs.append(f"{path.name}:{n}: {key} có 2 kết luận khác nhau trong cùng file")
            continue
        got[key] = text
    if col is None:
        errs.append(f"{path.name}: thiếu dòng 'Cột: ai_1|ai_2|ai_3'")
    if not got:
        errs.append(f"{path.name}: không có dòng kết luận '<bit_id>#<level>: …'")
    return col, got, errs


def load_all(review: Path):
    sheets = {}
    index = {}
    for g, p in sheet_paths(review).items():
        fields, rows = read_sheet(p)
        sheets[g] = (p, fields, rows)
        for row in rows:
            index[f"{nfc(row['bit_id'])}#{int(row['level'])}"] = (g, row)
    return sheets, index


def gop(files: list[Path], review: Path, overwrite: bool = False, dry: bool = False) -> int:
    sheets, index = load_all(review)
    errs: list[str] = []
    plan: list[tuple[str, str, str, str]] = []  # (key, col, text, file)
    claimed: dict[tuple[str, str], str] = {}
    for f in files:
        col, got, e = parse_verdicts(f)
        errs += e
        if col is None:
            continue
        for key, text in got.items():
            if key not in index:
                errs.append(f"{f.name}: {key} không có trong bảng duyệt nào")
                continue
            prev = claimed.get((key, col))
            if prev and prev != f.name:
                errs.append(f"{key} cột {col}: hai file ({prev}, {f.name}) cùng điền một cột")
                continue
            claimed[(key, col)] = f.name
            _, row = index[key]
            old = nfc(row.get(col) or "")
            if old and old != text and not overwrite:
                errs.append(f"{f.name}: {key} cột {col} đã có kết luận khác — dùng --ghi-de nếu thật sự thay")
                continue
            plan.append((key, col, text, f.name))
    if errs:
        for e in errs:
            print(f"❌ {e}")
        print(f"Không ghi gì ({len(errs)} lỗi).")
        return 1
    touched: set[str] = set()
    changed = 0
    for key, col, text, _ in plan:
        g, row = index[key]
        if nfc(row.get(col) or "") != text:
            row[col] = text
            touched.add(g)
            changed += 1
    for f in files:
        col, got, _ = parse_verdicts(f)
        groups = sorted({index[k][0] for k in got if k in index})
        expect = sum(len(sheets[g][2]) for g in groups)
        print(f"• {f.name}: cột {col}, {len(got)}/{expect} dòng của nhóm {', '.join(groups)}")
    if not dry:
        for g in sorted(touched):
            p, fields, rows = sheets[g]
            write_sheet(p, fields, rows)
    print(f"{'(thử) ' if dry else ''}Đã điền {changed} ô; bảng đổi: "
          f"{', '.join(sheets[g][0].name for g in sorted(touched)) or 'không'}")
    for g in sorted(touched):
        print(f"  → python3 tool/content_sheet.py import {sheets[g][0].relative_to(ROOT) if sheets[g][0].is_relative_to(ROOT) else sheets[g][0]}")
    return 0


def votes(row: dict) -> list[str | None]:
    return [verdict(nfc(row.get(c) or "")) for c in COUNCIL if nfc(row.get(c) or "")]


def po(listing: Path, review: Path, dry: bool = False) -> int:
    sheets, index = load_all(review)
    keys = []
    for raw in listing.read_text(encoding="utf-8").splitlines():
        m = re.match(r"^\s*(?:[-*]\s*)?`?([a-z][a-z0-9.]*)#(\d+)", raw)
        if m:
            keys.append(f"{m.group(1)}#{int(m.group(2))}")
    errs, touched, n = [], set(), 0
    for key in keys:
        if key not in index:
            errs.append(f"{key} không có trong bảng duyệt")
            continue
        g, row = index[key]
        v = votes(row)
        if v.count("pass") < COUNCIL_MIN or any(x != "pass" for x in v):
            errs.append(f"{key}: chưa đủ {COUNCIL_MIN} ĐẠT sạch (đang {v or 'trống'}) — PO chưa xác nhận được")
            continue
        if (row.get("po_xac_nhan") or "").strip().lower() != "x":
            row["po_xac_nhan"] = "x"
            touched.add(g)
            n += 1
    for e in errs:
        print(f"⚠️  {e}")
    if not dry:
        for g in sorted(touched):
            p, fields, rows = sheets[g]
            write_sheet(p, fields, rows)
    print(f"{'(thử) ' if dry else ''}PO xác nhận thêm {n} dòng; bỏ qua {len(errs)}.")
    return 1 if errs and not n else 0


def tinh_trang(review: Path) -> int:
    sheets, _ = load_all(review)
    print(f"{'Nhóm':6}{'dòng':>6}{'ai_1':>6}{'ai_2':>6}{'≥2 ĐẠT':>8}{'SỬA':>6}{'SAI':>6}{'PO x':>6}")
    tot = [0] * 7
    for g, (_, _, rows) in sorted(sheets.items()):
        c = [len(rows),
             sum(1 for r in rows if (r.get("ai_1") or "").strip()),
             sum(1 for r in rows if (r.get("ai_2") or "").strip()),
             sum(1 for r in rows if votes(r).count("pass") >= COUNCIL_MIN and all(x == "pass" for x in votes(r))),
             sum(1 for r in rows if "fix" in votes(r) and "fail" not in votes(r)),
             sum(1 for r in rows if "fail" in votes(r)),
             sum(1 for r in rows if (r.get("po_xac_nhan") or "").strip().lower() == "x")]
        tot = [a + b for a, b in zip(tot, c)]
        print(f"{g:6}" + "".join(f"{x:>{w}}" for x, w in zip(c, (6, 6, 6, 8, 6, 6, 6))))
    print(f"{'Tổng':6}" + "".join(f"{x:>{w}}" for x, w in zip(tot, (6, 6, 6, 8, 6, 6, 6))))
    return 0


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--review-dir", type=Path, default=REVIEW, help=argparse.SUPPRESS)
    sub = ap.add_subparsers(dest="cmd", required=True)
    a = sub.add_parser("gop", help="điền cột ai_N từ file kết luận của agent")
    a.add_argument("files", nargs="+", type=Path)
    a.add_argument("--ghi-de", action="store_true")
    a.add_argument("--thu", action="store_true", help="chạy thử, không ghi")
    b = sub.add_parser("po", help="điền po_xac_nhan = x từ danh sách <bit>#<level>")
    b.add_argument("listing", type=Path)
    b.add_argument("--thu", action="store_true")
    sub.add_parser("tinh-trang", help="đếm kết luận theo nhóm")
    args = ap.parse_args(argv)
    if args.cmd == "gop":
        return gop(args.files, args.review_dir, args.ghi_de, args.thu)
    if args.cmd == "po":
        return po(args.listing, args.review_dir, args.thu)
    return tinh_trang(args.review_dir)


if __name__ == "__main__":
    sys.exit(main())
