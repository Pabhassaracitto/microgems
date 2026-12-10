# IMG-003-VE-LAI-DC11 — Vẽ lại ảnh dc11

## Mục tiêu

Ảnh `assets/bits/dc11.webp` (IMG-002) vẽ một hoa bốn cánh với **bốn tia sáng xếp thành
hình chữ thập**. Trong ứng dụng Pháp cho trẻ và hành giả, hình này dễ bị đọc thành biểu
tượng tôn giáo khác. HUB nghiệm thu IMG-002 nhưng yêu cầu vẽ lại riêng ảnh này.

## Việc

1. Đọc `assets/data/dc11.json` (Bit "bốn điều an ủi", tâm không oán, không hại, thanh tịnh).
2. Vẽ lại **một ảnh** theo phong cách A, lấy `assets/bits/snp2.4.webp` làm mẫu, đặt cạnh bộ
   49 ảnh hiện có cho đồng đều. Gợi ý: bốn ngọn đèn nhỏ quanh một hoa sen, hoặc bốn chiếc lá
   bồ-đề tỏa đều. **Không** dùng bố cục chữ thập, không chữ, không người.
3. Chuẩn hóa bằng `python3 tool/image_kit.py normalize-dir <thư mục>` rồi chép đè
   `assets/bits/dc11.webp`. Cập nhật dòng dc11 trong `assets/bits/CREDITS.md`.
4. `python3 tool/image_kit.py status` phải vẫn 49/49 và dưới 10 MB.

## File được chạm

`assets/bits/dc11.webp`, `assets/bits/CREDITS.md`. Không chạm file khác.

## Nghiệm thu

PR nhỏ, 1 commit, có ảnh xem trước trong mô tả PR (hoặc nêu cách xem), CI xanh.
