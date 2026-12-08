#!/usr/bin/env python3
"""Content Pipeline (Spec 2.1): JSON ⇄ bảng duyệt (CSV cho Google Sheets/Excel).

Quy trình cho học giả duyệt nội dung:

  1. Xuất bảng:   python3 tool/content_sheet.py export review.csv
  2. Mở review.csv bằng Google Sheets (File → Import) hoặc Excel.
     Học giả sửa các cột: fact_vi, fact_pali, citation, citation_full,
     qa_status, reviewed_by, dispute_note, reviewer_comment.
  3. Tải về lại dạng CSV rồi nhập:
                  python3 tool/content_sheet.py import review.csv
     → cập nhật assets/data/*.json; Bit/level không đổi thì giữ nguyên.
  4. Kiểm tra:    dart run tool/validate_content.dart

Luật (D26):
  - qa_status ∈ draft | self_checked | peer_reviewed | disputed | approved
  - "approved" BẮT BUỘC có reviewed_by (tên người duyệt) — thiếu sẽ bị từ chối.
  - "disputed" BẮT BUỘC có dispute_note.
  - Trạng thái của cả Bit lấy theo Level 1 (QA gate cần Level 1 approved).
  - Cột reviewer_comment chỉ để trao đổi, không ghi vào JSON.

Chỉ dùng thư viện chuẩn Python 3.8+. File CSV có BOM UTF-8 để Excel hiển thị
đúng tiếng Việt và chữ Pali.
"""
import csv
import json
import sys
import unicodedata
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "assets" / "data"
STATUSES = ["draft", "self_checked", "peer_reviewed", "disputed", "approved"]
EDITABLE = ["fact_vi", "fact_pali", "citation", "citation_full",
            "qa_status", "reviewed_by", "dispute_note"]
COLUMNS = ["bit_id", "ref", "name_vi", "level"] + EDITABLE + ["reviewer_comment"]


def load_pack():
    index = json.loads((DATA / "index.json").read_text(encoding="utf-8"))
    pack = []
    for rel in index["bits"]:
        path = ROOT / rel
        pack.append((path, json.loads(path.read_text(encoding="utf-8"))))
    return index, pack


def nfc(s):
    return unicodedata.normalize("NFC", s.strip()) if isinstance(s, str) else s


def export(out):
    _, pack = load_pack()
    rows = 0
    with open(out, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=COLUMNS)
        w.writeheader()
        for _, bit in pack:
            for u in sorted(bit["intelligence_programs"], key=lambda u: u["level"]):
                w.writerow({
                    "bit_id": bit["id"],
                    "ref": bit.get("ref", ""),
                    "name_vi": bit.get("name_vi", ""),
                    "level": u["level"],
                    **{k: u.get(k, "") or "" for k in EDITABLE},
                    "reviewer_comment": "",
                })
                rows += 1
    print(f"Đã xuất {rows} dòng ({len(pack)} Bit) → {out}")


def import_(src):
    _, pack = load_pack()
    by_id = {bit["id"]: (path, bit) for path, bit in pack}
    problems, changed_bits, changed_levels = [], set(), 0

    with open(src, encoding="utf-8-sig", newline="") as f:
        reader = csv.DictReader(f)
        missing = [c for c in ["bit_id", "level", "qa_status"] if c not in (reader.fieldnames or [])]
        if missing:
            sys.exit(f"Thiếu cột bắt buộc: {missing}")
        for n, row in enumerate(reader, start=2):
            bid = nfc(row.get("bit_id", ""))
            if not bid:
                continue
            if bid not in by_id:
                problems.append(f"dòng {n}: không có Bit '{bid}'")
                continue
            try:
                level = int(str(row["level"]).strip())
            except ValueError:
                problems.append(f"dòng {n}: level '{row['level']}' không hợp lệ")
                continue
            _, bit = by_id[bid]
            unit = next((u for u in bit["intelligence_programs"] if u["level"] == level), None)
            if unit is None:
                problems.append(f"dòng {n}: {bid} không có Level {level}")
                continue

            new = {k: nfc(row[k]) for k in EDITABLE if k in row and row[k] is not None}
            status = new.get("qa_status", unit.get("qa_status"))
            if status not in STATUSES:
                problems.append(f"dòng {n}: {bid} L{level} qa_status '{status}' không hợp lệ")
                continue
            if status == "approved" and not new.get("reviewed_by", unit.get("reviewed_by")):
                problems.append(f"dòng {n}: {bid} L{level} 'approved' nhưng thiếu reviewed_by — bỏ qua")
                continue
            if status == "disputed" and not new.get("dispute_note", unit.get("dispute_note")):
                problems.append(f"dòng {n}: {bid} L{level} 'disputed' nhưng thiếu dispute_note — bỏ qua")
                continue
            if not new.get("fact_vi", unit.get("fact_vi")):
                problems.append(f"dòng {n}: {bid} L{level} fact_vi trống — bỏ qua")
                continue

            dirty = False
            for k, v in new.items():
                old = unit.get(k) or ""
                if v == old:
                    continue
                if v:
                    unit[k] = v
                else:
                    unit.pop(k, None)
                dirty = True
            if dirty:
                changed_levels += 1
                changed_bits.add(bid)

    today = date.today().isoformat()
    for bid in changed_bits:
        path, bit = by_id[bid]
        l1 = next(u for u in bit["intelligence_programs"] if u["level"] == 1)
        bit["qa_status"] = l1.get("qa_status", "draft")
        if bit["qa_status"] == "approved":
            bit["reviewed_by"] = l1["reviewed_by"]
            bit["review_date"] = today
        else:
            bit.pop("reviewed_by", None)
            bit.pop("review_date", None)
        path.write_text(json.dumps(bit, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    for p in problems:
        print("⚠️ ", p)
    print(f"Đã cập nhật {changed_levels} level trong {len(changed_bits)} Bit"
          + (f" · {len(problems)} dòng bị bỏ qua" if problems else ""))
    if changed_bits:
        print("→ Kiểm tra lại: dart run tool/validate_content.dart")
        print("→ Nhớ tăng \"version\" trong assets/data/index.json để app cập nhật nội dung.")
    return 1 if problems else 0


def main(argv):
    if len(argv) != 3 or argv[1] not in ("export", "import"):
        print(__doc__)
        return 2
    if argv[1] == "export":
        export(argv[2])
        return 0
    return import_(argv[2])


if __name__ == "__main__":
    sys.exit(main(sys.argv))
