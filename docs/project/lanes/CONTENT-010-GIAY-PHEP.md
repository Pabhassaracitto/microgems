# CONTENT-010-GIAY-PHEP — Bản kiểm tra giấy phép v1 (Plan 0.3)

## Vì sao

Plan 0.3 (Legal & License Check) chưa làm. D29 yêu cầu kiểm cả quyền dùng bản dịch tiếng
Việt. Repo hiện **chưa có file LICENSE**, và `VipassanaTech/tipitaka-xml` không khai giấy
phép trên GitHub. Cần một bản liệt kê đủ để PO (Thầy) quyết trước khi phát hành.

## Việc

Viết `docs/legal/KIEM_TRA_GIAY_PHEP_v1.md` (tiếng Việt), một bảng cho **mọi thành phần**:
`thành phần | dùng ở đâu | nguồn | giấy phép (link) | điều kiện phải làm | rủi ro | PO cần quyết gì`.
Ít nhất gồm:

- Văn bản Pali CST (VRI, tipitaka.org) và repo `VipassanaTech/tipitaka-xml`.
- Số hiệu và dữ liệu SuttaCentral; PTS (chỉ dùng số trang/đánh số hay dùng chữ?).
- Bản dịch HT. Thích Minh Châu: app chỉ **diễn ý + trích ngắn** (D29). Ghi rõ đang dùng gì.
- opentipitaka.org (chỉ tham khảo).
- Ảnh 49 Bit (tạo bằng AI, xem `assets/bits/CREDITS.md`), audio tiếng Việt (TTS AI, xem
  `docs/audio/audio_manifest.json`).
- Font Noto Sans (OFL), các package trong `pubspec.yaml` (liệt kê giấy phép từng package,
  có thể dùng `pubspec.lock` và trang pub.dev).
- Mã nguồn của chính app: chưa có LICENSE, đề xuất 2–3 lựa chọn kèm hệ quả.

Cuối file: danh sách **việc PO phải làm** (xin phép ai, ghi công ở đâu trong app, file
NOTICE). Mỗi khẳng định về giấy phép phải có link nguồn; không chắc thì ghi "cần xác minh".
Đây là bản kiểm tra kỹ thuật, **không phải ý kiến pháp lý**: ghi câu này ở đầu file.

## File được chạm

**Chỉ** `docs/legal/**`. Không thêm LICENSE, không sửa code: HUB và Thầy quyết sau.

## Nghiệm thu

Đủ các thành phần trên, mỗi dòng có link; PR tóm tắt 3–5 rủi ro lớn nhất; CI xanh.
