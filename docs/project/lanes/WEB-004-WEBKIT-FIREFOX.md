# WEB-004-WEBKIT-FIREFOX — Kiểm offline trên WebKit (gần Safari) và Firefox

## Vì sao

Plan 3.4: offline mới kiểm bằng Chromium. Phụ huynh dùng iPhone nhiều; Safari xử lý service
worker, Cache Storage và quota khác Chromium. Playwright có WebKit trên Linux, gần Safari
nhất trong CI (không thay được máy iOS thật, nhưng bắt được lỗi sớm).

## Việc

1. Mở rộng `test_e2e/offline.spec.cjs` (hoặc tách file) để chạy **cùng bộ kiểm** trên
   `chromium`, `webkit`, `firefox`: tải gói 49 Bit, offline reload, resume, Range 206, và 3 kiểm
   cache media bền của WEB-003.
2. Ghi `navigator.storage.estimate()` và dung lượng cache sau khi tải gói, cho từng trình duyệt.
3. Kiểm nào hỏng vì **giới hạn của engine** (không phải lỗi app): đánh dấu có lý do cụ thể
   trong code và trong PR, không bỏ qua im lặng. Kiểm nào hỏng vì **lỗi app**: sửa
   `web/sw.js` hoặc code web liên quan, có test khoá.
4. `web-e2e.yml`: chạy ma trận 3 trình duyệt; annotation tóm tắt kết quả từng trình duyệt.

## File được chạm

`test_e2e/**`, `.github/workflows/web-e2e.yml`, và `web/sw.js` / `lib/services/web_offline_pack_service*.dart`
**chỉ khi** sửa lỗi thật (ghi rõ trong PR).

## Nghiệm thu

Ma trận 3 trình duyệt chạy trong CI; PR có bảng kết quả từng trình duyệt + `storage.estimate`;
mỗi kiểm bị đánh dấu có lý do; CI xanh.
