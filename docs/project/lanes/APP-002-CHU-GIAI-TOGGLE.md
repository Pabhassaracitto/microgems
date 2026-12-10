# APP-002-CHU-GIAI-TOGGLE — Hiện/ẩn chú giải (D36 §3), mặc định ẩn

## Mục tiêu

Thầy chốt: câu chú giải **mặc định ẩn, bật lên được khi cần** (D36). Dữ liệu mỗi level có
thể có 2 trường mới (lane `CONTENT-005-SUA-HOIDONG` điền):

```json
"chu_giai_vi": "Câu giải thích ngắn",
"chu_giai_nguon": "Chú giải Sāratthappakāsinī (SN 46.14)"
```

## Việc

1. **Model:** thêm `chuGiaiVi`, `chuGiaiNguon` (mặc định `''`) vào `IntelligenceUnit` (entity) và
   `IntelligenceUnitHive`, đọc từ JSON trong `fromJson`. Adapter Hive viết tay
   (`bit_hive_model.g.dart`): thêm field index mới. Dữ liệu Hive cũ không có field thì đọc
   ra `''`, **không được vỡ** (có test).
2. **ContentValidator:** có `chu_giai_vi` mà thiếu `chu_giai_nguon` thì báo lỗi. Có nguồn mà
   thiếu câu thì báo cảnh báo.
3. **Công tắc "Hiện chú giải"** ở Dashboard, cạnh công tắc nhắc giờ học. **Mặc định tắt**,
   lưu bền (Hive `meta_box`, không thêm package).
4. **Hiển thị khi bật**, dưới câu học, trong khối chữ nhỏ màu dịu, nhãn "Chú giải · <nguồn>":
   - panel cha mẹ (`parent_ip_panel.dart`);
   - mặt sau thẻ ở màn Hành giả (`review_screen.dart`);
   - màn "Nguồn & trích dẫn".
   **Buổi học của bé (`session_screen` / `child_card_view`) không bao giờ hiện** (có test).
5. **Bảng duyệt** (`reviewer_panel_screen`, APP-001): sheet chi tiết **luôn** hiện chú giải
   (người duyệt cần thấy), không phụ thuộc công tắc.

## Test

- `fromJson` có và không có trường; Hive cũ đọc ra `''`.
- Validator: thiếu nguồn → lỗi.
- Widget: tắt → không thấy chú giải; bật → thấy ở 3 màn; buổi học bé không bao giờ thấy.
- Dùng JSON giả trong test, **không** sửa `assets/data/**` (lane CONTENT-005 đang giữ).

## File được chạm

`lib/domain/entities/bit_entity.dart` · `lib/data/models/bit_hive_model*.dart` ·
`lib/domain/content/content_validator.dart` · `lib/presentation/widgets/parent_ip_panel.dart` ·
`lib/presentation/screens/review/review_screen.dart` · màn "Nguồn & trích dẫn" ·
`lib/presentation/screens/reviewer/**` · `lib/presentation/screens/dashboard/dashboard_screen.dart`
(chỉ thêm công tắc) · một provider/service cài đặt nhỏ nếu cần · `test/**`.

## Nghiệm thu

CI `Web preview build` (analyze 0 cảnh báo + test) và `Android build` xanh, ghi số run. PR nêu
rõ dòng code bảo đảm buổi học của bé không bao giờ hiện chú giải.
