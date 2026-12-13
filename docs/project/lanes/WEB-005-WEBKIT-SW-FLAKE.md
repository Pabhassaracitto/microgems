# WEB-005-WEBKIT-SW-FLAKE — Tìm và sửa lỗi chập chờn E2E WebKit “SW build mới không kích hoạt”

## Mục tiêu

`web-e2e.yml` chạy kiểm offline trên Chromium, WebKit, Firefox (`test/web_offline_test.cjs`). Ca WebKit “SW build mới không
kích hoạt” thỉnh thoảng đỏ rồi chạy lại xanh (ghi trong `docs/project/AGENT-SYNC.md`, ví dụ trên `c9b288c`). HUB đang phải chạy lại
bằng `--failed`. Phiếu này tìm **nguyên nhân gốc** và sửa để ca đó ổn định, **không** nới lỏng điều cần kiểm.

## Việc

1. Đọc `test/web_offline_test.cjs`, `.github/workflows/web-e2e.yml`, phiếu `WEB-004-WEBKIT-FIREFOX.md`, `WEB-003-MEDIA-CACHE.md`,
   và mã service worker/offline pack phía web (`web/`, `lib/services/*offline*`).
2. Tái hiện: chạy riêng ca đó trên WebKit nhiều lần (ví dụ 20 lần bằng `workflow_dispatch` với ma trận lặp, hoặc vòng lặp trong
   một job), ghi tỉ lệ đỏ trước khi sửa.
3. Tìm nguyên nhân (ví dụ chờ `controllerchange`/`waiting` sai thời điểm, cache HTTP của bản build cũ, thời gian chờ cố định).
   Sửa bằng điều kiện chờ đúng sự kiện, không bằng `sleep` dài hơn; không bỏ ca, không đánh dấu “bỏ qua WebKit”.
4. Chứng minh: cùng số lần lặp sau khi sửa, 0 đỏ (ghi số run). Gỡ ma trận lặp tạm trước khi xin land.

## File được chạm

`test/web_offline_test.cjs`, `.github/workflows/web-e2e.yml`; mã SW/web chỉ khi nguyên nhân nằm ở app (ghi rõ trong PR).

## Nghiệm thu

1. PR ghi nguyên nhân gốc, tỉ lệ đỏ trước/sau, số run.
2. CI `Web E2E` (cả 3 trình duyệt) và `Web preview build` xanh.
