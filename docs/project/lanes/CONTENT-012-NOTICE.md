# CONTENT-012-NOTICE — Kiểm kê giấy phép package gián tiếp + bản nháp NOTICE (Plan 0.3)

## Vì sao

`docs/legal/KIEM_TRA_GIAY_PHEP_v1.md` (CONTENT-010) đã kiểm 23 package trực tiếp nhưng còn
**113 package gián tiếp** trong `pubspec.lock` ghi "cần xác minh". Mục 4 của bản đó yêu cầu
file `NOTICE` / ghi công trước khi phát hành. Việc này không phụ thuộc giấy phép mã nguồn app
mà Thầy sẽ chọn sau.

## Việc

1. Đọc `pubspec.lock`. Với **từng** package (trực tiếp và gián tiếp, bỏ SDK đã ghi), ghi
   giấy phép và link nguồn (trang `pub.dev/packages/TÊN/license` hoặc file LICENSE trên
   GitHub). Chéo 2 nguồn như CONTENT-010. Không tra được thì ghi "cần xác minh", không đoán.
2. Đánh dấu nổi bật mọi package **không** phải MIT / BSD / Apache-2.0 / Zlib (ví dụ
   MPL, LGPL, GPL, giấy phép riêng) và nói rõ hệ quả cho app Android/web.
3. Viết `docs/legal/THIRD_PARTY_NOTICES.md` (bản nháp, tiếng Anh vì là văn bản phát hành,
   kèm một đoạn mở đầu tiếng Việt): ghi công VRI/tipitaka.org cho văn bản Pali CST; SuttaCentral
   (số hiệu kinh, CC0); Noto Sans (OFL 1.1, trỏ tới `assets/fonts/NotoSans-OFL.txt`); ảnh và
   audio tạo bằng AI trên Arena.ai; danh sách package kèm giấy phép.
4. Viết `docs/legal/KIEM_KE_PACKAGE_v1.md`: bảng `package | bản | trực tiếp/gián tiếp |
   giấy phép | link | ghi chú`, và tóm tắt số lượng theo từng loại giấy phép.

## File được chạm

**Chỉ** `docs/legal/THIRD_PARTY_NOTICES.md` và `docs/legal/KIEM_KE_PACKAGE_v1.md`. Không sửa
`KIEM_TRA_GIAY_PHEP_v1.md`, không thêm `LICENSE`, không sửa code hay `pubspec.*`.

## Nghiệm thu

Đủ mọi package trong `pubspec.lock`, mỗi dòng có link; PR ghi số package theo từng loại giấy
phép và danh sách package cần chú ý (nếu có); CI xanh.
