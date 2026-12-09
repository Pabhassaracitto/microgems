#!/usr/bin/env python3
"""Cổng máy cho giao thức khớp lệnh (docs/project/MA-VIEC-KHOP-LENH.md).

Hai chế độ:

  python3 tool/ma_viec_guard.py --check [--root DIR]
      Kiểm sổ AGENT-SYNC + PROMPTS + phiếu lane. Chạy trên MỌI push (CI web-preview,
      ngay sau checkout, trước Flutter). 5 phép kiểm:
        1. mã trùng trong bảng AGENT-SYNC
        2. mã sai dạng / vùng không hợp lệ
        3. mã mồ côi (prompt hoặc phiếu không có dòng trong bảng; prompt thiếu phiếu)
        4. prompt khai báo lệch (trong khối prompt của mã X xuất hiện mã khác,
           hoặc thiếu "Mã việc: X" / commit đăng ký / đường dẫn phiếu)
        5. prompt thiếu câu xưng danh "CON NHẬN `X` — nhánh"
      Thiếu file nào thì BỎ QUA phép kiểm cần file đó (xanh) — không tự tạo file.

  python3 tool/ma_viec_guard.py --pr [--root DIR]
      Đối chiếu PR với câu tự khai (CI pr-identity, sự kiện pull_request). Đọc biến
      môi trường PR_TITLE, PR_BODY, PR_HEAD:
        - tiêu đề PR bắt đầu bằng mã việc hợp lệ;
        - thân PR có câu "CON NHẬN `<MÃ>` — nhánh `<nhánh>`";
        - <MÃ> trong câu khai == mã ở tiêu đề; <nhánh> == nhánh thật của PR;
        - mã có dòng trong AGENT-SYNC (nếu file có).

Mã thoát: 0 = đạt, 1 = có lỗi (in dạng annotation GitHub `::error::`).
Chỉ dùng thư viện chuẩn.
"""
from __future__ import annotations

import argparse
import os
import re
import sys
from pathlib import Path

SYNC = Path("docs/project/AGENT-SYNC.md")
PROMPTS = Path("docs/project/lanes/PROMPTS.md")
LANES = Path("docs/project/lanes")

ZONES = {"HUB", "AUDIO", "IMG", "TEST", "WEB", "CONTENT", "APP"}
CODE = r"[A-Z]{3,7}-\d{3}-[A-Z0-9]+(?:-[A-Z0-9]+)*"
CODE_RE = re.compile(rf"^{CODE}$")
# token "giống mã" để bắt mã rác / lệch 1 ký tự trong prompt
CODE_LIKE = re.compile(r"\b[A-Z]{2,8}-\d{2,4}-[A-Z0-9][A-Z0-9-]*[A-Z0-9]\b")
# các file trong lanes/ không phải phiếu việc
NON_LANE = {"README.md", "PROMPTS.md"}


class Report:
    def __init__(self) -> None:
        self.errors: list[str] = []
        self.notes: list[str] = []

    def err(self, msg: str, file: Path | None = None, line: int | None = None) -> None:
        loc = ""
        if file is not None:
            loc = f" file={file}" + (f",line={line}" if line else "")
        self.errors.append(msg)
        print(f"::error{loc}::{msg}")

    def note(self, msg: str) -> None:
        self.notes.append(msg)
        print(f"::notice::{msg}")


def valid_code(code: str) -> bool:
    return bool(CODE_RE.match(code)) and code.split("-", 1)[0] in ZONES


def parse_sync(path: Path) -> list[tuple[int, str]]:
    """(số dòng, ô đầu tiên) của mọi dòng dữ liệu trong bảng có cột 1 = 'Mã việc'."""
    rows: list[tuple[int, str]] = []
    in_table = False
    for i, raw in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        line = raw.strip()
        if not line.startswith("|"):
            in_table = False
            continue
        cells = [c.strip() for c in line.strip("|").split("|")]
        first = cells[0] if cells else ""
        if first.lower() == "mã việc":
            in_table = True
            continue
        if not in_table or set(first) <= set("-: "):
            continue
        rows.append((i, first.strip("`* ")))
    return rows


def parse_prompts(path: Path) -> list[tuple[int, str, str]]:
    """(dòng, mã ở tiêu đề, nội dung khối) cho mỗi mục '## <MÃ> — …'."""
    lines = path.read_text(encoding="utf-8").splitlines()
    out: list[tuple[int, str, list[str]]] = []
    for i, line in enumerate(lines, 1):
        if line.startswith("## "):
            m = re.match(r"^##\s+`?([A-Z][A-Z0-9-]+)`?\s+—", line)
            if m:
                out.append((i, m.group(1), []))
                continue
            out.append((i, "", []))  # mục thường (không phải prompt)
            continue
        if out:
            out[-1][2].append(line)
    return [(i, c, "\n".join(body)) for i, c, body in out if c]


def check(root: Path) -> Report:
    r = Report()
    sync, prompts, lanes = root / SYNC, root / PROMPTS, root / LANES

    table: dict[str, int] = {}
    if sync.exists():
        rows = parse_sync(sync)
        if not rows:
            r.note(f"{SYNC}: không thấy bảng 'Mã việc' — bỏ qua kiểm bảng")
        seen: dict[str, int] = {}
        for line, code in rows:
            # (2) sai dạng / vùng
            if not valid_code(code):
                r.err(f"[sai-dang] mã '{code}' sai dạng <VÙNG>-<SỐ>-<VIỆC> hoặc vùng "
                      f"không thuộc {sorted(ZONES)}", SYNC, line)
                continue
            # (1) trùng
            if code in seen:
                r.err(f"[trung] mã {code} xuất hiện 2 lần trong bảng "
                      f"(dòng {seen[code]} và {line})", SYNC, line)
            seen.setdefault(code, line)
        table = seen
    else:
        r.note(f"{SYNC} chưa có — bỏ qua kiểm bảng (không tự tạo)")

    lane_files: set[str] = set()
    if lanes.is_dir():
        for f in sorted(lanes.glob("*.md")):
            if f.name in NON_LANE or f.stem.endswith("-ket-qua"):
                continue
            stem = f.stem
            lane_files.add(stem)
            if not valid_code(stem):
                r.err(f"[sai-dang] phiếu '{f.name}' không mang tên mã việc hợp lệ",
                      LANES / f.name)
            elif sync.exists() and stem not in table:
                r.err(f"[mo-coi] phiếu {f.name} không có dòng trong bảng AGENT-SYNC",
                      LANES / f.name)

    if prompts.exists():
        for line, code, body in parse_prompts(prompts):
            if not valid_code(code):
                r.err(f"[sai-dang] tiêu đề prompt '{code}' không phải mã việc hợp lệ",
                      PROMPTS, line)
                continue
            # (3) mồ côi
            if sync.exists() and code not in table:
                r.err(f"[mo-coi] prompt {code} không có dòng trong bảng AGENT-SYNC",
                      PROMPTS, line)
            if lanes.is_dir() and code not in lane_files:
                r.err(f"[mo-coi] prompt {code} không có phiếu lanes/{code}.md",
                      PROMPTS, line)
            # (4) khai báo lệch
            others = sorted({t for t in CODE_LIKE.findall(body) if t != code})
            if others:
                r.err(f"[lech] khối prompt {code} chứa mã khác: {', '.join(others)}",
                      PROMPTS, line)
            for need, label in (
                (f"Mã việc: {code}", "dòng 'Mã việc: <MÃ>'"),
                (f"chore({code}): CON NHẬN — đăng ký", "commit đăng ký"),
                (f"docs/project/lanes/{code}.md", "đường dẫn phiếu"),
            ):
                if need not in body:
                    r.err(f"[lech] khối prompt {code} thiếu {label}: «{need}»",
                          PROMPTS, line)
            # (5) xưng danh
            if f"CON NHẬN `{code}` — nhánh" not in body:
                r.err(f"[xung-danh] khối prompt {code} thiếu câu "
                      f"«CON NHẬN `{code}` — nhánh …»", PROMPTS, line)
    else:
        r.note(f"{PROMPTS} chưa có — bỏ qua kiểm prompt (không tự tạo)")

    return r


IDENT_RE = re.compile(
    r"CON NHẬN\s+`?(?P<code>[^`\s]+)`?\s+[—–-]+\s+nhánh\s+`?(?P<branch>[^`\s*]+)`?")


def check_pr(root: Path, title: str, body: str, head: str) -> Report:
    r = Report()
    m = re.match(rf"^\s*`?({CODE})`?", title or "")
    if not m or not valid_code(m.group(1)):
        r.err(f"[pr-tieu-de] tiêu đề PR phải bắt đầu bằng mã việc hợp lệ "
              f"(vd. IMG-001-BIT-49 — …), đang là: «{title}»")
        return r
    code = m.group(1)
    found = list(IDENT_RE.finditer(body or ""))
    if not found:
        r.err(f"[pr-xung-danh] thân PR thiếu câu «CON NHẬN `{code}` — nhánh `{head}`»")
    else:
        ok = [f for f in found if f.group("code") == code and f.group("branch") == head]
        if not ok:
            f = found[0]
            if f.group("code") != code:
                r.err(f"[pr-lech-ma] câu khai nhận mã «{f.group('code')}» nhưng tiêu đề "
                      f"PR là «{code}»")
            if f.group("branch") != head:
                r.err(f"[pr-lech-nhanh] câu khai nhánh «{f.group('branch')}» nhưng "
                      f"nhánh thật của PR là «{head}»")
    sync = root / SYNC
    if sync.exists():
        codes = {c for _, c in parse_sync(sync)}
        if code not in codes:
            r.err(f"[pr-mo-coi] mã {code} chưa được HUB mở trong AGENT-SYNC — "
                  f"không tự đặt mã, hỏi HUB")
    return r


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--check", action="store_true", help="kiểm sổ + prompt + phiếu")
    g.add_argument("--pr", action="store_true", help="đối chiếu PR với câu tự khai")
    ap.add_argument("--root", default=".", help="thư mục gốc repo")
    a = ap.parse_args(argv)
    root = Path(a.root)
    if a.check:
        rep = check(root)
    else:
        rep = check_pr(root, os.environ.get("PR_TITLE", ""),
                       os.environ.get("PR_BODY", ""), os.environ.get("PR_HEAD", ""))
    if rep.errors:
        print(f"ma_viec_guard: ĐỎ — {len(rep.errors)} lỗi", file=sys.stderr)
        return 1
    print("ma_viec_guard: XANH")
    return 0


if __name__ == "__main__":
    sys.exit(main())
