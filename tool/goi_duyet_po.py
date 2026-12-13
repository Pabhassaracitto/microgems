#!/usr/bin/env python3
"""Gói duyệt PO cho MicroGems (CONTENT-030-GOI-DUYET-PO).

Đọc bảng duyệt ``docs/review/review_nhom_{A,B,C,D}.csv`` (utf-8-sig) và
``assets/data/*.json`` (chỉ đọc), rồi xuất gói duyệt dễ đọc trên điện thoại
trong ``docs/review/po/GOI_DUYET_<NHÓM>.md``.

Chỉ những dòng *đủ điều kiện* mới vào gói:

  * có ít nhất 2 kết luận ``ĐẠT`` (ai_1 / ai_2 / ai_3),
  * không có kết luận ``SỬA`` hay ``SAI``,
  * chưa có PO xác nhận (``po_xac_nhan`` chưa có ``x``).

Cách dùng:

    python3 tool/goi_duyet_po.py
        Sinh lại toàn bộ gói + README.

    python3 tool/goi_duyet_po.py --out /tmp/po
        Xuất ra thư mục khác (dùng cho test, không đụng repo).

    python3 tool/goi_duyet_po.py --danh-sach "duyệt hết A trừ snp2.4#7, sn56.11#2"
        Sinh ``docs/review/po/danh_sach_po.txt`` đúng định dạng dòng lệnh
        ``python3 tool/hoi_dong.py po <danh_sach>``. Tool KHÔNG chạy ``po``.

Chỉ dùng thư viện chuẩn Python 3.8+.
"""
from __future__ import annotations

import argparse
import csv
import json
import math
import re
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from content_sheet import COUNCIL, COUNCIL_MIN, verdict  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
REVIEW = ROOT / "docs" / "review"
DATA = ROOT / "assets" / "data"
PO = REVIEW / "po"

GROUPS = ("A", "B", "C", "D")
MAX_ITEMS = 40
PO_OK = ("x", "✓", "có", "co", "yes", "ok")

GROUP_RE = re.compile(r"(?<![A-Za-z0-9])([A-D])(?![A-Za-z0-9])", re.IGNORECASE)
EXC_SPLIT_RE = re.compile(r"\b(?:ngoại\s+trừ|loại\s+trừ|trừ|except)\b", re.IGNORECASE)
KEY_RE = re.compile(r"\b([a-z][a-z0-9.]*)#(\d+)\b", re.IGNORECASE)


def nfc(value) -> str:
    return unicodedata.normalize("NFC", str(value).strip()) if value is not None else ""


def load_pack():
    """Trả về (index.json, {bit_id: bit_json})."""
    index = json.loads((DATA / "index.json").read_text(encoding="utf-8"))
    pack = {}
    for rel in index.get("bits", []):
        bit = json.loads((ROOT / rel).read_text(encoding="utf-8"))
        pack[bit["id"]] = bit
    return index, pack


def read_sheet(path: Path):
    with open(path, encoding="utf-8-sig", newline="") as f:
        reader = csv.DictReader(f)
        return list(reader.fieldnames or []), list(reader)


def votes(row: dict) -> list[tuple[str, str | None]]:
    """Các cột ai_* có nội dung, dạng (cột, verdict)."""
    out = []
    for col in COUNCIL:
        cell = nfc(row.get(col) or "")
        if cell:
            out.append((col, verdict(cell)))
    return out


def is_eligible(row: dict) -> bool:
    """Đủ điều kiện vào gói duyệt PO."""
    got = votes(row)
    if len(got) < COUNCIL_MIN:
        return False
    if any(v != "pass" for _, v in got):
        return False
    return nfc(row.get("po_xac_nhan") or "").lower() not in PO_OK


def council_summary(row: dict) -> str:
    got = votes(row)
    cols = ", ".join(col for col, _ in got)
    return f"{len(got)}/{len(got)} ĐẠT ({cols})"


def item_key(row: dict) -> str:
    return f"{nfc(row.get('bit_id') or '')}#{int(row['level'])}"


def item_lines(row: dict, bit: dict) -> list[str]:
    key = item_key(row)
    level = int(row["level"])
    name = nfc(bit.get("name_vi") or row.get("name_vi") or "")
    ref = nfc(bit.get("ref") or "")
    head = f"- [ ] **{key}** — {name}"
    if ref:
        head += f" · {ref}"
    head += f" · Level {level}"

    lines = [head]
    pali = nfc(row.get("fact_pali") or "")
    if pali:
        lines.append(f"  - **Pali:** {pali}")
    vi = nfc(row.get("fact_vi") or "")
    if vi:
        lines.append(f"  - **Việt:** {vi}")

    citation = nfc(row.get("citation") or "")
    citation_full = nfc(row.get("citation_full") or "")
    cite_parts = []
    if citation and citation not in citation_full:
        cite_parts.append(citation)
    if citation_full:
        cite_parts.append(citation_full)
    elif citation:
        cite_parts.append(citation)
    if cite_parts:
        lines.append(f"  - **Trích dẫn:** {' · '.join(cite_parts)}")

    note = nfc(row.get("ghi_chu_soan_thao") or "")
    if note:
        lines.append(f"  - **Chú giải:** {note}")

    lines.append(f"  - **Hội đồng:** {council_summary(row)}; không SỬA/SAI.")
    return lines


def build_all():
    """Đọc 4 nhóm, trả về (index, {nhóm: {'items': [...], 'rows': [...]}})."""
    index, pack = load_pack()
    data = {}
    for group in GROUPS:
        path = REVIEW / f"review_nhom_{group}.csv"
        if not path.exists():
            raise SystemExit(f"Thiếu bảng duyệt: {path.relative_to(ROOT)}")
        _, rows = read_sheet(path)
        items = []
        for row in rows:
            if not is_eligible(row):
                continue
            bit_id = nfc(row.get("bit_id") or "")
            bit = pack.get(bit_id)
            if bit is None:
                raise SystemExit(f"{group}: Bit '{bit_id}' không có trong assets/data")
            items.append({
                "key": item_key(row),
                "lines": item_lines(row, bit),
                "row": row,
                "bit": bit,
            })
        data[group] = {"items": items, "rows": rows}
    return index, data


def split_chunks(items: list[dict]) -> list[list[dict]]:
    """Chia danh sách thành các file ≤ MAX_ITEMS dòng, cân bằng nếu cần."""
    n = len(items)
    if n <= MAX_ITEMS:
        return [items]
    n_chunks = math.ceil(n / MAX_ITEMS)
    while math.ceil(n / n_chunks) > MAX_ITEMS:
        n_chunks += 1
    size = math.ceil(n / n_chunks)
    return [items[i:i + size] for i in range(0, n, size)]


def file_name(group: str, index: int, total_chunks: int) -> str:
    if total_chunks == 1:
        return f"GOI_DUYET_{group}.md"
    return f"GOI_DUYET_{group}{index}.md"


def package_header(group: str, part: int, total_parts: int, count: int,
                   version, items: list[dict]) -> list[str]:
    title = f"# Gói duyệt PO — Nhóm {group}"
    if total_parts > 1:
        title += f" ({part}/{total_parts})"
    example = ", ".join(it["key"] for it in items[:2]) or "bit#level"
    lines = [
        title,
        "",
        f"Dữ liệu: `docs/review/review_nhom_{group}.csv` + `assets/data/*.json` (gói v{version}).",
        "Chỉ gồm các dòng **đủ điều kiện**: ≥ 2 kết luận ĐẠT, không SỬA/SAI, "
        "chưa PO xác nhận (`po_xac_nhan` chưa có `x`).",
        "",
        "**Cách duyệt bằng một câu:** trả lời Thầy, ví dụ:",
        "",
        f"- `duyệt hết {group}`",
        f"- `duyệt hết {group} trừ {example}`",
        "- `duyệt hết A, B` (nhiều nhóm)",
        "",
        "Thầy không cần tick tay từng ô; câu trả lời được chuyển thành danh sách "
        "cho `python3 tool/hoi_dong.py po` (HUB chạy, agent không chạy).",
        "",
    ]
    if total_parts > 1:
        lines.append(f"## Phần {part}/{total_parts} — {count} dòng")
    else:
        lines.append(f"## {count} dòng")
    lines.append("")
    return lines


def write_readme(out_dir: Path, index: dict, data: dict, stats: dict) -> None:
    total = sum(stats[group]["total"] for group in GROUPS)
    no_vote = []
    for group in GROUPS:
        for row in data[group]["rows"]:
            po = nfc(row.get("po_xac_nhan") or "").lower()
            approved = nfc(row.get("qa_status") or "").lower() == "approved"
            if not votes(row) and po not in PO_OK and not approved:
                no_vote.append(f"`{item_key(row)}`")

    lines = [
        "# Gói duyệt PO — MicroGems",
        "",
        f"Mục tiêu: đưa **{total} dòng `peer_reviewed` → `approved`** để đạt tiêu chí "
        "launch #2 và #4 (D24, D26). Gói hiện tại dựa trên `assets/data/index.json` "
        f"v{index.get('version', '?')}.",
        "",
        "## Tiến độ",
        "",
        "| Nhóm | File | Dòng đủ điều kiện | Đã PO x trong gói | Còn lại |",
        "|---|---|---:|---:|---:|",
    ]
    for group in GROUPS:
        files = ", ".join(f"`{name}`" for name in stats[group]["files"])
        lines.append(
            f"| {group} | {files} | {stats[group]['total']} | 0 | {stats[group]['total']} |"
        )
    lines += [
        f"| **Tổng** | | **{total}** | **0** | **{total}** |",
        "",
    ]
    note = (f"Ngoài ra, `dc2#3` (nhóm D) đã `approved` từ trước và không nằm trong "
            f"{total} dòng này.")
    if no_vote:
        note += (" Các dòng chỉ có `self_checked`, chưa có kết luận Hội đồng ("
                 + ", ".join(no_vote) + ") đang chờ vòng 7, không vào gói.")
    lines += [note, ""]

    lines += [
        "## Thứ tự nên duyệt",
        "",
        "1. **Nhóm A** — `GOI_DUYET_A.md`; bắt đầu với `snp2.4#1` … `snp2.4#10` "
        "(Bit mẫu Mangala, đủ 10 level — D24), rồi các Bit còn lại trong A.",
        "2. **Nhóm B** — `GOI_DUYET_B.md`.",
    ]
    if stats["C"]["chunks"] > 1:
        sizes = stats["C"]["sizes"]
        lines.append(
            f"3. **Nhóm C** — `GOI_DUYET_C1.md` ({sizes[0]} dòng) rồi "
            f"`GOI_DUYET_C2.md` ({sizes[1]} dòng); chia 2 file để mỗi file ≤ 40 dòng."
        )
    else:
        lines.append(f"3. **Nhóm C** — {', '.join(f'`{n}`' for n in stats['C']['files'])}.")
    lines += [
        f"4. **Nhóm D** — {', '.join(f'`{n}`' for n in stats['D']['files'])}.",
        "",
        "## Cách trả lời",
        "",
        "Một câu, ví dụ:",
        "",
        "- `duyệt hết A` — duyệt cả nhóm A.",
        "- `duyệt hết A trừ snp2.4#7, sn56.11#2` — duyệt A trừ hai dòng đó.",
        "- `duyệt hết A, B` — duyệt cả hai nhóm.",
        "- `duyệt hết` — duyệt tất cả.",
        "",
        "Tool chuyển câu trả lời thành `docs/review/po/danh_sach_po.txt`; HUB chạy "
        "`python3 tool/hoi_dong.py po` sau khi Thầy duyệt.",
        "",
        "## Ghi chú",
        "",
        "- Tool chỉ đọc `docs/review/review_nhom_*.csv` và `assets/data/**`; "
        "không sửa CSV hay dữ liệu nội dung.",
        "- Không chạy `hoi_dong.py po` từ agent: tool chỉ sinh danh sách, HUB mới chạy.",
        "- `po` chỉ đánh `x` cho dòng ≥ 2 ĐẠT sạch (D32); dòng SỬA/SAI không vào gói.",
    ]
    (out_dir / "README.md").write_text("\n".join(lines).rstrip() + "\n", encoding="utf-8")


def write_package(out_dir: Path, index: dict, data: dict) -> dict:
    out_dir = Path(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    stats = {}
    for group in GROUPS:
        items = data[group]["items"]
        chunks = split_chunks(items)
        files = []
        sizes = []
        for part, chunk in enumerate(chunks, 1):
            name = file_name(group, part, len(chunks))
            files.append(name)
            sizes.append(len(chunk))
            lines = package_header(group, part, len(chunks), len(chunk),
                                   index.get("version", "?"), items)
            for item in chunk:
                lines.extend(item["lines"])
            lines.append("")
            (out_dir / name).write_text("\n".join(lines).rstrip() + "\n", encoding="utf-8")
        stats[group] = {
            "total": len(items),
            "files": files,
            "sizes": sizes,
            "chunks": len(chunks),
        }
    write_readme(out_dir, index, data, stats)
    return stats


def parse_approval(text: str) -> tuple[list[str], list[str]]:
    """Tách câu trả lời thành (nhóm được duyệt, khoá ngoại trừ)."""
    text = nfc(text or "")
    split = EXC_SPLIT_RE.search(text)
    head, tail = (text[:split.start()], text[split.end():]) if split else (text, "")

    groups = []
    for match in GROUP_RE.finditer(head):
        group = match.group(1).upper()
        if group in GROUPS and group not in groups:
            groups.append(group)

    excludes = []
    for match in KEY_RE.finditer(tail):
        key = f"{match.group(1).lower()}#{int(match.group(2))}"
        if key not in excludes:
            excludes.append(key)
    return groups, excludes


def build_listing(text: str, data: dict) -> tuple[list[str], list[str]]:
    """Trả về (danh sách khoá theo thứ tự gói, cảnh báo)."""
    groups, excludes = parse_approval(text)
    warnings = []
    if not groups:
        groups = list(GROUPS)
    groups = [group for group in groups if group in data]

    eligible_keys = {
        item["key"] for group in data for item in data[group]["items"]
    }
    for key in excludes:
        if key not in eligible_keys:
            warnings.append(
                f"`{key}` không có trong gói (chưa đủ điều kiện hoặc đã được duyệt)."
            )

    keys = []
    for group in groups:
        for item in data[group]["items"]:
            key = item["key"]
            if key in excludes or key in keys:
                continue
            keys.append(key)
    return keys, warnings


def write_listing(out_dir: Path, text: str, data: dict) -> tuple[list[str], list[str], Path]:
    keys, warnings = build_listing(text, data)
    out_dir = Path(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    path = out_dir / "danh_sach_po.txt"
    body = "\n".join(keys) + ("\n" if keys else "")
    path.write_text(body, encoding="utf-8")
    return keys, warnings, path


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--out", default=str(PO),
                        help="thư mục xuất gói (mặc định docs/review/po)")
    parser.add_argument("--danh-sach", metavar="CÂU_TRẢ_LỜI",
                        help="sinh danh sách cho hoi_dong.py po từ một câu trả lời")
    args = parser.parse_args(argv)

    index, data = build_all()
    out_dir = Path(args.out)

    if args.danh_sach is not None:
        keys, warnings, path = write_listing(out_dir, args.danh_sach, data)
        print(f"Đã ghi {len(keys)} dòng: {path}")
        for warning in warnings:
            print(f"⚠️  {warning}")
        return 0

    stats = write_package(out_dir, index, data)
    for group in GROUPS:
        print(f"{group}: {stats[group]['total']} dòng → {', '.join(stats[group]['files'])}")
    print(f"Tổng: {sum(stats[g]['total'] for g in GROUPS)} dòng")
    return 0


if __name__ == "__main__":
    sys.exit(main())
