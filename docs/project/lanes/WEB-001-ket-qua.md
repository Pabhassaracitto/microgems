# WEB-001-OFFLINE-SIZE — Kết quả đo dung lượng và hướng dẫn thử offline

> Do agent `WEB-001-OFFLINE-SIZE` (nhánh `arena/45c71816-microgems`, PR #6) đo; HUB chép vào đây khi land (2026-12-09).
> Số đo từ run Size report `48374171719` (build **release**, không bật content preview). Bảng mới nhất luôn có trong Step Summary của workflow `Size report`.

## 1. Dung lượng (release)

MB = 1.000.000 byte; kích thước chưa nén, không phải dung lượng truyền gzip.

| Nhóm | Số file | Byte | MB |
|---|---:|---:|---:|
| assets/audio | 105 | 14472529 | 14.473 |
| assets/bits | 1 | 0 | 0.000 |
| assets/data | 50 | 162069 | 0.162 |
| assets/fonts | 9 | 990444 | 0.990 |
| Tổng assets (kể cả nhóm khác) | — | 15625042 | 15.625 |
| build/web (đã gồm assets) | 207 | 58696064 | 58.696 |

### Ngưỡng hiện tại

- Offline đầy đủ (cận trên bằng gói web): 58.696/150 MB — **ĐẠT**; còn 91.304 MB.
- Web: 58.696/120 MB — **ĐẠT**; còn 61.304 MB.
- Dải web 80–120 MB trong Spec: 80 MB không phải mức tối thiểu bắt buộc.

### Dự phóng 203 clip / 49 ảnh

| Loại | Hiện có / mục tiêu | Trung bình MB/file | Phần tăng MB |
|---|---:|---:|---:|
| Audio | 105/203 | 0.138 | 13.508 |
| Ảnh | 0/49 | chưa có mẫu | chưa tính được |

- Gói web sau phần tăng tính được: **72.204 MB**.
- **Chưa thể kết luận dự phóng đầy đủ**: thiếu mẫu Ảnh; không coi 0 ảnh là ảnh có kích thước 0.
- Ngân sách còn lại dưới ngưỡng 120 MB sau phần tăng đã biết: 47.796 MB.
- Ngân sách còn lại dưới ngưỡng 150 MB sau phần tăng đã biết: 77.796 MB.
- Để còn trong ngưỡng web 120 MB: 49 ảnh trung bình tối đa 0.975 MB/ảnh (giữ nguyên runtime và dữ liệu).
- Dự phóng tuyến tính theo file media thực; không tính file giữ chỗ/giấy phép vào số mẫu. Giữ nguyên runtime/data/fonts; không phải số đo D27.
- Đây là ngân sách gói đầy đủ, không phải lượng cache ban đầu. Audio/ảnh chưa mở sẽ chưa có offline; quota trình duyệt và dữ liệu người dùng không nằm trong số đo.



## 2. Hướng dẫn Thầy thử offline


1. Tải artifact `microgems-size-report` của run Size report nêu trên; bảng `size-report.md` cũng có trong annotation và Step Summary. Dùng số release để so ngân sách, không lấy profile làm số release.
2. Đặt `build/web` tại đường dẫn `/microgems/` trên HTTPS (hoặc localhost trên chính máy kiểm), mở `/microgems/` online. Không mở bằng `file://`. Không cần sửa base href.
3. DevTools → Application → Service Workers: xác nhận `sw.js?build=<64 ký tự hash>` đã **activated**, scope kết thúc `/microgems/`. Nếu có worker cũ/waiting, đóng hết tab rồi mở lại. Không bật “Bypass for network” và không dùng hard reload bỏ qua SW.
4. Đợi dữ liệu/font/CanvasKit và clip tải xong; nghe vài thẻ khả dụng rồi kiểm Cache Storage có URL MP3. Bản release chỉ hiện nội dung `approved` (không nới gate). Nếu chưa có thẻ approved có audio, kiểm asset audio trực tiếp khi online, không sửa nội dung để mở gate.
5. Bật chế độ máy bay hoặc DevTools Network → Offline, tải lại bình thường. App shell, chữ Việt/Pali và dữ liệu phải mở được. Nghe lại các clip đã lưu; kiểm tua/HTTP Range. Clip chưa nghe trước đó không được hứa có offline.
6. Tắt chế độ máy bay. Khi có bản build khác, mở online, đóng mọi tab rồi mở lại; kiểm hash/cache thay đổi và bản cũ được dọn trong đúng scope. Thử quota thấp: lỗi lưu clip không chặn nghe online.
7. Ghi riêng kết quả Chrome/Safari/máy thật. Hiện tại: **chưa kiểm trên trình duyệt thật**.

