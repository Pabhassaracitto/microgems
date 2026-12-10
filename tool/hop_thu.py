#!/usr/bin/env python3
"""Hòm thư giao việc MicroGems (docs/project/MAILBOX.md).

Thầy chỉ nói một câu "vào hòm thư nhận việc"; agent đọc hòm, tự nhận thư 📬 cổ nhất.
File này giữ cho hòm thư luôn khớp sổ AGENT-SYNC, để câu đó không bao giờ dẫn agent
tới một việc đã có người làm hoặc một thư mẫu chưa điền.

  python3 tool/hop_thu.py --kiem            # CI: kiểm hòm thư khớp AGENT-SYNC + phiếu
  python3 tool/hop_thu.py --trong           # agent: liệt kê thư 📬 còn trống
  python3 tool/hop_thu.py --xem THƯ-01      # agent: in nguyên một thư (hoặc --xem <MÃ>)

--trong / --xem đọc từ origin/arena/fbcf9af0-microgems (git show) nếu có, vì worktree
của một phiên mới đứng trên main và có thể cũ hàng giờ. Thêm --nguon local để đọc
worktree. --kiem mặc định đọc worktree (CI đã checkout đúng commit).

Phép kiểm của --kiem:
  1. dòng máy đọc được đầu file có type=NOI-BO
  2. bảng thư: số thư và mã việc không trùng; mã đúng dạng, có dòng trong AGENT-SYNC,
     có phiếu docs/project/lanes/<MÃ>.md
  3. mỗi dòng bảng có đúng một mục "### THƯ-NN" và ngược lại
  4. mỗi mục thư có ĐÚNG MỘT dòng "> CẤP VIỆC: `<MÃ>`", trùng mã ở bảng
  5. mục thư không còn chỗ giữ chỗ dạng <...> (thư mẫu chưa điền không phải thư cấp việc)
  6. trạng thái khớp sổ: 📬 ⇔ AGENT-SYNC ⬜; ✅ ⇒ AGENT-SYNC ✅/🚀; 🔨 ⇒ không ⬜, không ✅
  7. mỗi mã ⬜ trong AGENT-SYNC có phiếu (trừ vùng HUB/AUDIO do HUB giữ) phải có thư

Mã thoát: 0 = đạt, 1 = có lỗi, 2 = dùng sai. Chỉ dùng thư viện chuẩn.
"""
from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

HUB = "arena/fbcf9af0-microgems"
MAILBOX = "docs/project/MAILBOX.md"
SYNC = "docs/project/AGENT-SYNC.md"
LANES = "docs/project/lanes"
HUB_HELD = {"HUB", "AUDIO"}

CODE_RE = re.compile(r"^([A-Z]+)-(\d{3})-([A-Z0-9]+(?:-[A-Z0-9]+)*)$")
ROW_RE = re.compile(r"^\|\s*(THƯ-\d{2,3})\s*\|\s*`([^`]+)`\s*\|(.*)\|\s*([^|]+?)\s*\|\s*$")
SECTION_RE = re.compile(r"^###\s+(THƯ-\d{2,3})\b.*$", re.MULTILINE)
CAP_RE = re.compile(r"^>\s*CẤP\s+VIỆC:\s*`([^`]+)`\s*$", re.MULTILINE | re.IGNORECASE)
PLACEHOLDER_RE = re.compile(r"<[^<>\n`]{1,40}>")
SYNC_ROW_RE = re.compile(r"^\|\s*`([A-Z][A-Z0-9-]+)`\s*\|")

STATUS = {"📬": "cho", "🔨": "dang", "✅": "xong", "🚫": "huy"}


def repo_root() -> Path:
    try:
        out = subprocess.run(["git", "rev-parse", "--show-toplevel"], capture_output=True,
                             text=True, check=True).stdout.strip()
        if out:
            return Path(out)
    except (OSError, subprocess.CalledProcessError):
        pass
    return Path(__file__).resolve().parent.parent


class Source:
    """Đọc file từ worktree (local) hoặc từ origin/<HUB> (git show)."""

    def __init__(self, root: Path, mode: str) -> None:
        self.root = root
        self.ref = None
        if mode in ("origin", "auto"):
            ref = f"origin/{HUB}"
            ok = subprocess.run(["git", "-C", str(root), "rev-parse", "--verify", "-q", ref],
                                capture_output=True, text=True).returncode == 0
            if ok:
                self.ref = ref
            elif mode == "origin":
                sys.exit(f"Không thấy {ref}. Chạy: git fetch origin {HUB}")

    def label(self) -> str:
        if self.ref:
            sha = subprocess.run(["git", "-C", str(self.root), "rev-parse", "--short", self.ref],
                                 capture_output=True, text=True).stdout.strip()
            return f"{self.ref} @ {sha}"
        return f"worktree {self.root}"

    def read(self, rel: str) -> str | None:
        if self.ref:
            r = subprocess.run(["git", "-C", str(self.root), "show", f"{self.ref}:{rel}"],
                               capture_output=True, text=True)
            return r.stdout if r.returncode == 0 else None
        p = self.root / rel
        return p.read_text(encoding="utf-8") if p.exists() else None

    def exists(self, rel: str) -> bool:
        if self.ref:
            return subprocess.run(["git", "-C", str(self.root), "cat-file", "-e",
                                   f"{self.ref}:{rel}"], capture_output=True).returncode == 0
        return (self.root / rel).exists()


def parse_mailbox(text: str):
    rows, errs = [], []
    for n, line in enumerate(text.splitlines(), 1):
        m = ROW_RE.match(line)
        if m:
            thu, code, _, status = m.groups()
            icon = status.strip()[:1]
            rows.append({"thu": thu, "code": code, "status": STATUS.get(icon), "raw": status,
                         "line": n})
    sections = {}
    hits = list(SECTION_RE.finditer(text))
    for i, m in enumerate(hits):
        end = hits[i + 1].start() if i + 1 < len(hits) else len(text)
        if m.group(1) in sections:
            errs.append(f"mục {m.group(1)} xuất hiện hai lần")
        sections[m.group(1)] = text[m.start():end]
    return rows, sections, errs


def parse_sync(text: str) -> dict[str, str]:
    """mã → ô trạng thái (cột 5) của bảng tiến độ AGENT-SYNC."""
    out = {}
    for line in text.splitlines():
        m = SYNC_ROW_RE.match(line)
        if not m:
            continue
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) >= 5:
            out[m.group(1)] = cells[4]
    return out


def kiem(src: Source) -> list[str]:
    errs: list[str] = []
    text = src.read(MAILBOX)
    if text is None:
        return [f"thiếu {MAILBOX}"]
    head = "\n".join(text.splitlines()[:3])
    if "type=NOI-BO" not in head:
        errs.append("dòng đầu thiếu 'type=NOI-BO' (sai hòm?)")
    rows, sections, e = parse_mailbox(text)
    errs += e
    if not rows:
        errs.append("bảng thư rỗng")
    sync_text = src.read(SYNC)
    sync = parse_sync(sync_text) if sync_text else {}

    seen_thu, seen_code = set(), set()
    for r in rows:
        where = f"{r['thu']} ({r['code']})"
        if r["thu"] in seen_thu:
            errs.append(f"{where}: số thư trùng")
        if r["code"] in seen_code:
            errs.append(f"{where}: mã việc có hai thư")
        seen_thu.add(r["thu"])
        seen_code.add(r["code"])
        if not CODE_RE.match(r["code"]):
            errs.append(f"{where}: mã sai dạng <VÙNG>-<SỐ>-<VIỆC>")
        if r["status"] is None:
            errs.append(f"{where}: trạng thái '{r['raw']}' phải bắt đầu bằng 📬 / 🔨 / ✅ / 🚫")
        if not src.exists(f"{LANES}/{r['code']}.md"):
            errs.append(f"{where}: thiếu phiếu {LANES}/{r['code']}.md")
        sec = sections.get(r["thu"])
        if sec is None:
            errs.append(f"{where}: bảng có thư nhưng không có mục '### {r['thu']}'")
        else:
            caps = CAP_RE.findall(sec)
            if len(caps) != 1:
                errs.append(f"{where}: mục thư phải có đúng 1 dòng '> CẤP VIỆC: `<MÃ>`' (có {len(caps)})")
            elif caps[0] != r["code"]:
                errs.append(f"{where}: CẤP VIỆC ghi `{caps[0]}` khác mã ở bảng")
            ph = PLACEHOLDER_RE.findall(sec)
            if ph:
                errs.append(f"{where}: còn chỗ giữ chỗ {ph[:3]} — thư mẫu chưa điền")
        st = sync.get(r["code"])
        if sync_text is not None:
            if st is None:
                errs.append(f"{where}: mã không có dòng trong AGENT-SYNC")
            elif r["status"] == "cho" and not st.startswith("⬜"):
                errs.append(f"{where}: thư 📬 nhưng AGENT-SYNC đã là '{st[:24]}…' — HUB cập nhật thư")
            elif r["status"] == "xong" and not st.startswith(("✅", "🚀")):
                errs.append(f"{where}: thư ✅ nhưng AGENT-SYNC là '{st[:24]}…'")
            elif r["status"] == "dang" and st.startswith(("⬜", "✅", "🚀")):
                errs.append(f"{where}: thư 🔨 nhưng AGENT-SYNC là '{st[:24]}…'")
    for thu in sections:
        if thu not in seen_thu:
            errs.append(f"mục '### {thu}' không có dòng trong bảng thư")
    for code, st in sync.items():
        zone = code.split("-", 1)[0]
        if st.startswith("⬜") and zone not in HUB_HELD and code not in seen_code \
                and src.exists(f"{LANES}/{code}.md"):
            errs.append(f"{code}: ⬜ trong AGENT-SYNC, có phiếu, nhưng chưa có thư trong hòm")
    return errs


def open_prs(code: str) -> list[str] | None:
    if not shutil.which("gh"):
        return None
    r = subprocess.run(["gh", "pr", "list", "-R", "Pabhassaracitto/microgems", "--state", "open",
                        "--search", code, "--json", "number,title"], capture_output=True, text=True)
    if r.returncode != 0:
        return None
    return [f"#{p['number']} {p['title']}" for p in json.loads(r.stdout or "[]")
            if p["title"].startswith(code)]


def trong(src: Source) -> int:
    text = src.read(MAILBOX)
    if text is None:
        print(f"Không đọc được {MAILBOX} từ {src.label()}")
        return 1
    rows, _, _ = parse_mailbox(text)
    sync_text = src.read(SYNC) or ""
    sync = parse_sync(sync_text)
    print(f"Đọc từ: {src.label()}")
    free = 0
    for r in rows:
        if r["status"] != "cho":
            continue
        note = []
        st = sync.get(r["code"], "")
        if not st.startswith("⬜"):
            note.append(f"AGENT-SYNC: {st[:30]}")
        prs = open_prs(r["code"])
        if prs:
            note.append("PR đang mở: " + ", ".join(prs))
        elif prs is None:
            note.append("chưa kiểm được PR (không có gh) — tự chạy lớp 2")
        taken = any(n.startswith(("AGENT-SYNC", "PR đang mở")) for n in note)
        free += 0 if taken else 1
        mark = "⛔ ĐÃ CÓ NGƯỜI" if taken else "📬 TRỐNG"
        print(f"  {r['thu']}  {r['code']:<28} {mark}" + (f"  ({'; '.join(note)})" if note else ""))
    print(f"Còn trống: {free}. Nhận thư 📬 TRỐNG có số nhỏ nhất (trừ khi Thầy chỉ định)."
          if free else "Hết thư. Báo Thầy \"hết thư\" và dừng.")
    return 0


def xem(src: Source, key: str) -> int:
    text = src.read(MAILBOX)
    if text is None:
        print(f"Không đọc được {MAILBOX} từ {src.label()}")
        return 1
    rows, sections, _ = parse_mailbox(text)
    key = key.strip().upper().replace("THU-", "THƯ-")
    thu = next((r["thu"] for r in rows if key in (r["thu"], r["code"])), None)
    if not thu or thu not in sections:
        print(f"Không thấy thư '{key}' trong {src.label()} — đừng nhận; báo Thầy.")
        return 1
    status = next(r["raw"] for r in rows if r["thu"] == thu)
    print(f"Đọc từ: {src.label()} · trạng thái: {status}\n")
    print(sections[thu].rstrip())
    return 0


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--kiem", action="store_true")
    g.add_argument("--trong", action="store_true")
    g.add_argument("--xem", metavar="THƯ-NN|MÃ")
    ap.add_argument("--nguon", choices=["auto", "origin", "local"])
    ap.add_argument("--root", type=Path, help=argparse.SUPPRESS)
    a = ap.parse_args(argv)
    root = a.root or repo_root()
    if a.kiem:
        src = Source(root, a.nguon or "local")
        errs = kiem(src)
        for e in errs:
            print(f"::error file={MAILBOX}::hop_thu: {e}")
        print(f"hop_thu: {'ĐỎ' if errs else 'XANH'} ({len(errs)} lỗi) — {src.label()}")
        return 1 if errs else 0
    src = Source(root, a.nguon or "auto")
    return trong(src) if a.trong else xem(src, a.xem)


if __name__ == "__main__":
    sys.exit(main())
