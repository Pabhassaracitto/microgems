#!/usr/bin/env python3
"""Dọn nhánh agent đã được HUB hấp thụ (D35). Mặc định CHỈ LIỆT KÊ, không xoá.

  python3 tool/don_nhanh.py                 # bảng: nhánh · hấp thụ? · PR mở? · im bao lâu · đề xuất
  python3 tool/don_nhanh.py --idle-days 7   # ngưỡng im lặng (mặc định 3 ngày)
  python3 tool/don_nhanh.py --xoa           # xoá các nhánh đề xuất XOÁ (Thầy chạy, sau khi xem bảng)

Một nhánh được coi là ĐÃ HẤP THỤ khi đúng MỘT trong ba tiêu chí (từ chặt tới lỏng):
  1. tổ tiên    — tip nhánh là tổ tiên của HUB (land bằng fast-forward / merge);
  2. patch-id   — `git cherry HUB nhánh` không còn commit '+' nào có nội dung
                  (land bằng rebase-merge; commit rỗng "CON NHẬN — đăng ký" được bỏ qua);
  3. file khớp  — mọi file nhánh đã đổi (so với merge-base) giống TUYỆT ĐỐI bản trên HUB
                  (land bằng squash hoặc HUB path-checkout từng file).
Đề xuất XOÁ chỉ khi: đã hấp thụ + KHÔNG còn PR mở + im lặng ≥ ngưỡng.
Không bao giờ đụng HUB, main, hay nhánh có PR mở.
"""
from __future__ import annotations

import argparse
import json
import subprocess
import sys
import time

HUB = "arena/fbcf9af0-microgems"
PROTECTED = {HUB, "main"}
REPO = "Pabhassaracitto/microgems"


def git(*args: str, check: bool = True) -> str:
    return subprocess.run(["git", *args], capture_output=True, text=True,
                          check=check).stdout.strip()


def ok(*args: str) -> bool:
    return subprocess.run(["git", *args], capture_output=True).returncode == 0


def open_pr_heads() -> set[str] | None:
    try:
        out = subprocess.run(
            ["gh", "pr", "list", "-R", REPO, "--state", "open", "-L", "500",
             "--json", "headRefName"], capture_output=True, text=True, check=True).stdout
        return {p["headRefName"] for p in json.loads(out)}
    except Exception:
        return None  # không có gh → coi như không biết, sẽ không đề xuất xoá


def absorbed(branch: str, hub: str) -> str:
    b = f"origin/{branch}"
    if ok("merge-base", "--is-ancestor", b, hub):
        return "tổ tiên"
    plus = [l.split()[1] for l in git("cherry", hub, b).splitlines() if l.startswith("+")]
    if all(ok("diff", "--quiet", f"{sha}^", sha) for sha in plus):
        return "patch-id"
    base = git("merge-base", hub, b, check=False)
    if base:
        files = [f for f in git("diff", "--name-only", base, b).splitlines() if f]
        if files and ok("diff", "--quiet", hub, b, "--", *files):
            return "file khớp"
    return ""


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--idle-days", type=float, default=3)
    ap.add_argument("--xoa", action="store_true", help="xoá thật các nhánh đề xuất XOÁ")
    a = ap.parse_args()

    git("fetch", "-q", "--prune", "origin",
        "+refs/heads/*:refs/remotes/origin/*")
    hub = f"origin/{HUB}"
    branches = [r.removeprefix("origin/") for r in
                git("for-each-ref", "--format=%(refname:short)", "refs/remotes/origin/arena/").splitlines()]
    branches = [b for b in branches if b not in PROTECTED]
    prs = open_pr_heads()
    now = time.time()

    rows, to_delete = [], []
    for b in sorted(branches):
        how = absorbed(b, hub)
        idle = (now - int(git("log", "-1", "--format=%ct", f"origin/{b}"))) / 86400
        has_pr = None if prs is None else (b in prs)
        if not how:
            verdict = "GIỮ — còn thay đổi chưa vào HUB"
        elif has_pr is None:
            verdict = "GIỮ — không tra được PR (thiếu gh)"
        elif has_pr:
            verdict = "GIỮ — còn PR mở"
        elif idle < a.idle_days:
            verdict = f"GIỮ — mới hoạt động ({idle:.1f} ngày)"
        else:
            verdict = "XOÁ"
            to_delete.append(b)
        rows.append((b, how or "chưa", "?" if has_pr is None else ("có" if has_pr else "không"),
                     f"{idle:.1f}", verdict))

    print("| Nhánh | Hấp thụ | PR mở | Im (ngày) | Đề xuất |\n|---|---|---|---|---|")
    for r in rows:
        print("| " + " | ".join(r) + " |")
    print(f"\nTổng {len(rows)} nhánh agent · đề xuất xoá {len(to_delete)}.")

    if a.xoa and to_delete:
        for b in to_delete:
            subprocess.run(["git", "push", "origin", "--delete", b], check=False)
    elif to_delete:
        print("Chạy lại với --xoa để xoá (chỉ Thầy/HUB, sau khi đã xem bảng).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
