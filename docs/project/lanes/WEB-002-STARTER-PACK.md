# WEB-002-STARTER-PACK — Gói 49 Bit dùng offline trên web + kiểm offline bằng trình duyệt thật

## Mục tiêu

- **Plan 1.5**: "cấu trúc starter pack 49 Bits; chiến lược tải dần cho Web".
- **Plan 3.4**: "airplane mode 49 Bits, resume download, ≤150MB".
- Nợ của `WEB-001-OFFLINE-SIZE`: "chưa kiểm trên trình duyệt thật".

Hiện `web/sw.js` precache **shell + JSON nội dung + font**. Ảnh và audio **chỉ được lưu khi
đã phát một lần** ([kết quả WEB-001](WEB-001-ket-qua.md)). Vì vậy người học bật chế độ máy
bay thì những Bit chưa nghe sẽ không có tiếng. Trên Android, mọi asset đã nằm trong APK
nên không có vấn đề này. Phiếu này chỉ dành cho **web**.

## Việc

### A. Nút "Tải gói 49 Bit để dùng offline" (tải dần, tiếp tục được)

- **Service worker** (`web/sw.js`) nhận lệnh `postMessage({type:'starter-pack'})`:
  1. Đọc `assets/AssetManifest.bin.json` (hoặc `index.json` + quy ước tên file phẳng D34)
     để lấy danh sách `assets/assets/audio/*.mp3` và `assets/assets/bits/*.webp` (ảnh 49 Bit của lane IMG, nếu đã có).
  2. Tải **tuần tự hoặc tối đa 4 song song**, bỏ qua file đã có trong cache (**tiếp tục
     được** sau khi mất mạng hoặc đóng tab). Báo tiến độ `{done,total,bytes}` về client.
  3. Không xoá gì khi lỗi giữa chừng. Lần bấm sau chỉ tải phần thiếu.
- **Flutter**: một thẻ nhỏ trên Dashboard (chỉ khi `kIsWeb`): "Dùng offline: 37/203 tệp
  · 12,4 MB" + nút Tải / Tiếp tục. Dùng `dart:js_interop` (có sẵn trong SDK, **không** thêm
  package; cần package thì ghi vào PR để HUB thêm). Code web để sau conditional import để
  build Android không vỡ.
- Chỉ thêm **một widget** vào `dashboard_screen.dart`, đặt ở phần thân, không phải AppBar
  (lane `APP-001-REVIEW-PANEL` thêm nút ở AppBar). Logic để ở file riêng.
- Xin `navigator.storage.persist()` khi người dùng bấm tải, để trình duyệt không tự xoá cache.

### B. Kiểm bằng trình duyệt thật trong CI (Playwright + Chromium headless)

- Workflow **mới** `.github/workflows/web-e2e.yml` (không sửa `web-preview.yml`, đó là
  file của HUB). Chạy khi push `arena/**` chạm `web/**`, `lib/**`, `test_e2e/**`.
- Các bước: build web release, phục vụ bằng server tĩnh, rồi chạy kịch bản
  `test_e2e/offline.spec.*`:
  1. Mở trang, chờ service worker `activated`.
  2. Bấm tải gói (hoặc gửi `postMessage` trực tiếp), chờ xong, kiểm số tệp = số mp3 trong build.
  3. `context.setOffline(true)` rồi reload. App phải khởi động được, `index.json` và **mọi**
     mp3 phải `fetch` được từ cache (status 200), Range request trả 206.
  4. Giả lập mất mạng giữa chừng lúc tải gói, rồi bấm tiếp: chỉ tải phần thiếu.
  5. Đo và ghi `::notice::` thời gian tải lần đầu và lần sau (dữ liệu tham khảo cho 3.3,
     không phải chỉ tiêu máy thật).
- Ghi kết quả thành annotation (sandbox không tải được log/artifact).

## File được chạm

`web/sw.js` · `web/index.html` (nếu cần cầu nối) · `lib/services/web_offline*.dart` (mới) ·
`lib/presentation/widgets/offline_pack_card.dart` (mới) ·
`lib/presentation/screens/dashboard/dashboard_screen.dart` (**chỉ** chèn widget) ·
`.github/workflows/web-e2e.yml` (mới) · `test_e2e/**` (mới) · `test/**` (test Dart cho phần
logic không phụ thuộc trình duyệt) · `tool/size_report.py` (nếu cần đếm thêm).

## Nghiệm thu

1. `web-e2e.yml` xanh trên nhánh của bạn, đủ 4 kiểm ở mục B (ghi số run). `Web preview build`,
   `Size report`, `Android build` xanh.
2. Tổng gói offline (shell + 203 mp3, chưa có ảnh) ≤ 120 MB web theo D25/D27. Ghi số MB thật.
3. PR ghi rõ phần đã chứng minh bằng Chromium headless trong CI, và phần **chưa kiểm**
   (Safari iOS, Firefox, chế độ máy bay trên điện thoại thật).
