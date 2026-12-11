# CONTENT-013-THU-XIN-PHEP — Bản nháp thư xin phép VRI và đơn vị giữ bản dịch HT. Thích Minh Châu

## Vì sao

`docs/legal/KIEM_TRA_GIAY_PHEP_v1.md` (CONTENT-010) xếp hai rủi ro **CAO**: (1) văn bản Pali
CST của VRI chỉ có điều kiện "phi thương mại, ghi công" trong README và có đề nghị "không phân
phối lại khi chưa được phép"; (2) bản dịch HT. Thích Minh Châu không có giấy phép mở. Mục 4
việc 1–2 là PO gửi thư xin phép. HUB chuẩn bị sẵn bản nháp để Thầy chỉ cần đọc, sửa và gửi.

## Việc

1. Đọc `docs/legal/KIEM_TRA_GIAY_PHEP_v1.md`, `docs/DECISIONS_v2.1.md` (D21, D26, D29) và
   `docs/CONTENT_MVP_49.md` để mô tả đúng app: MicroGems, thẻ học Pháp cho cư sĩ và người tu,
   phi thương mại, offline; mỗi Bit trích **ngắn** câu Pali CST kèm số hiệu; phần tiếng Việt
   là diễn ý của dự án, không chép nguyên văn bản dịch.
2. Viết `docs/legal/thu_xin_phep/VRI_en.md`: thư tiếng Anh gửi `help@tipitaka.org`. Nêu rõ:
   phạm vi trích (khoảng 154 đoạn ngắn + 49 tiêu đề, đếm lại từ `assets/data/*.json`), không
   phân phối lại file XML thô, cách ghi công đề xuất, phi thương mại, xin chấp thuận bằng văn
   bản. Kèm bản dịch tiếng Việt ở `VRI_vi.md` để Thầy đọc.
3. Viết `docs/legal/thu_xin_phep/BAN_DICH_MINH_CHAU_vi.md`: thư tiếng Việt gửi Viện Nghiên cứu
   Phật học Việt Nam (hoặc NXB Tôn Giáo / GHPGVN; ghi rõ "cần xác minh đơn vị giữ quyền").
   Xin phép dùng **tên kinh** theo bản dịch HT. Thích Minh Châu (xem
   `docs/review/ten_viet/CONTENT-009-TEN-VIET-49.md`) và trích ngắn có ghi công.
4. Mỗi thư có chỗ trống rõ ràng cho tên người gửi, địa chỉ liên lạc, ngày (viết dạng
   `[TÊN NGƯỜI GỬI]`). Giọng văn lễ độ, ngắn (dưới 1 trang), không hứa điều app không làm.
5. `docs/legal/thu_xin_phep/README.md`: gửi cho ai, kênh nào (email hoặc địa chỉ có nguồn
   link), cần đính kèm gì, và lưu thư trả lời ở đâu trong repo.

## Bổ sung sau D37 (2026-12-11)

Thư phải nói rõ: MicroGems **phi thương mại** theo giấy phép PolyForm Noncommercial 1.0.0 (mã)
và CC BY-NC-SA 4.0 (nội dung dự án), văn bản Pali CST **không** bị cấp lại theo hai giấy phép
đó mà giữ điều kiện của VRI, và cách ghi công VRI đã có trong `NOTICE` và mục "Nguồn & giấy
phép" của app (`APP-004-NGUON-GIAY-PHEP`). Trích nguyên câu ghi công trong `NOTICE` vào thư.

## File được chạm

**Chỉ** `docs/legal/thu_xin_phep/**`. Không gửi thư (Thầy gửi), không sửa file pháp lý khác.

## Nghiệm thu

Đủ 4 file (VRI_en, VRI_vi, BAN_DICH_MINH_CHAU_vi, README); số đoạn trích đếm từ dữ liệu thật;
mọi địa chỉ liên lạc có link nguồn công khai, không chắc thì ghi "cần xác minh"; CI xanh.
