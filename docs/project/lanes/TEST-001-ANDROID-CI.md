# TEST-001-ANDROID-CI — Test usecase/repo + CI build Android

## Mục tiêu

1. **Test usecase và repository**, việc còn tồn trong Plan mục "Hoàn thiện kỹ thuật".
   Hiện có 64 test nhưng chưa phủ tầng dữ liệu.
2. **Workflow build Android.** CI hiện chỉ build web, nên phần Android (nhắc giờ học
   AC-51 với `flutter_local_notifications`, manifest receiver, desugaring) **chưa
   được compile lần nào**. Cần một job build APK debug để bắt lỗi trước khi Thầy
   cài lên máy thật.

## Việc

### A. Test

- `StartSessionUseCase` (`lib/domain/usecases/start_session_usecase.dart`):
  - giới hạn 3 buổi/ngày (AC-11), tối đa 30 thẻ (AC-09), xáo thứ tự;
  - chỉ lấy level `approved` khi không bật preview (D26);
  - thẻ đã cất không xuất hiện.
- `BitRepositoryImpl`, `SessionRepositoryImpl`, `ReviewRepository`: chạy Hive
  thật trong thư mục tạm (`Hive.init(tempDir)` + đăng ký adapter như
  `HiveInit`, **không** `initFlutter`). Kiểm `recordView` / `getProgress` / `retireBit`,
  lưu và đọc session, lịch SM-2 của chế độ Hành giả (D22).
- Đặt ở `test/data/**` và `test/domain/**`. Không sửa code `lib/` chỉ để dễ test.
  Nếu bắt buộc phải sửa (ví dụ inject clock), giữ thay đổi tối thiểu và ghi rõ
  trong PR.

### B. Workflow Android

- File **mới** `.github/workflows/android-build.yml`. Không sửa `web-preview.yml`,
  đó là file của HUB.
- Kích hoạt khi push `arena/**` và `main`, chỉ khi chạm `lib/**`, `android/**`,
  `pubspec.*` (dùng `paths`).
- Các bước: checkout, Java 17, `subosito/flutter-action@v2` (stable, cache),
  `flutter pub get`, `flutter build apk --debug`.
- Ghi kết quả thành **annotation** (`::notice::` / `::error::` kèm vài dòng lỗi
  Gradle cuối), vì sandbox không tải được log hay artifact.
- Upload APK làm artifact (giữ 7 ngày) để Thầy tải từ tab Actions và cài thử.
- Nếu build đỏ vì cấu hình Android có sẵn (`android/app/build.gradle.kts`,
  `AndroidManifest.xml`): sửa tối thiểu và ghi nguyên nhân gốc trong commit. Hai
  file này thuộc phạm vi lane này.

## File được chạm

`test/**` · `.github/workflows/android-build.yml` (mới) · `android/**` (chỉ khi cần
để build xanh).

## Nghiệm thu

1. Có test mới cho usecase và 3 repository. CI web `flutter test` xanh. Ghi tổng số test.
2. `android-build.yml` xanh trên nhánh của bạn (ghi số run). APK debug có trong artifact.
3. Trong PR ghi rõ: phần nào đã chứng minh bằng CI, phần nào **chưa kiểm máy thật**
   (thông báo hiện đúng giờ, quyền thông báo Android 13+).
