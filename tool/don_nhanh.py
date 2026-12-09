#!/usr/bin/env python3
"""Dọn nhánh agent đã được HUB hấp thụ (D35). Mặc định CHỈ LIỆT KÊ, không xoá.

  python3 tool/don_nhanh.py                 # bảng: nhánh · hấp thụ? · PR mở? · im bao lâu · đề xuất
  python3 tool/don_nhanh.py --idle-days 7   # ngưỡng im lặng (mặc định 3 ngày)
  python3 tool/don_nhanh.py --xoa           # xoá các nhánh đề xuất XOÁ (Thầy chạy, sau khi xem bảng)

Một nhánh được coi là ĐÃ HẤP THỤ khi đúng MỘT trong hai tiêu chí:
  1. tổ tiên    — tip nhánh là tổ tiên của HUB (land bằng fast-forward / merge);
  2. file khớp  — mọi file nhánh đã đổi (so với merge-base) giống TUYỆT ĐỐI bản trên HUB
                  (land bằng rebase, squash, hoặc HUB gom commit / path-checkout).
`git cherry` (patch-id) chỉ là thông tin phụ: nó khớp cả patch đã bị revert về sau
(In4Up đo trên 305 nhánh: 158 nhánh "hấp thụ" theo patch-id, chỉ 19 khi đòi thêm
file khớp), nên KHÔNG BAO GIỜ một mình đủ để xoá.

An toàn (bài học In4Up, vòng 3):
  - Repo SHALLOW ⇒ merge-base/cherry im lặng sai ⇒ dừng, exit 3 (chạy
    `git fetch --unshallow origin` trước).
  - Mọi lệnh git lỗi ⇒ GIỮ (không coi stdout rỗng là "không còn commit").
  - Dùng ref đầy đủ refs/remotes/origin/<nhánh>.
  - Ghi trạng thái TRƯỚC, xoá SAU: chỉ xoá nhánh mà docs/project/AGENT-SYNC.md trên
    HUB đã ghi ✅ / 🚀 / 😴 cho đúng nhánh đó. Nhánh chưa có trong sổ (agent đã push
    nhưng chưa khai) ⇒ GIỮ.
Đề xuất XOÁ chỉ khi: đã hấp thụ + KHÔNG còn PR mở + im lặng ≥ ngưỡng + sổ đã ghi.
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


class GitError(RuntimeError):
    pass


def git(*args: str) -> str:
    r = subprocess.run(["git", *args], capture_output=True, text=True)
    if r.returncode != 0:
        raise GitError(f"git {' '.join(args)}: {r.stderr.strip()[:200]}")
    return r.stdout.strip()


def ok(*args: str) -> bool | None:
    """True/False theo exit code 0/1; mã khác (lỗi thật) ⇒ None."""
    r = subprocess.run(["git", *args], capture_output=True)
    return {0: True, 1: False}.get(r.returncode)


def ref(branch: str) -> str:
    return f"refs/remotes/origin/{branch}"


def open_pr_heads() -> set[str] | None:
    try:
        out = subprocess.run(
            ["gh", "pr", "list", "-R", REPO, "--state", "open", "-L", "500",
             "--json", "headRefName"], capture_output=True, text=True, check=True).stdout
        return {p["headRefName"] for p in json.loads(out)}
    except Exception:
        return None  # không có gh → coi như không biết, sẽ không đề xuất xoá


def ledger_status(hub: str) -> dict[str, str]:
    """nhánh → ô trạng thái, đọc từ AGENT-SYNC.md trên HUB (cột 'Nhánh agent')."""
    try:
        text = git("show", f"{hub}:docs/project/AGENT-SYNC.md")
    except GitError:
        return {}
    out: dict[str, str] = {}
    header: list[str] | None = None
    for line in text.splitlines():
        if not line.startswith("|"):
            header = None
            continue
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if cells and cells[0].lower() == "mã việc":
            header = [c.lower() for c in cells]
            continue
        if header is None or set(cells[0]) <= set("-: "):
            continue
        row = dict(zip(header, cells))
        branch = row.get("nhánh agent", "").strip("` ")
        if branch.startswith("arena/"):
            out[branch] = row.get("trạng thái", "")
    return out


def absorbed(branch: str, hub: str) -> tuple[str, str]:
    """(tiêu chí đạt hoặc '', ghi chú). Lỗi git ⇒ ('', 'lỗi git …') ⇒ GIỮ."""
    b = ref(branch)
    try:
        anc = ok("merge-base", "--is-ancestor", b, hub)
        if anc is None:
            return "", "lỗi git (merge-base)"
        if anc:
            return "tổ tiên", ""
        base = git("merge-base", hub, b)
        files = [f for f in git("diff", "--name-only", base, b).splitlines() if f]
        plus = [l.split()[1] for l in git("cherry", hub, b).splitlines() if l.startswith("+")]
        cherry_clean = all(ok("diff", "--quiet", f"{sha}^", sha) for sha in plus)
        if not files:
            return "", "nhánh không đổi file nào"
        same = ok("diff", "--quiet", hub, b, "--", *files)
        if same is None:
            return "", "lỗi git (diff)"
        if same:
            return "file khớp", ("patch-id cũng sạch" if cherry_clean else "")
        return "", ("patch-id sạch nhưng FILE LỆCH (có thể đã bị revert) — GIỮ"
                    if cherry_clean else "")
    except GitError as e:
        return "", f"lỗi git: {e}"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--idle-days", type=float, default=3)
    ap.add_argument("--xoa", action="store_true", help="xoá thật các nhánh đề xuất XOÁ")
    a = ap.parse_args()

    if git("rev-parse", "--is-shallow-repository") == "true":
        print("DỪNG: repo là SHALLOW — merge-base/cherry sẽ im lặng sai.\n"
              "Chạy: git fetch --unshallow origin   rồi chạy lại.", file=sys.stderr)
        return 3
    git("fetch", "-q", "--prune", "origin",
        "+refs/heads/*:refs/remotes/origin/*")
    hub = ref(HUB)
    ledger = ledger_status(hub)
    branches = [r.removeprefix("origin/") for r in
                git("for-each-ref", "--format=%(refname:short)", "refs/remotes/origin/arena/").splitlines()]
    branches = [b for b in branches if b not in PROTECTED]
    prs = open_pr_heads()
    now = time.time()

    rows, to_delete = [], []
    for b in sorted(branches):
        how, note = absorbed(b, hub)
        idle = (now - int(git("log", "-1", "--format=%ct", ref(b)))) / 86400
        has_pr = None if prs is None else (b in prs)
        status = ledger.get(b, "")
        recorded = any(m in status for m in ("✅", "🚀", "😴"))
        if not how:
            verdict = "GIỮ — " + (note or "còn thay đổi chưa vào HUB")
        elif has_pr is None:
            verdict = "GIỮ — không tra được PR (thiếu gh)"
        elif has_pr:
            verdict = "GIỮ — còn PR mở"
        elif idle < a.idle_days:
            verdict = f"GIỮ — mới hoạt động ({idle:.1f} ngày)"
        elif not recorded:
            verdict = ("GIỮ — sổ AGENT-SYNC chưa ghi ✅/🚀/😴 cho nhánh này "
                       "(ghi trạng thái TRƯỚC, xoá SAU)")
        else:
            verdict = "XOÁ"
            to_delete.append(b)
        rows.append((b, how or "chưa", "?" if has_pr is None else ("có" if has_pr else "không"),
                     f"{idle:.1f}", status or "—", verdict))

    print("| Nhánh | Hấp thụ | PR mở | Im (ngày) | Sổ AGENT-SYNC | Đề xuất |\n"
          "|---|---|---|---|---|---|")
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
