# TEST-002-HIEU-NANG — Đo hiệu năng D27 + 60 FPS (tiêu chí launch #6, #7)

## Vì sao

D27: cold start ≤ 2,0 s, warm ≤ 500 ms, audio lag ≤ 50 ms, 60 FPS (Samsung A52, Redmi
Note 10). Tiêu chí #6: phiên học ≥ 60 FPS khi offline. Hiện **chưa có cách đo nào**. Số chính
thức phải đo trên máy thật (sandbox và emulator không có profile mode tin được), nhưng cần
sẵn công cụ để Thầy chỉ cắm máy và chạy một lệnh.

## Việc

1. `integration_test/hieu_nang_test.dart`: chạy một phiên học của bé (lật đủ thẻ của một
   phiên) và một phiên ôn Hành giả, bọc trong `binding.traceAction(...)` /
   `watchPerformance`, ghi tóm tắt khung hình (thời gian build/raster trung bình, p90, p99,
   số khung > 16 ms). Đo độ trễ từ lúc gọi phát audio tới lúc player báo đang phát, nếu đo được.
2. `test_driver/hieu_nang_driver.dart`: ghi kết quả ra `build/hieu_nang/*.json`.
3. `docs/qa/DO_HIEU_NANG.md` (tiếng Việt): cách Thầy đo trên máy thật, từng lệnh:
   - `flutter drive --profile --driver=test_driver/hieu_nang_driver.dart --target=integration_test/hieu_nang_test.dart`
   - cold/warm start bằng `flutter run --profile --trace-startup` (đọc `start_up_info.json`)
     hoặc `adb shell am start -W`.
   - Bảng ghi kết quả theo D27, và ngưỡng đạt/không đạt.
4. Workflow mới `.github/workflows/hieu-nang.yml`: chạy integration test trên **Android
   emulator** (ví dụ `reactivecircus/android-emulator-runner`) ở chế độ debug, **không đặt
   ngưỡng** (debug chậm, số chỉ để test không bị hỏng theo thời gian). Ghi rõ điều này trong
   annotation. Chạy khi đổi `lib/**`, `integration_test/**`, và `workflow_dispatch`.

## File được chạm

`integration_test/**`, `test_driver/**`, `docs/qa/**`, `.github/workflows/hieu-nang.yml`.
**Ngoại lệ pubspec:** được thêm đúng hai dòng `integration_test:` / `sdk: flutter` vào
`dev_dependencies` của `pubspec.yaml` (và `pubspec.lock` tương ứng). Không thêm package khác.

## Nghiệm thu

1. Workflow `hieu-nang.yml` xanh trên emulator, có annotation tóm tắt khung hình.
2. `DO_HIEU_NANG.md` đủ để Thầy làm theo không cần hỏi.
3. CI `Web preview build` và `Android debug build` xanh.
