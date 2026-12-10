# WEB-003-MEDIA-CACHE — Giữ gói media offline qua các lần cập nhật web

## Vấn đề (HUB phát hiện khi nghiệm thu `WEB-002-STARTER-PACK`, 2026-12-10)

`web/sw.js` lưu audio/ảnh của starter pack vào **cùng cache với shell**,
`CACHE_NAME = microgems:<scope>:<hash build>`. Khi `activate`, service worker xoá mọi
cache cùng tiền tố khác `CACHE_NAME`. Hệ quả: **mỗi lần HUB đăng bản mới lên Pages,
người học mất toàn bộ khoảng 42 MB đã tải** và phải tải lại. Như vậy trái ý Plan 3.4
("resume download") và tốn dữ liệu di động.

## Việc

1. Tách **cache media bền** riêng, ví dụ `microgems:<scope>:media:v1`. Không xoá cache này khi
   `activate`; chỉ dọn cache shell cũ như hiện nay.
2. **Đúng nội dung khi file đổi** (HUB có thể đọc lại một clip khi Hội đồng sửa câu, D34):
   - Lúc build, sinh `media-manifest.json` gồm `{đường dẫn: sha256 (hoặc 16 ký tự đầu)}` cho
     `assets/audio/*.mp3` và `assets/bits/*.webp`. Thêm bước vào `web-e2e.yml`; nếu cần sửa
     `web-preview.yml` (file của HUB) thì ghi lệnh cụ thể vào PR để HUB thêm.
   - Mỗi entry trong cache media mang hash, ví dụ khoá `…/x.mp3?h=<hash>` hoặc header riêng.
     Khi starter pack chạy lại, file nào đổi hash thì tải lại, file **không còn** trong manifest thì xoá.
   - Thẻ tiến độ chỉ tính file có hash đúng.
3. `fetch` handler: media lấy từ cache media trước, rồi tới mạng. Range 206 giữ như hiện tại.

## Test (Chromium, mở rộng `test_e2e/offline.spec.cjs`)

- Tải gói xong → **đổi build hash** (build lại hoặc giả lập SW mới) → kích hoạt → offline →
  mọi mp3 vẫn 200 **mà không tải lại** (đếm request mạng = 0 với media).
- Đổi nội dung 1 mp3 (manifest khác hash) → chạy gói lại → chỉ đúng file đó được tải lại.
- Xoá 1 file khỏi manifest → sau khi chạy gói, file đó không còn trong cache.

## File được chạm

`web/sw.js` · `web/index.html` (nếu cần) · `test_e2e/**` · `.github/workflows/web-e2e.yml` ·
`tool/media_manifest.py` (mới, nếu sinh manifest bằng Python) · `lib/services/web_offline_pack*`
và `lib/presentation/widgets/offline_pack_card.dart` (chỉ khi cần đổi giao tiếp).

## Nghiệm thu

1. `web-e2e.yml` xanh với đủ 3 kiểm mới (ghi số run). `Web preview build`, `Size report` xanh.
2. PR ghi rõ: dung lượng tối đa có thể nằm trong cache (shell + media) không vượt 150 MB (D27),
   và cách dọn khi người dùng muốn xoá gói (nếu có nút).
