# CONTENT-028-TEN-VIET-D40 — Xét lại tên Việt 49 Bit theo D40 (Pali là chuẩn) — chỉ đề xuất

## Mục tiêu

Plan 0.5 (chuẩn hoá tên Việt 49 Bit) còn mở. THƯ-05 (`CONTENT-009-TEN-VIET-49`, PR #24) đã đề xuất theo bản dịch
HT. Thích Minh Châu: 30 giữ · **18 đề xuất đổi** · 1 chưa có nguồn (`dc14`) — bảng ở
[`docs/review/ten_viet/CONTENT-009-TEN-VIET-49.md`](../../review/ten_viet/CONTENT-009-TEN-VIET-49.md). Bảng ấy **chưa được áp**.
Sau đó Thầy quyết **D40** (2026-12-12): *Pali gốc CST là chuẩn*; bản dịch Myanmar, Thái, Sri Lanka, Việt chỉ để tham khảo
nghĩa, bản nào sát Pali thì lấy. Phiếu này xét lại **cả 49 tên** theo D40 để Thầy duyệt một lần. **Không sửa dữ liệu.**

## Việc

1. Đọc D23, D29, D39, **D40** trong `docs/DECISIONS_v2.1.md` và bảng CONTENT-009.
2. Với mỗi Bit trong `assets/data/index.json`: lấy `name_pali`, `name_vi`, `ref`; mở **tiêu đề kinh trong CST**
   (`VipassanaTech/tipitaka-xml`, `romn/<file>.mul.xml`, lấy từng file bằng `gh api … -H "Accept: application/vnd.github.raw"`,
   không clone). Với Bit khái niệm (nhóm D, `dc*`) thì đối chiếu thuật ngữ Pali chính của Bit.
3. Kiểm `name_pali` có khớp chính tả CST không (chỉ báo, không sửa).
4. Đề xuất `name_vi`: dịch **sát nghĩa tiêu đề Pali**; tham khảo tên trong bản Minh Châu (`suttacentral/sc-data`,
   `html_text/vi/pli/sutta/…`) và bản Thái/Sinhala/Myanmar (`html_text/{th,si,my}/…`) để chọn chữ, ghi bản nào sát Pali nhất.
   Giữ “tỳ-khưu”. Tên ngắn đủ đọc cho trẻ thì ghi thêm cột “tên ngắn” (không bắt buộc).
5. Viết **đúng một file** `docs/review/ten_viet/CONTENT-028-TEN-VIET-D40.md`: đầu file `Mã:`, `Mô hình:`, nguồn đã mở được; rồi
   bảng 49 dòng: `bit_id | name_pali (CST?) | name_vi hiện tại | đề xuất CONTENT-009 | đề xuất D40 | GIỮ/ĐỔI | căn cứ (file CST + chỗ) | ghi chú`.
   Cuối file: danh sách ngắn các dòng ĐỔI để Thầy đánh dấu đồng ý.

## Tiêu chuẩn (D18)

- Mỗi `ĐỔI` phải dẫn được chữ Pali tiêu đề từ file CST (đúng chữ). Không mở được nguồn thì `GIỮ` + “cần Thầy xem”.
- Không đoán; không dựa trí nhớ về bản dịch.

## File được chạm

**Chỉ** `docs/review/ten_viet/CONTENT-028-TEN-VIET-D40.md` (mới).

## Nghiệm thu

1. Đủ 49 dòng; PR ghi số GIỮ/ĐỔI và 5 đề xuất quan trọng nhất. CI `Web preview build` xanh (ghi số run).
2. HUB áp sau khi Thầy duyệt (đổi tên → thu lại clip tên Bit, D25/D34), có vết sửa.
