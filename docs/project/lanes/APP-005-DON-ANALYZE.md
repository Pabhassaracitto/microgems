# APP-005-DON-ANALYZE — Dọn cảnh báo `flutter analyze` (không đổi hành vi app)

## Mục tiêu

Bước Analyze trong `web-preview.yml` đang `continue-on-error` với `--no-fatal-warnings`, nên cảnh báo tích dần. Ví dụ đã
biết: import thừa `domain/entities/bit_entity.dart` ở `lib/presentation/screens/dashboard/dashboard_screen.dart:21`.
Phiếu này đưa `flutter analyze` về **0 warning** (info thì giảm hết mức hợp lý), **không đổi hành vi**.

## Việc

1. Chạy `flutter analyze` (trong CI nếu phiên không có Flutter: đọc log bước “Analyze”, hoặc thêm tạm bước in log).
2. Sửa từng cảnh báo trong `lib/**` và `test/**`: import thừa, biến không dùng, `deprecated_member_use` (đổi sang API mới
   tương đương), `use_build_context_synchronously` (thêm kiểm `mounted`)… Không đổi giao diện, chữ hiển thị, logic duyệt nội
   dung (`qa_gate_service.dart`) hay lịch nhắc.
3. Khi đã về 0 warning: trong `web-preview.yml` bỏ `--no-fatal-warnings` ở bước Analyze (giữ `--no-fatal-infos`) để cảnh báo
   mới làm đỏ CI.
4. `flutter test` phải xanh như trước.

## File được chạm

`lib/**`, `test/**` (chỉ sửa cảnh báo), `.github/workflows/web-preview.yml` (chỉ cờ của bước Analyze), `analysis_options.yaml`
(chỉ nếu cần, không tắt luật để “lách”). **Không** sửa `assets/**`.

## Nghiệm thu

1. PR ghi số cảnh báo trước/sau (lấy từ log CI). `flutter analyze` 0 warning.
2. CI `Web preview build`, `Android build`, `Web E2E` xanh (ghi số run).
