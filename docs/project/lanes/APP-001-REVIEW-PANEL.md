# APP-001-REVIEW-PANEL — Bảng duyệt cho người duyệt / PO (Plan 1.4b)

## Mục tiêu

Plan 1.4b: "Reviewer panel đổi `qa_status`". Thầy (PO) cần **đọc và xác nhận** các sự
thật Hội đồng AI đã chấm (D32) ngay trên điện thoại hoặc web, không phải mở Google Sheet.

**Vì sao không sửa trạng thái trực tiếp trong app:** nội dung nằm trong asset chỉ đọc
(`assets/data/*.json`), và mọi thay đổi trạng thái phải đi qua cổng của HUB
(`tool/content_sheet.py` + `tool/hoi_dong.py`), vì nội dung Pháp chỉ HUB sửa (D29/D32).
Vì vậy bảng duyệt **đề xuất** thay đổi bằng một danh sách văn bản. HUB nhập danh sách,
và gate sẽ chặn dòng chưa đủ 2 ĐẠT.

## Việc

1. Màn mới **"Bảng duyệt"** (`lib/presentation/screens/reviewer/**`). Chỉ có khi
   `QAGateService.contentPreview == true` (bản release **không bao giờ** có màn này,
   cũng không có lối vào).
2. Lối vào: một nút ở `actions` của AppBar màn Dashboard (icon `fact_check`), chỉ hiện khi
   preview. Chỉ thêm đúng nút này, **không sửa phần khác** của `dashboard_screen.dart`
   (lane `WEB-002-STARTER-PACK` cũng chạm file này ở chỗ khác).
3. Nội dung màn:
   - Danh sách **mọi Bit × level** (kể cả `draft`/`disputed`, vì đây là màn của người
     duyệt, không phải người học). Lấy dữ liệu từ repository/asset hiện có, **không** đi
     qua `canRelease`.
   - Mỗi dòng: `bit_id#level`, tên Việt, chip `qa_status` có màu, `reviewed_by`.
   - Bộ lọc theo trạng thái và theo nhóm (category), ô tìm theo `bit_id`/tên. Có số đếm
     theo trạng thái ở đầu màn (ví dụ "approved 0 · peer_reviewed 12 · self_checked 142").
   - Chạm vào dòng: xem `fact_vi`, `fact_pali`, `citation_full`, `dispute_note`.
   - Dòng `peer_reviewed` có ô **"PO xác nhận"**. Lưu cục bộ (Hive box riêng
     `po_confirmations`, không cần package mới), để tắt app mở lại vẫn còn.
   - Nút **"Sao chép danh sách xác nhận"** dùng `Clipboard.setData` (Flutter services, không
     cần package). Văn bản có dạng:
     ```
     # PO xác nhận — MicroGems — <ngày>
     snp2.4#1
     dc6#2
     ```
     Đây đúng là đầu vào của `python3 tool/hoi_dong.py po <file>`.
4. Chữ trên màn bằng tiếng Việt, hiển thị đúng dấu Pali (font Noto Sans đã đóng gói).

## Test

- Widget test: màn ẩn khi `preview=false` (tiêm cờ qua tham số hoặc constructor, đừng đọc
  hằng `contentPreview` trực tiếp trong widget để còn test được).
- Bộ lọc và số đếm đúng trên dữ liệu giả có đủ 5 trạng thái.
- Ô "PO xác nhận" chỉ bật cho `peer_reviewed`. Văn bản sao chép đúng định dạng, có thứ tự ổn định.
- Lưu và đọc lại xác nhận qua Hive trong thư mục tạm (cách làm như `test/data/**`).

## File được chạm

`lib/presentation/screens/reviewer/**` (mới) · `lib/services/po_confirmation_*.dart`
(mới, nếu cần) · `lib/presentation/screens/dashboard/dashboard_screen.dart` (**chỉ** thêm nút
AppBar) · `test/presentation/reviewer/**`, `test/services/**` (mới). Hive box mới thì mở
ở chỗ khởi tạo hiện có; chạm tối thiểu và ghi rõ trong PR.

## Nghiệm thu

1. CI `Web preview build` xanh (analyze 0 cảnh báo + test). CI `Android build` xanh. Ghi số run.
2. Ảnh chụp màn (chạy `flutter test` với golden **không** bắt buộc). Mô tả trong PR cách Thầy mở màn
   trên Pages (bản xem trước).
3. Ghi rõ: bản release không có màn này (chỉ ra dòng code bảo đảm điều đó).
