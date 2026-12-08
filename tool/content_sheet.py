#!/usr/bin/env python3
"""Content Pipeline (Spec 2.1): JSON ⇄ bảng duyệt (CSV cho Google Sheets/Excel).

Quy trình cho học giả duyệt nội dung:

  1. Xuất bảng:   python3 tool/content_sheet.py export review.csv [category_id]
     (vd. `export review_nhom_D.csv dhamma_concepts` — chỉ xuất một nhóm)
  2. Mở review.csv bằng Google Sheets (File → Import) hoặc Excel.
     Học giả sửa các cột: fact_vi, fact_pali, citation, citation_full,
     qa_status, reviewed_by, dispute_note, reviewer_comment.
  3. Tải về lại dạng CSV rồi nhập:
                  python3 tool/content_sheet.py import review.csv
     → cập nhật assets/data/*.json; Bit/level không đổi thì giữ nguyên.
  4. Kiểm tra:    dart run tool/validate_content.dart

Hội đồng AI (D32) — cột ai_1, ai_2, ai_3, po_xac_nhan:
  - Mỗi cột ai_* là kết luận của MỘT mô hình AI độc lập (không phải mô hình đã
    soạn bản nháp), bắt đầu bằng ĐẠT / SỬA / SAI, sau đó là lý do.
  - Có cột ai_* nào được điền thì trạng thái được TÍNH TỰ ĐỘNG, bỏ qua cột qa_status:
      có SAI                         → disputed (dispute_note = lý do)
      có SỬA                         → giữ nguyên, chờ sửa rồi duyệt lại
      ≥ 2 ĐẠT, chưa có PO xác nhận   → peer_reviewed
      ≥ 2 ĐẠT + po_xac_nhan = x      → approved
        (reviewed_by = "Hội đồng AI Arena (n mô hình) · PO xác nhận")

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
COUNCIL = ["ai_1", "ai_2", "ai_3"]
COUNCIL_MIN = 2
COLUMNS = (["bit_id", "ref", "name_vi", "level"] + EDITABLE
           + ["ghi_chu_soan_thao"] + COUNCIL + ["po_xac_nhan", "reviewer_comment"])
NOTES = ROOT / "docs" / "review" / "author_notes.json"


def load_pack():
    index = json.loads((DATA / "index.json").read_text(encoding="utf-8"))
    pack = []
    for rel in index["bits"]:
        path = ROOT / rel
        pack.append((path, json.loads(path.read_text(encoding="utf-8"))))
    return index, pack


def nfc(s):
    return unicodedata.normalize("NFC", s.strip()) if isinstance(s, str) else s


def load_notes():
    if NOTES.exists():
        return json.loads(NOTES.read_text(encoding="utf-8"))
    return {}


def verdict(cell):
    """ĐẠT → 'pass', SỬA → 'fix', SAI → 'fail', trống/khác → None."""
    if not cell:
        return None
    word = unicodedata.normalize("NFD", cell.strip().split()[0].upper())
    word = "".join(c for c in word if unicodedata.category(c) != "Mn")
    word = word.replace("Đ", "D").strip(":.,;-")
    return {"DAT": "pass", "PASS": "pass", "SUA": "fix", "FIX": "fix",
            "SAI": "fail", "FAIL": "fail"}.get(word)


def council_status(row):
    """Trạng thái tính từ hội đồng AI, hoặc None nếu hàng chưa có kết luận AI."""
    cells = [nfc(row.get(c) or "") for c in COUNCIL]
    cells = [c for c in cells if c]
    if not cells:
        return None
    votes = [(verdict(c), c) for c in cells]
    if any(v is None for v, _ in votes):
        return ("invalid", None, None)
    fails = [c for v, c in votes if v == "fail"]
    if fails:
        return ("disputed", None, "Hội đồng AI: " + " | ".join(fails))
    if any(v == "fix" for v, _ in votes):
        return ("needs_fix", None, None)
    if len(votes) < COUNCIL_MIN:
        return ("too_few", None, None)
    po = (row.get("po_xac_nhan") or "").strip().lower() in ("x", "✓", "có", "co", "yes", "ok")
    who = f"Hội đồng AI Arena ({len(votes)} mô hình)"
    if po:
        return ("approved", who + " · PO xác nhận", None)
    return ("peer_reviewed", who, None)


def export(out, category=None):
    _, pack = load_pack()
    if category:
        pack = [(p, b) for p, b in pack if b.get("category_id") == category]
        if not pack:
            sys.exit(f"Không có Bit nào thuộc category_id '{category}'")
    notes = load_notes()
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
                    "ghi_chu_soan_thao": notes.get(f"{bit['id']}#{u['level']}", ""),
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
            council = council_status(row)
            if council:
                kind, who, note = council
                if kind == "invalid":
                    problems.append(f"dòng {n}: {bid} L{level} cột ai_* phải bắt đầu bằng ĐẠT / SỬA / SAI — bỏ qua")
                    continue
                if kind in ("needs_fix", "too_few"):
                    msg = "hội đồng yêu cầu SỬA" if kind == "needs_fix" else f"mới có < {COUNCIL_MIN} kết luận ĐẠT"
                    print(f"ℹ️  dòng {n}: {bid} L{level} {msg} — giữ trạng thái hiện tại")
                    new.pop("qa_status", None)
                else:
                    new["qa_status"] = kind
                    if who:
                        new["reviewed_by"] = who
                    if note:
                        new["dispute_note"] = note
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
    if len(argv) not in (3, 4) or argv[1] not in ("export", "import") \
            or (argv[1] == "import" and len(argv) != 3):
        print(__doc__)
        return 2
    if argv[1] == "export":
        export(argv[2], argv[3] if len(argv) == 4 else None)
        return 0
    return import_(argv[2])


if __name__ == "__main__":
    sys.exit(main(sys.argv))
