#!/usr/bin/env python3
"""Xuất bản nháp Verified_Citations_v2 chờ ký — CONTENT-027-VERIFIED-V2.

Tiêu chí launch #5 (Launch Criteria v2.1, docs/DECISIONS_v2.1.md §2; Plan 3.2)
là **Verified_Citations_v2.pdf có sign-off**. Hiện mới có bản máy kiểm
`docs/review/kiem_trich_dan/Verified_Citations_v1.md` + `.csv` (154/154 KHỚP
với CST), chưa có chữ ký và chưa ở dạng PDF. Công cụ này xuất **bản nháp**
để học giả Pali và Thầy (PO) ký. Công cụ **không ký thay ai, không đổi nội
dung**: nguyên văn Pali được xuất **không đổi một chữ** so với JSON.

Đọc:
  - `assets/data/index.json` (phiên bản gói + thứ tự 49 Bit) và
    `assets/data/*.json` (đủ 154 level: `fact_pali` nguyên văn, `fact_vi`,
    `citation_full`, `qa_status`…).
  - Kết quả máy kiểm `docs/review/kiem_trich_dan/Verified_Citations_v1.csv`
    (bản offline, không cần mạng/`gh`). Nếu CSV không có, công cụ thử chạy
    `tool/kiem_trich_dan.py` qua `chay()` (cần mạng để tải file CST).

Xuất (một lệnh):
  - `docs/review/kiem_trich_dan/Verified_Citations_v2.md` (bản đọc trên Git),
  - `docs/review/kiem_trich_dan/Verified_Citations_v2.pdf` (bản ký, ≤ 2 MB).

Mỗi level một mục: `bit#level`, `name_pali`/`name_vi`, `citation_full`,
file CST + số đoạn, `fact_pali` (nguyên văn), `fact_vi`, `qa_status`, kết
quả máy kiểm; có ô trống **“Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú”**.
Dòng nào máy kiểm không KHỚP thì **in đậm và ghi rõ**, không giấu.

Trang đầu: phạm vi, nguồn (CST/VRI qua `VipassanaTech/tipitaka-xml`), phiên
bản gói (`index.json`), commit Git đã xuất, ngày xuất, quy cách so khớp
(chép từ v1), dòng **“BẢN NHÁP — CHƯA CÓ CHỮ KÝ”**. Trang cuối: khung ký
cho *Học giả Pali* và *Product Owner (Pabhassara Citto)*, có ngày.

PDF dùng `reportlab` (cài từ PyPI) và phông Unicode đủ dấu Pali + tiếng
Việt: ưu tiên **Noto Sans trong `assets/fonts/`** (đã có trong repo, giấy
phép SIL OFL 1.1 — xem `assets/fonts/NotoSans-OFL.txt`, không đính phông
mới, không cần sửa `NOTICE`); nếu không có thì dùng DejaVu Sans hệ thống
(`/usr/share/fonts/truetype/dejavu/`). Đã kiểm: cả hai phông đều có đủ
`ā ī ū ṃ ṅ ñ ṭ ḍ ṇ ḷ` và dấu tiếng Việt, và đủ mọi ký tự trong dữ liệu.

Chạy:
    python3 tool/xuat_verified.py                 # xuất MD + PDF
    python3 tool/xuat_verified.py --khong-pdf     # chỉ MD (không cần reportlab)
    python3 tool/xuat_verified.py --khong-ghi     # chỉ in tóm tắt, không ghi file
    python3 tool/test_xuat_verified.py            # test offline, không cần mạng

Chỉ thư viện chuẩn cho phần MD; phần PDF cần `reportlab` (cài bằng
`pip install reportlab`). Test không bắt buộc có `reportlab`.
"""
from __future__ import annotations

import argparse
import csv
import json
import subprocess
import sys
from datetime import date
from pathlib import Path
from xml.sax.saxutils import escape as _escape_xml

ROOT_MAC_DINH = Path(__file__).resolve().parent.parent
THU_MAU = "VipassanaTech/tipitaka-xml"
INDEX_TUONG_DOI = Path("assets/data/index.json")
CSV_V1_TUONG_DOI = Path("docs/review/kiem_trich_dan/Verified_Citations_v1.csv")
MD_OUT_TUONG_DOI = Path("docs/review/kiem_trich_dan/Verified_Citations_v2.md")
PDF_OUT_TUONG_DOI = Path("docs/review/kiem_trich_dan/Verified_Citations_v2.pdf")

KET_QUA = ("KHỚP", "MỘT PHẦN", "KHÔNG KHỚP", "KHÔNG MỞ ĐƯỢC NGUỒN")
O_KY = "Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú"
DONG_BAN_NHAP = "BẢN NHÁP — CHƯA CÓ CHỮ KÝ"
GIOI_HAN_PDF = 2 * 1024 * 1024  # 2 MB

# Quy cách so khớp — chép nguyên văn từ Verified_Citations_v1
# (tool/kiem_trich_dan.py, hàm bao_cao). Không đổi một chữ.
QUY_CACH = (
    "`fact_pali` tách đoạn tại `…` và `…pe…`; chuẩn hoá NFC + chữ thường + "
    "chuẩn hoá sandhi a’nti/aṃ”ti, ī’ti/i”ti tại ranh giới ngoặc + bỏ dấu "
    "câu/ngoặc + gộp khoảng trắng; mỗi đoạn phải tìm thấy **đúng thứ tự** "
    "trong file CST. Loại khỏi văn bản đối chiếu: chú thích `<note>` và "
    "thiết bị đánh số CST (`<p rend=\"hangnum\">`, "
    "`<hi rend=\"paranum\">`) — fact trích văn chính, không trích chú thích "
    "và số tham khảo; dấu ngắt `- ` bị bỏ kèm khoảng trắng (ngắt bản in)."
)


# ── Đọc dữ liệu ──────────────────────────────────────────────────────────


def doc_index(root: Path) -> tuple[int, list[dict]]:
    """Đọc `index.json` + mọi Bit theo thứ tự index → (version, entries).

    Mỗi entry là một level với đủ trường để xuất và để test đối chiếu nguyên
    văn. Thứ tự: Bit theo `index.json`, level theo thứ tự trong JSON.
    """
    index_path = root / INDEX_TUONG_DOI
    index = json.loads(index_path.read_text(encoding="utf-8"))
    version = int(index.get("version", 0))
    entries: list[dict] = []
    for rel in index.get("bits", []):
        bit = json.loads((root / rel).read_text(encoding="utf-8"))
        bit_id = bit.get("id", Path(rel).stem)
        for lv in bit.get("intelligence_programs", []):
            entries.append(
                {
                    "dong": f"{bit_id}#{lv.get('level', '?')}",
                    "bit_id": bit_id,
                    "level": lv.get("level"),
                    "name_pali": bit.get("name_pali") or "",
                    "name_vi": bit.get("name_vi") or "",
                    "citation": (lv.get("citation") or "").strip(),
                    "citation_full": (lv.get("citation_full") or "").strip(),
                    "fact_pali": lv.get("fact_pali") or "",
                    "fact_vi": lv.get("fact_vi") or "",
                    "qa_status": (lv.get("qa_status") or "").strip(),
                    "reviewed_by": (lv.get("reviewed_by") or "").strip(),
                }
            )
    return version, entries


def doc_csv(path: Path) -> dict[str, dict[str, str]]:
    """Đọc CSV v1 → {dong: {citation, file_cst_doan, ket_qua, ghi_chu}}."""
    out: dict[str, dict[str, str]] = {}
    with open(path, encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            dong = (row.get("dong") or "").strip()
            if dong:
                out[dong] = {
                    "citation": (row.get("citation") or "").strip(),
                    "file_cst_doan": (row.get("file_cst_doan") or "").strip(),
                    "ket_qua": (row.get("ket_qua") or "").strip(),
                    "ghi_chu": (row.get("ghi_chu") or "").strip(),
                }
    return out


def lay_ket_qua_may(root: Path, csv_path: Path) -> dict[str, dict[str, str]]:
    """Lấy kết quả máy kiểm: ưu tiên CSV v1 (offline); thiếu thì chạy máy kiểm.

    Chạy máy kiểm cần mạng (`gh api` tải file CST) nên chỉ là đường dự phòng;
    đường chính là CSV đã commit trong repo.
    """
    if csv_path.exists() and csv_path.stat().st_size > 0:
        return doc_csv(csv_path)
    sys.path.insert(0, str(root / "tool"))
    import kiem_trich_dan as ktd  # noqa: E402 — chỉ khi thiếu CSV

    cache = Path.home() / ".cache" / "microgems_tipitaka"
    rows = ktd.chay(root, cache)
    return {
        r["dong"]: {
            "citation": r["cit"],
            "file_cst_doan": r["file"],
            "ket_qua": r["ket_qua"],
            "ghi_chu": r["ghi_chu"],
        }
        for r in rows
    }


def lay_commit(root: Path) -> str:
    """SHA ngắn của HEAD (để ghi vào trang đầu); lỗi thì ghi rõ, không đoán."""
    try:
        r = subprocess.run(
            ["git", "rev-parse", "--short", "HEAD"],
            cwd=root, capture_output=True, text=True, timeout=10,
        )
        if r.returncode == 0 and r.stdout.strip():
            return r.stdout.strip()
    except Exception:  # noqa: BLE001 — không có git thì ghi rõ
        pass
    return "không xác định (không đọc được git)"


def dem_ket_qua(
    entries: list[dict], ket_qua_map: dict[str, dict[str, str]]
) -> dict[str, int]:
    out = {k: 0 for k in KET_QUA}
    for e in entries:
        kq = ket_qua_map.get(e["dong"], {}).get("ket_qua", "KHÔNG MỞ ĐƯỢC NGUỒN")
        out[kq] = out.get(kq, 0) + 1
    return out


# ── Bản Markdown (thuần thư viện chuẩn, test được không cần reportlab) ────


def _dinh_dang_ket_qua(kq: str) -> str:
    """Kết quả máy kiểm cho MD: không KHỚP thì in đậm, không giấu."""
    if kq == "KHỚP":
        return "KHỚP"
    return f"**{kq}** ⚠️"


def build_md(
    entries: list[dict],
    ket_qua_map: dict[str, dict[str, str]],
    ngay: str,
    commit: str,
    version: int,
) -> str:
    """Dựng nội dung Verified_Citations_v2.md (không ghi file)."""
    d = dem_ket_qua(entries, ket_qua_map)
    tong = len(entries)
    lech_kq = [e for e in entries
               if ket_qua_map.get(e["dong"], {}).get("ket_qua", "") != "KHỚP"]
    out: list[str] = []
    out.append("# Verified_Citations_v2 — Bản nháp chờ ký (154 level)\n")
    out.append(f"> **{DONG_BAN_NHAP}**\n")
    out.append(
        "> Bản nháp để học giả Pali và Thầy (PO) ký. Công cụ này **không ký "
        "thay ai, không đổi nội dung**: nguyên văn Pali xuất **không đổi một "
        "chữ** so với `assets/data/*.json`.\n"
    )
    out.append(
        f"> Xuất ngày {ngay} · commit Git đã xuất: `{commit}` · "
        f"phiên bản gói: `index.json` version {version} (49 Bit) · "
        "test: `python3 tool/test_xuat_verified.py`\n"
    )
    out.append(
        "> Dữ liệu được đọc ở commit ghi trên; file này nằm trong commit sinh "
        "ra ngay sau đó, dữ liệu không đổi.\n"
    )
    out.append("## Phạm vi và nguồn\n")
    out.append(
        f"- **Phạm vi:** {tong} level (49 Bit, thứ tự theo "
        "`assets/data/index.json`). Mỗi level một mục kèm ô "
        f"**“{O_KY}”**.\n"
    )
    out.append(
        f"- **Nguồn Pali:** Chaṭṭha Saṅgāyana Tipiṭaka (CST/VRI) qua "
        f"`{THU_MAU}` — `romn/<mã>.mul.xml`, tải **từng file** qua `gh api` "
        "(không clone), cache ở `~/.cache/microgems_tipitaka/` (không commit "
        "XML). Xem `tool/kiem_trich_dan.py` (không sửa logic so khớp).\n"
    )
    out.append(
        "- **Tiếng Việt:** diễn ý theo D29; Pali gốc là chuẩn cuối cùng về chữ "
        "và nghĩa (D40). Sửa cơ học giữ `qa_status` (D38); cách đánh số trích "
        "dẫn theo D36 §2.\n"
    )
    out.append(f"- **Quy cách so khớp (chép từ v1):** {QUY_CACH}\n")
    out.append(
        "- **Cách ký:** học giả Pali tick **☐ đúng** hoặc **☐ cần sửa** ở mỗi "
        "mục và ghi chú nếu cần; ký khung cuối (học giả Pali + Product Owner). "
        "Dòng nào máy kiểm không KHỚP được **in đậm** — học giả mở lại nguồn "
        "CST trước khi ký.\n"
    )
    out.append("## Tóm tắt kết quả máy kiểm\n")
    out.append("| Kết quả | Số dòng |\n|---|---|")
    for k in KET_QUA:
        out.append(f"| {k} | {d[k]} |")
    out.append(f"| **Tổng** | **{tong}** |")
    out.append("")
    if not lech_kq:
        out.append(f"Không có dòng nào lệch: cả {tong} dòng đều KHỚP.\n")
    else:
        out.append(
            f"**{len(lech_kq)} dòng chưa phải KHỚP** (in đậm trong từng mục, "
            "không giấu):\n"
        )
        for e in lech_kq:
            kq = ket_qua_map.get(e["dong"], {}).get("ket_qua", "?")
            out.append(f"- **{e['dong']}** → **{kq}**")
        out.append("")
    out.append("## Nội dung 154 level (thứ tự theo `assets/data/index.json`)\n")
    for e in entries:
        kq_row = ket_qua_map.get(e["dong"], {})
        kq = kq_row.get("ket_qua", "KHÔNG MỞ ĐƯỢC NGUỒN")
        file_doan = kq_row.get("file_cst_doan", "—") or "—"
        ghi_chu = kq_row.get("ghi_chu", "")
        out.append(f"### {e['dong']} — {e['name_pali']} / {e['name_vi']}\n")
        out.append(f"- Trích dẫn: `{e['citation']}` — {e['citation_full']}")
        out.append(f"- File CST + đoạn: `{file_doan}`")
        qa = e["qa_status"] or "—"
        if e["reviewed_by"]:
            out.append(f"- Trạng thái QA: `{qa}` ({e['reviewed_by']})")
        else:
            out.append(f"- Trạng thái QA: `{qa}`")
        out.append(f"- Kết quả máy kiểm: {_dinh_dang_ket_qua(kq)}")
        if ghi_chu:
            out.append(f"- Ghi chú máy kiểm: {ghi_chu}")
        out.append("")
        out.append("**Pali (nguyên văn, không đổi một chữ):**\n")
        out.append("```")
        out.append(e["fact_pali"])
        out.append("```\n")
        out.append("**Tiếng Việt (diễn ý):**\n")
        out.append(e["fact_vi"])
        out.append("")
        out.append(f"{O_KY}: ________________________\n")
    out.append("## Trang ký cuối\n")
    out.append("### Học giả Pali\n")
    out.append("| | |\n|---|---|")
    out.append("| Họ và tên |  |")
    out.append("| Chữ ký |  |")
    out.append("| Ngày ký |  |")
    out.append("| Ghi chú (nếu có) |  |")
    out.append("")
    out.append("### Product Owner (Pabhassara Citto)\n")
    out.append("| | |\n|---|---|")
    out.append("| Họ và tên | Pabhassara Citto |")
    out.append("| Chữ ký |  |")
    out.append("| Ngày ký |  |")
    out.append("| Ghi chú (nếu có) |  |")
    out.append("")
    out.append("## Cách xuất lại\n")
    out.append("```bash")
    out.append("python3 tool/xuat_verified.py                 # xuất MD + PDF")
    out.append("python3 tool/xuat_verified.py --khong-pdf     # chỉ MD")
    out.append("python3 tool/test_xuat_verified.py            # test offline")
    out.append("```")
    out.append("")
    return "\n".join(out)


# ── Bản PDF (reportlab + Noto/DejaVu, import lười) ────────────────────────


def tim_phong(root: Path) -> dict[str, Path]:
    """Tìm 4 file phông: ưu tiên Noto trong repo, dự phòng DejaVu hệ thống.

    Không đính phông vào repo: chỉ đọc file có sẵn. Noto đã có giấy phép OFL
    trong `assets/fonts/NotoSans-OFL.txt`; DejaVu là phông tự do.
    """
    noto = root / "assets" / "fonts"
    if (noto / "NotoSans-Regular.ttf").exists():
        return {
            "regular": noto / "NotoSans-Regular.ttf",
            "bold": noto / "NotoSans-Bold.ttf",
            "italic": noto / "NotoSans-Italic.ttf",
            "bolditalic": noto / "NotoSans-BoldItalic.ttf",
        }
    dejavu = Path("/usr/share/fonts/truetype/dejavu")
    if (dejavu / "DejaVuSans.ttf").exists():
        return {
            "regular": dejavu / "DejaVuSans.ttf",
            "bold": dejavu / "DejaVuSans-Bold.ttf",
            "italic": dejavu / "DejaVuSans.ttf",
            "bolditalic": dejavu / "DejaVuSans-Bold.ttf",
        }
    raise FileNotFoundError(
        "Không tìm thấy phông Unicode đủ dấu Pali: cần "
        "`assets/fonts/NotoSans-Regular.ttf` trong repo hoặc DejaVu Sans "
        "ở `/usr/share/fonts/truetype/dejavu/`."
    )


def build_pdf(
    entries: list[dict],
    ket_qua_map: dict[str, dict[str, str]],
    ngay: str,
    commit: str,
    version: int,
    out_path: Path,
    root: Path,
) -> Path:
    """Xuất PDF bản ký (reportlab). Trả về đường dẫn file đã ghi."""
    try:
        from reportlab.lib import colors
        from reportlab.lib.enums import TA_LEFT
        from reportlab.lib.pagesizes import A4
        from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
        from reportlab.lib.units import mm
        from reportlab.pdfbase import pdfmetrics
        from reportlab.pdfbase.ttfonts import TTFont
        from reportlab.platypus import (
            KeepTogether,
            PageBreak,
            Paragraph,
            SimpleDocTemplate,
            Spacer,
            Table,
            TableStyle,
        )
    except ImportError as e:  # noqa: BLE001 — báo rõ cách cài
        raise RuntimeError(
            "Thiếu thư viện PDF: cài bằng `pip install reportlab` "
            "(hoặc chạy với --khong-pdf để chỉ xuất MD)."
        ) from e

    phong = tim_phong(root)
    pdfmetrics.registerFont(TTFont("Noto", str(phong["regular"])))
    pdfmetrics.registerFont(TTFont("Noto-Bold", str(phong["bold"])))
    pdfmetrics.registerFont(TTFont("Noto-Italic", str(phong["italic"])))
    pdfmetrics.registerFont(TTFont("Noto-BoldItalic", str(phong["bolditalic"])))
    pdfmetrics.registerFontFamily(
        "Noto", normal="Noto", bold="Noto-Bold",
        italic="Noto-Italic", boldItalic="Noto-BoldItalic",
    )

    def thieu_chu(ten_phong: str, chuoi: str) -> list[str]:
        """Ký tự có trong `chuoi` mà phông `ten_phong` không có glyph."""
        g = pdfmetrics.getFont(ten_phong).face.charToGlyph
        return [c for c in chuoi if ord(c) not in g]

    # Kiểm đủ dấu ngay khi xuất: phông thiếu ký tự thì báo rõ, không in ô vuông.
    chu_can = {c for e in entries
               for s in (e["fact_pali"], e["fact_vi"], e["citation_full"],
                         e["name_pali"], e["name_vi"])
               for c in s} | set(O_KY)
    thieu = thieu_chu("Noto", "".join(sorted(chu_can)))
    o_ky_pdf = O_KY               # dùng trong PDF (có thể bọc <font> cho ☐)
    if thieu:
        dejavu = Path("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf")
        if dejavu.exists():
            pdfmetrics.registerFont(TTFont("KyHieu", str(dejavu)))
            con_thieu = thieu_chu("KyHieu", "".join(thieu))
            for c in thieu:
                if c not in con_thieu:
                    o_ky_pdf = o_ky_pdf.replace(
                        c, f'<font face="KyHieu">{c}</font>')
            thieu = con_thieu
        if thieu:
            # Không có phông bù: chỉ chấp nhận thay ô tick bằng "[ ]"; ký tự khác
            # (dấu Pali/tiếng Việt) mà thiếu thì phải dừng, không xuất bản sai.
            con_lai = [c for c in thieu if c not in "☐"]
            if con_lai:
                raise RuntimeError(
                    "Phông thiếu glyph cho ký tự: "
                    + " ".join(f"{c!r} (U+{ord(c):04X})" for c in con_lai)
                    + " — cần phông Unicode đủ dấu Pali."
                )
            o_ky_pdf = O_KY.replace("☐", "[ ]")
    # O_KY không có ký tự HTML đặc biệt (chỉ ☐), nên dùng thẳng trong Paragraph.
    o_ky_html = o_ky_pdf

    ss = getSampleStyleSheet()
    s_title = ParagraphStyle(
        "Title2", parent=ss["Title"], fontName="Noto-Bold", fontSize=18,
        leading=24, alignment=TA_LEFT, spaceAfter=4 * mm,
    )
    s_h1 = ParagraphStyle(
        "H1", parent=ss["Heading1"], fontName="Noto-Bold", fontSize=13,
        leading=17, spaceBefore=8 * mm, spaceAfter=3 * mm,
    )
    s_h2 = ParagraphStyle(
        "H2", parent=ss["Heading2"], fontName="Noto-Bold", fontSize=11,
        leading=15, spaceBefore=6 * mm, spaceAfter=2 * mm,
    )
    s_body = ParagraphStyle(
        "Body", parent=ss["BodyText"], fontName="Noto", fontSize=10,
        leading=14, spaceAfter=2 * mm,
    )
    s_small = ParagraphStyle(
        "Small", parent=s_body, fontSize=8.5, leading=12,
    )
    s_pali = ParagraphStyle(
        "Pali", parent=s_body, fontName="Noto", fontSize=10, leading=14,
        leftIndent=4 * mm, spaceAfter=2 * mm,
    )
    s_ban_nhap = ParagraphStyle(
        "BanNhap", parent=s_body, fontName="Noto-Bold", fontSize=12,
        leading=16, textColor=colors.HexColor("#B00020"), spaceAfter=4 * mm,
    )

    def esc(s: str) -> str:
        return _escape_xml(s or "")

    def header_footer(canvas, doc) -> None:
        canvas.saveState()
        canvas.setFont("Noto", 8)
        canvas.setFillColor(colors.HexColor("#555555"))
        canvas.drawString(15 * mm, 287 * mm,
                          "MicroGems — Verified_Citations_v2 — " + DONG_BAN_NHAP)
        canvas.drawRightString(195 * mm, 287 * mm, ngay)
        canvas.drawString(15 * mm, 10 * mm,
                          f"commit {commit} · index.json v{version}")
        canvas.drawRightString(195 * mm, 10 * mm, f"Trang {doc.page}")
        canvas.restoreState()

    d = dem_ket_qua(entries, ket_qua_map)
    tong = len(entries)
    lech_kq = [e for e in entries
               if ket_qua_map.get(e["dong"], {}).get("ket_qua", "") != "KHỚP"]

    story = []
    story.append(Paragraph("Verified_Citations_v2 — Bản nháp chờ ký (154 level)",
                           s_title))
    story.append(Paragraph(DONG_BAN_NHAP, s_ban_nhap))
    story.append(Paragraph(
        "Bản nháp để học giả Pali và Thầy (PO) ký. Công cụ này <b>không ký "
        "thay ai, không đổi nội dung</b>: nguyên văn Pali xuất <b>không đổi "
        "một chữ</b> so với <font face=\"Noto\">assets/data/*.json</font>.",
        s_body))
    story.append(Paragraph(
        f"Xuất ngày {esc(ngay)} · commit Git đã xuất: "
        f"<font face=\"Noto\">{esc(commit)}</font> · phiên bản gói: "
        f"<font face=\"Noto\">index.json</font> version {esc(str(version))} "
        "(49 Bit).", s_body))
    story.append(Paragraph(
        "Dữ liệu được đọc ở commit ghi trên; file này nằm trong commit sinh "
        "ra ngay sau đó, dữ liệu không đổi.", s_small))
    story.append(Paragraph("Phạm vi và nguồn", s_h1))
    story.append(Paragraph(
        f"<b>Phạm vi:</b> {tong} level (49 Bit, thứ tự theo "
        "<font face=\"Noto\">assets/data/index.json</font>). Mỗi level một mục "
        f"kèm ô <b>“{o_ky_html}”</b>.", s_body))
    story.append(Paragraph(
        f"<b>Nguồn Pali:</b> Chaṭṭha Saṅgāyana Tipiṭaka (CST/VRI) qua "
        f"<font face=\"Noto\">{THU_MAU}</font> — "
        "<font face=\"Noto\">romn/&lt;mã&gt;.mul.xml</font>, tải <b>từng file</b> "
        "qua <font face=\"Noto\">gh api</font> (không clone). Xem "
        "<font face=\"Noto\">tool/kiem_trich_dan.py</font> (không sửa logic "
        "so khớp).", s_body))
    story.append(Paragraph(
        "<b>Tiếng Việt:</b> diễn ý theo D29; Pali gốc là chuẩn cuối cùng về "
        "chữ và nghĩa (D40). Sửa cơ học giữ <font face=\"Noto\">qa_status</font> "
        "(D38); cách đánh số trích dẫn theo D36 §2.", s_body))
    story.append(Paragraph(
        f"<b>Quy cách so khớp (chép từ v1):</b> {esc(QUY_CACH)}", s_body))
    story.append(Paragraph(
        "<b>Cách ký:</b> học giả Pali tick <b>☐ đúng</b> hoặc <b>☐ cần sửa</b> "
        "ở mỗi mục và ghi chú nếu cần; ký khung cuối (học giả Pali + Product "
        "Owner). Dòng nào máy kiểm không KHỚP được <b>in đậm</b> — học giả mở "
        "lại nguồn CST trước khi ký.", s_body))
    story.append(Paragraph("Tóm tắt kết quả máy kiểm", s_h1))
    tdata = [[Paragraph("<b>Kết quả</b>", s_body),
              Paragraph("<b>Số dòng</b>", s_body)]]
    for k in KET_QUA:
        tdata.append([Paragraph(esc(k), s_body),
                      Paragraph(str(d[k]), s_body)])
    tdata.append([Paragraph("<b>Tổng</b>", s_body),
                  Paragraph(f"<b>{tong}</b>", s_body)])
    t = Table(tdata, colWidths=[80 * mm, 30 * mm])
    t.setStyle(TableStyle([
        ("GRID", (0, 0), (-1, -1), 0.4, colors.grey),
        ("BACKGROUND", (0, 0), (-1, 0), colors.HexColor("#EEEEEE")),
    ]))
    story.append(t)
    story.append(Spacer(1, 3 * mm))
    if not lech_kq:
        story.append(Paragraph(f"Không có dòng nào lệch: cả {tong} dòng đều "
                               "KHỚP.", s_body))
    else:
        story.append(Paragraph(
            f"<b>{len(lech_kq)} dòng chưa phải KHỚP</b> (in đậm trong từng "
            "mục, không giấu):", s_body))
        for e in lech_kq:
            kq = ket_qua_map.get(e["dong"], {}).get("ket_qua", "?")
            story.append(Paragraph(
                f"<b>{esc(e['dong'])}</b> → <b>{esc(kq)}</b>", s_body))

    story.append(Paragraph("Nội dung 154 level (thứ tự theo index.json)", s_h1))
    for e in entries:
        kq_row = ket_qua_map.get(e["dong"], {})
        kq = kq_row.get("ket_qua", "KHÔNG MỞ ĐƯỢC NGUỒN")
        file_doan = kq_row.get("file_cst_doan", "—") or "—"
        ghi_chu = kq_row.get("ghi_chu", "")
        muc: list = []  # gom cả mục để không cắt ngang trang khi ký
        muc.append(Paragraph(
            f"{esc(e['dong'])} — {esc(e['name_pali'])} / {esc(e['name_vi'])}",
            s_h2))
        qa = e["qa_status"] or "—"
        qa_txt = f"{esc(qa)} ({esc(e['reviewed_by'])})" if e["reviewed_by"] else esc(qa)
        if kq == "KHỚP":
            kq_txt = "KHỚP"
        else:
            kq_txt = f"<b>{esc(kq)}</b> ⚠️"
        info = [
            [Paragraph("<b>Trích dẫn</b>", s_small),
             Paragraph(f"{esc(e['citation'])} — {esc(e['citation_full'])}", s_small)],
            [Paragraph("<b>File CST + đoạn</b>", s_small),
             Paragraph(esc(file_doan), s_small)],
            [Paragraph("<b>Trạng thái QA</b>", s_small),
             Paragraph(qa_txt, s_small)],
            [Paragraph("<b>Kết quả máy kiểm</b>", s_small),
             Paragraph(kq_txt, s_small)],
        ]
        if ghi_chu:
            info.append([Paragraph("<b>Ghi chú máy kiểm</b>", s_small),
                         Paragraph(esc(ghi_chu), s_small)])
        it = Table(info, colWidths=[42 * mm, 128 * mm])
        it.setStyle(TableStyle([
            ("GRID", (0, 0), (-1, -1), 0.4, colors.grey),
            ("BACKGROUND", (0, 0), (0, -1), colors.HexColor("#F5F5F5")),
            ("VALIGN", (0, 0), (-1, -1), "TOP"),
        ]))
        muc.append(it)
        muc.append(Paragraph("<b>Pali (nguyên văn, không đổi một chữ):</b>",
                             s_body))
        muc.append(Paragraph(esc(e["fact_pali"]), s_pali))
        muc.append(Paragraph("<b>Tiếng Việt (diễn ý):</b>", s_body))
        muc.append(Paragraph(esc(e["fact_vi"]), s_body))
        ky = Table([[Paragraph(f"{o_ky_html}: ________________________",
                               s_body)]], colWidths=[170 * mm])
        ky.setStyle(TableStyle([
            ("BOX", (0, 0), (-1, -1), 0.6, colors.black),
            ("BACKGROUND", (0, 0), (-1, -1), colors.HexColor("#FFFDE7")),
        ]))
        muc.extend([Spacer(1, 2 * mm), ky])
        story.append(KeepTogether(muc))
    story.append(PageBreak())
    story.append(Paragraph("Trang ký cuối", s_h1))
    story.append(Paragraph("Học giả Pali", s_h2))
    for label in ("Họ và tên", "Chữ ký", "Ngày ký", "Ghi chú (nếu có)"):
        row = Table([[Paragraph(f"<b>{label}</b>", s_body),
                      Paragraph("________________________________________", s_body)]],
                    colWidths=[40 * mm, 130 * mm])
        row.setStyle(TableStyle([
            ("GRID", (0, 0), (-1, -1), 0.4, colors.grey),
            ("VALIGN", (0, 0), (-1, -1), "MIDDLE"),
        ]))
        story.append(row)
        story.append(Spacer(1, 4 * mm))
    story.append(Paragraph("Product Owner (Pabhassara Citto)", s_h2))
    for label, val in (("Họ và tên", "Pabhassara Citto"), ("Chữ ký", ""),
                       ("Ngày ký", ""), ("Ghi chú (nếu có)", "")):
        row = Table([[Paragraph(f"<b>{label}</b>", s_body),
                      Paragraph(esc(val) or "________________________________________", s_body)]],
                    colWidths=[40 * mm, 130 * mm])
        row.setStyle(TableStyle([
            ("GRID", (0, 0), (-1, -1), 0.4, colors.grey),
            ("VALIGN", (0, 0), (-1, -1), "MIDDLE"),
        ]))
        story.append(row)
        story.append(Spacer(1, 4 * mm))
    story.append(Paragraph(
        "Phông chữ: Noto Sans trong <font face=\"Noto\">assets/fonts/</font> "
        "(SIL OFL 1.1) hoặc DejaVu Sans hệ thống — không đính phông mới vào "
        "repo. Giấy phép nội dung: CC BY-NC-SA 4.0; Pali CST giữ điều kiện "
        "của VRI (xem NOTICE).", s_small))

    out_path.parent.mkdir(parents=True, exist_ok=True)
    doc = SimpleDocTemplate(
        str(out_path), pagesize=A4,
        leftMargin=15 * mm, rightMargin=15 * mm,
        topMargin=18 * mm, bottomMargin=15 * mm,
        title="Verified_Citations_v2 — Bản nháp chờ ký",
        author="MicroGems",
    )
    doc.build(story, onFirstPage=header_footer, onLaterPages=header_footer)
    size = out_path.stat().st_size
    if size > GIOI_HAN_PDF:
        raise RuntimeError(
            f"PDF {size} byte vượt giới hạn 2 MB — kiểm lại phông/chữ."
        )
    return out_path


# ── Lệnh chính ───────────────────────────────────────────────────────────


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(
        description="Xuất Verified_Citations_v2.md + .pdf chờ ký (CONTENT-027)"
    )
    ap.add_argument("--root", type=Path, default=ROOT_MAC_DINH,
                    help="gốc repo (mặc định: nơi chứa tool/)")
    ap.add_argument("--csv", type=Path, default=None,
                    help="CSV v1 (mặc định: docs/review/kiem_trich_dan/Verified_Citations_v1.csv)")
    ap.add_argument("--ngay", default=None,
                    help="ngày xuất YYYY-MM-DD (mặc định: hôm nay)")
    ap.add_argument("--commit", default=None,
                    help="commit Git đã xuất (mặc định: HEAD)")
    ap.add_argument("--khong-pdf", action="store_true",
                    help="chỉ xuất MD, không cần reportlab")
    ap.add_argument("--khong-ghi", action="store_true",
                    help="chỉ in tóm tắt, không ghi file")
    args = ap.parse_args(argv)

    root = args.root
    csv_path = args.csv or (root / CSV_V1_TUONG_DOI)
    ngay = args.ngay or date.today().isoformat()
    commit = args.commit or lay_commit(root)
    version, entries = doc_index(root)
    if len(entries) != 154:
        print(f"⚠️ mong đợi 154 level, nhận {len(entries)} — dữ liệu đổi?",
              file=sys.stderr)
    ket_qua_map = lay_ket_qua_may(root, csv_path)
    thieu = [e["dong"] for e in entries if e["dong"] not in ket_qua_map]
    if thieu:
        print(f"⚠️ thiếu kết quả máy kiểm cho {len(thieu)} dòng: "
              f"{', '.join(thieu[:5])}…", file=sys.stderr)
    d = dem_ket_qua(entries, ket_qua_map)
    print(f"Đã đọc {len(entries)} level (index.json v{version}): "
          + " · ".join(f"{k} {d[k]}" for k in KET_QUA))
    if args.khong_ghi:
        return 0
    md_text = build_md(entries, ket_qua_map, ngay, commit, version)
    md_path = root / MD_OUT_TUONG_DOI
    md_path.parent.mkdir(parents=True, exist_ok=True)
    md_path.write_text(md_text, encoding="utf-8")
    print(f"Đã ghi {md_path.relative_to(root)}")
    if not args.khong_pdf:
        pdf_path = root / PDF_OUT_TUONG_DOI
        build_pdf(entries, ket_qua_map, ngay, commit, version, pdf_path, root)
        print(f"Đã ghi {pdf_path.relative_to(root)} "
              f"({pdf_path.stat().st_size} byte)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
