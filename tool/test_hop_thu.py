#!/usr/bin/env python3
"""Tự kiểm tool/hop_thu.py --kiem trên repo giả lập (chỉ thư viện chuẩn).

Mỗi ca dựng một thư mục tạm có MAILBOX.md + AGENT-SYNC.md + phiếu, rồi kiểm cổng
báo đúng: ca tốt phải XANH, ca hỏng phải ĐỎ đúng lý do. Cổng mà để ca hỏng qua
là cổng hỏng.
"""
from __future__ import annotations

import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import hop_thu  # noqa: E402

HEAD = "<!-- MAILBOX: type=NOI-BO | repo=x -->\n\n# Hòm\n\n"
TABLE = "| Thư | Mã việc | Việc | Trạng thái |\n|---|---|---|---|\n"


def letter(thu: str, code: str, body: str = "- **Việc:** làm đúng phiếu.") -> str:
    return f"### {thu} — HUB → agent: việc (2026-12-10)\n\n> CẤP VIỆC: `{code}`\n\n{body}\n\n"


def sync(rows: dict[str, str]) -> str:
    out = "| Mã | Việc | Nhánh | PR | Trạng thái | Commit | CI | Ghi chú |\n|---|---|---|---|---|---|---|---|\n"
    for code, st in rows.items():
        out += f"| `{code}` | việc | — | — | {st} | — | — | — |\n"
    return out


def build(tmp: Path, table_rows: list[tuple[str, str, str]], letters: str,
          sync_rows: dict[str, str], lanes: list[str], head: str = HEAD) -> Path:
    (tmp / "docs/project/lanes").mkdir(parents=True)
    body = head + TABLE + "".join(f"| {t} | `{c}` | việc | {s} |\n" for t, c, s in table_rows)
    (tmp / hop_thu.MAILBOX).write_text(body + "\n## Các thư\n\n" + letters, encoding="utf-8")
    (tmp / hop_thu.SYNC).write_text(sync(sync_rows), encoding="utf-8")
    for code in lanes:
        (tmp / f"{hop_thu.LANES}/{code}.md").write_text("# phiếu\n", encoding="utf-8")
    return tmp


A, B = "CONTENT-006-HOIDONG-V2A", "IMG-003-VE-LAI-DC11"


def errors(**kw) -> list[str]:
    with tempfile.TemporaryDirectory() as d:
        root = build(Path(d), **kw)
        return hop_thu.kiem(hop_thu.Source(root, "local"))


CASES = []


def case(name: str, want: str | None, **kw):
    CASES.append((name, want, kw))


good = dict(table_rows=[("THƯ-01", A, "📬 CHỜ NHẬN"), ("THƯ-02", B, "✅ ĐÃ ĐÓNG")],
            letters=letter("THƯ-01", A) + letter("THƯ-02", B),
            sync_rows={A: "⬜ chưa giao", B: "✅ đã land"}, lanes=[A, B])
case("hòm đúng → XANH", None, **good)
case("sai hòm (thiếu type=NOI-BO)", "type=NOI-BO", **{**good, "head": "# Hòm\n\n"})
case("thư thiếu dòng CẤP VIỆC", "đúng 1 dòng",
     **{**good, "letters": "### THƯ-01 — x\n\nkhông có dòng cấp\n\n" + letter("THƯ-02", B)})
case("CẤP VIỆC khác mã ở bảng", "khác mã",
     **{**good, "letters": letter("THƯ-01", B) + letter("THƯ-02", B)})
case("thư mẫu chưa điền (<...>)", "giữ chỗ",
     **{**good, "letters": letter("THƯ-01", A, "- **Việc:** <một mục tiêu>") + letter("THƯ-02", B)})
case("thư 📬 nhưng sổ đã có người", "thư 📬",
     **{**good, "sync_rows": {A: "🟡 đang làm", B: "✅ đã land"}})
case("thư ✅ nhưng sổ chưa xong", "thư ✅",
     **{**good, "sync_rows": {A: "⬜ chưa giao", B: "⬜ chưa giao"}})
case("mã ⬜ có phiếu mà chưa có thư", "chưa có thư",
     **{**good, "sync_rows": {A: "⬜ chưa giao", B: "✅ đã land", "WEB-009-X": "⬜ chưa giao"},
        "lanes": [A, B, "WEB-009-X"]})
case("mã HUB ⬜ không cần thư", None,
     **{**good, "sync_rows": {A: "⬜ chưa giao", B: "✅ đã land", "HUB-002-X": "⬜ chưa giao"},
        "lanes": [A, B, "HUB-002-X"]})
case("thiếu phiếu", "thiếu phiếu", **{**good, "lanes": [B]})
case("mã không có trong sổ", "không có dòng",
     **{**good, "sync_rows": {B: "✅ đã land"}})
case("hai thư cùng một mã", "hai thư",
     **{**good, "table_rows": [("THƯ-01", A, "📬 CHỜ NHẬN"), ("THƯ-02", A, "📬 CHỜ NHẬN")],
        "letters": letter("THƯ-01", A) + letter("THƯ-02", A)})
case("mục thư không có trong bảng", "không có dòng trong bảng",
     **{**good, "letters": good["letters"] + letter("THƯ-09", A)})


def main() -> int:
    bad = 0
    for name, want, kw in CASES:
        errs = errors(**kw)
        ok = (not errs) if want is None else any(want in e for e in errs)
        bad += 0 if ok else 1
        print(f"{'✓' if ok else '✗'} {name}" + ("" if ok else f" — nhận: {errs}"))
    # --xem / dò số thư không phân biệt "THU"/"THƯ"
    with tempfile.TemporaryDirectory() as d:
        root = build(Path(d), **good)
        rc = hop_thu.main(["--xem", "thu-02", "--nguon", "local", "--root", str(root)])
        ok = rc == 0
        bad += 0 if ok else 1
        print(f"{'✓' if ok else '✗'} --xem thu-02 tìm được THƯ-02")
    print("OK" if not bad else f"HỎNG {bad} ca")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
