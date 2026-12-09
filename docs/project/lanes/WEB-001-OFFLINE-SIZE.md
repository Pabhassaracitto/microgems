# WEB-001-OFFLINE-SIZE — Dung lượng gói + offline/PWA (Spec 1.5 · 3.4 · chuẩn bị đo D27)

## Mục tiêu

Biết **bằng số** app nặng bao nhiêu và còn bao nhiêu chỗ. Bảo đảm bản web dùng
được **offline** sau lần mở đầu. Ngưỡng Spec: offline 49 Bit ≤ 150 MB (3.4), web
80–120 MB (1.5).

Hiện trạng: audio khoảng 15 MB (105 clip; đủ 203 clip ước khoảng 35 MB), font khoảng
1 MB, data khoảng 0,2 MB. Ảnh ước ≤ 10 MB (việc `IMG-001-BIT-49`). `web/manifest.json` vẫn là bản
mặc định của Flutter (tên "microgems", mô tả "A new Flutter project.", màu xanh).

## Việc

1. **Báo cáo dung lượng tự động**: `tool/size_report.py`.
   - Cộng dung lượng theo nhóm: `assets/audio`, `assets/bits`, `assets/data`,
     `assets/fonts`. Nếu chạy sau build thì cộng thêm `build/web`. In bảng markdown.
   - So với ngưỡng (150 MB tổng, 120 MB web) và **dự phóng** khi đủ 203 clip audio
     và 49 ảnh, dựa trên kích thước trung bình hiện có.
   - Chạy trong **workflow mới** `.github/workflows/size-report.yml` (sau
     `flutter build web --release`). Kết quả ghi thành annotation và Step Summary.
     Không sửa `web-preview.yml`.
2. **Offline cho web:**
   - Kiểm tra bản Flutter stable hiện tại còn service worker mặc định hay không
     (các bản mới đã bỏ dần `flutter_service_worker.js`). Nếu không còn: viết service
     worker tối giản `web/sw.js`, đăng ký trong `web/index.html`. Precache app shell
     (`index.html`, `main.dart.js`, `flutter_bootstrap.js`, `canvaskit/*`, font,
     `assets/AssetManifest*`, `assets/assets/data/*`). Ảnh và audio dùng chiến lược
     cache-first lúc chạy (nghe đến đâu lưu đến đó).
   - Đổi `CACHE_VERSION` theo hash build để không bị kẹt bản cũ.
   - Không làm hỏng Pages: base href là `/microgems/`, nên mọi đường dẫn phải
     tương đối.
3. **`web/manifest.json`:** tên "MicroGems", `short_name` "MicroGems", mô tả tiếng
   Việt ngắn, màu theo `AppTheme` (`lib/core/theme/app_theme.dart`), `lang: "vi"`.
   Không đổi icon (icon thuộc việc ảnh, để sau).
4. **Test:** test Dart thuần cho phần nào có logic Dart. Nếu chỉ có JS/Python thì
   thêm một bước trong `size-report.yml` để kiểm `web/sw.js` hợp lệ (ví dụ `node
   --check web/sw.js`) và kiểm `size_report.py` chạy được.

## File được chạm

`tool/size_report.py` · `.github/workflows/size-report.yml` (mới) · `web/index.html`
· `web/manifest.json` · `web/sw.js` (mới) · `test/**` · `docs/project/lanes/WEB-001-ket-qua.md`
(mới: bảng số đo và hướng dẫn thử offline).

## Nghiệm thu

1. `size-report.yml` xanh, có bảng dung lượng hiện tại và dự phóng (ghi số run).
2. Bản build web vẫn chạy (CI `Web preview build` xanh).
3. `WEB-001-ket-qua.md` có hướng dẫn Thầy thử offline: mở trang, nghe vài thẻ, bật chế
   độ máy bay, tải lại. Phần **chưa kiểm trên trình duyệt thật** ghi rõ là chưa kiểm.
4. Không thêm package Flutter mới. Nếu thật sự cần thì ghi yêu cầu vào PR.
