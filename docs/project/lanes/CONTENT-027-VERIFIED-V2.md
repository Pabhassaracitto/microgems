# CONTENT-027-VERIFIED-V2 — Bản nháp `Verified_Citations_v2.pdf` chờ ký (tiêu chí launch #5)

## Mục tiêu

Tiêu chí launch #5 (Launch Criteria v2.1, `docs/DECISIONS_v2.1.md` §2; Plan 3.2) là **`Verified_Citations_v2.pdf` có sign-off**.
Hiện mới có bản máy kiểm `docs/review/kiem_trich_dan/Verified_Citations_v1.md` + `.csv` (154/154 KHỚP với CST), chưa có
chữ ký và chưa ở dạng PDF. Phiếu này làm **công cụ xuất** và **bản nháp PDF** để học giả Pali và Thầy (PO) ký. Phiếu này
không ký thay ai, không đổi nội dung.

## Việc

1. Đọc D18, D29, D36, D38, D40 và §2 trong `docs/DECISIONS_v2.1.md`; đọc `tool/kiem_trich_dan.py` (đừng sửa logic so khớp).
2. Viết `tool/xuat_verified.py`: đọc `assets/data/*.json` (đủ 154 level, thứ tự theo `assets/data/index.json`) và kết quả
   `python3 tool/kiem_trich_dan.py --khong-ghi` (hoặc `Verified_Citations_v1.csv`), xuất:
   - `docs/review/kiem_trich_dan/Verified_Citations_v2.md` (bản đọc trên Git),
   - `docs/review/kiem_trich_dan/Verified_Citations_v2.pdf` (bản ký).
3. Mỗi level một mục: `bit#level`, `name_pali` / `name_vi`, `citation_full`, file CST + số đoạn, `fact_pali` (nguyên văn),
   `fact_vi`, `qa_status`, kết quả máy kiểm; có ô trống **“Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú”**.
4. Trang đầu: phạm vi, nguồn (CST/VRI qua `VipassanaTech/tipitaka-xml`), phiên bản gói (`index.json`), commit Git đã
   xuất, ngày xuất, quy cách so khớp (chép từ v1), dòng **“BẢN NHÁP — CHƯA CÓ CHỮ KÝ”**. Trang cuối: khung ký cho
   *Học giả Pali* và *Product Owner (Pabhassara Citto)*, có ngày.
5. PDF: dùng thư viện Python cài từ PyPI (ví dụ `reportlab` hoặc `fpdf2`) và **một phông Unicode đủ dấu Pali**
   (ví dụ DejaVu Sans, có trong gói `matplotlib`, hoặc Noto). Kiểm hiển thị đúng `ā ī ū ṃ ṅ ñ ṭ ḍ ṇ ḷ` và dấu tiếng Việt.
   Không commit phông nếu giấy phép không cho; nếu phải đính phông thì ghi giấy phép vào `NOTICE`. PDF ≤ 2 MB.
6. Viết `tool/test_xuat_verified.py`: đủ 154 mục, đúng thứ tự, không thiếu `fact_pali`, ô ký có mặt, chạy được không cần mạng
   (dùng CSV v1 khi không có `gh`).

## Tiêu chuẩn

- Nguyên văn Pali **không** được đổi một chữ khi xuất (so lại với JSON trong test).
- Dòng nào máy kiểm không KHỚP thì in đậm và ghi rõ, không giấu.

## File được chạm

`tool/xuat_verified.py`, `tool/test_xuat_verified.py`, `docs/review/kiem_trich_dan/Verified_Citations_v2.md`,
`docs/review/kiem_trich_dan/Verified_Citations_v2.pdf`, (nếu cần) `NOTICE`. **Không** sửa `assets/data/**`, `tool/kiem_trich_dan.py`.

## Nghiệm thu

1. Một lệnh xuất lại được (ghi trong PR); test xanh.
2. PDF mở được, đủ 154 mục, dấu Pali đúng (đính 1–2 ảnh chụp trang trong PR nếu được).
3. CI `Web preview build` xanh (ghi số run).
