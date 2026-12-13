# TEST-004-CHECKLIST-THIET-BI — Phiếu đo trên máy thật cho Thầy (Plan 3.3 hiệu năng D27, 3.4 offline)

## Mục tiêu

Tiêu chí launch #6 (≥ 60 FPS offline) và #7 (D27: khởi động lạnh ≤ 2,0 s, ấm ≤ 500 ms, trễ audio ≤ 50 ms) và Plan 3.4 (chế độ
máy bay đủ 49 Bit, tải tiếp khi đứt, ≤ 150 MB) **cần đo trên máy thật** (Samsung A52, Redmi Note 10). CI đã có phần web
(`web-e2e.yml`) và công cụ đo (`tool/chay_do_hieu_nang.sh`, `integration_test/hieu_nang_test.dart`, `docs/qa/DO_HIEU_NANG.md`).
Người đo là Thầy, không phải kỹ sư. Phiếu này viết **phiếu đo từng bước bằng tiếng Việt** và một chỗ ghi kết quả.

## Việc

1. Đọc D27, D19 và §2 trong `docs/DECISIONS_v2.1.md`; `Plan.md` 3.3, 3.4; `docs/qa/DO_HIEU_NANG.md`; `tool/chay_do_hieu_nang.sh`;
   workflow `android-build.yml` (lấy file APK ở đâu) và `hieu-nang.yml`.
2. Viết `docs/qa/CHECKLIST_THIET_BI.md`:
   - chuẩn bị: tải APK từ CI (đường dẫn cụ thể), cài, bật chế độ nhà phát triển nếu cần (từng bước có tên mục cài đặt Android);
   - từng phép đo: mục tiêu (con số), cách đo **không cần máy tính** nếu được (đồng hồ bấm giờ, quay màn hình 60 fps, “Hiển thị
     cập nhật GPU/Profile HWUI”), cách đo **có máy tính** (`chay_do_hieu_nang.sh`, `adb`), đo mấy lần, lấy số nào;
   - offline: tải gói, bật chế độ máy bay, mở đủ 49 Bit (danh sách để đánh dấu), ngắt mạng giữa chừng khi tải rồi bật lại;
     xem dung lượng app trong Cài đặt;
   - bảng kết quả để điền (máy, Android, bản build/commit, từng số đo, ĐẠT/KHÔNG).
3. Viết `docs/qa/KET_QUA_THIET_BI.md`: mẫu trống để HUB chép kết quả Thầy gửi, và câu trả lời mẫu Thầy chỉ cần điền số.

## File được chạm

`docs/qa/CHECKLIST_THIET_BI.md`, `docs/qa/KET_QUA_THIET_BI.md` (mới). Không đổi code (nếu thấy công cụ đo thiếu, ghi đề xuất trong PR).

## Nghiệm thu

1. Phiếu đủ mọi số của D27 và Plan 3.4, mỗi bước có con số mục tiêu và cách ghi. PR ghi ước lượng thời gian Thầy cần.
2. CI `Web preview build` xanh (ghi số run).
