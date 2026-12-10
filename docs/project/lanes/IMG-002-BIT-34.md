# IMG-002-BIT-34 — 34 ảnh Bit còn lại (tiếp `IMG-001-BIT-49`)

## Đang ở đâu

`IMG-001-BIT-49` đã land **15/49 ảnh** cùng khung code (`imagePathFor`, `tool/image_kit.py`).
Phiên đó đã hết lượt. Đọc **bàn giao** [`docs/project/handoff/IMG-001-BIT-49.md`](../handoff/IMG-001-BIT-49.md):
có danh sách 34 Bit còn thiếu, công thức prompt và lưu ý mỹ thuật.

## Việc

1. `python3 tool/image_kit.py status` → phải báo thiếu đúng 34 Bit.
2. Với mỗi Bit: đọc Level 1 trong `assets/data/<id>.json`, chọn **một biểu tượng**, rồi gọi
   `generate_image` với `images=["assets/bits/snp2.4.webp"]` (ảnh mẫu phong cách A, Thầy đã chọn) và
   `offer_options=false`. Theo đúng hướng mỹ thuật D35 trong `lanes/IMG-001-BIT-49.md`:
   không hình Đức Phật dạng người, người chỉ ở xa hoặc từ sau lưng, không chữ, nền `#FDFBF9`, vuông.
3. **Không** dùng hình giống chữ, số, hay dấu câu. Ví dụ: làn khói uốn thành dấu "?" là
   không đạt (ảnh `an3.65` hiện có hình này, **vẽ lại** ảnh đó trong lô cuối).
4. Chuẩn hoá bằng `tool/image_kit.py normalize-dir` (≤ 200 KB/ảnh), ghi `assets/bits/CREDITS.md`.
5. **Arena giới hạn 10 ảnh mỗi lượt.** Làm theo lô 10 ảnh, xong mỗi lô thì commit và push
   ngay, rồi bình luận PR. Thầy nhắn "tiếp tục" thì làm lô sau. Hết phiên giữa chừng thì
   cập nhật `docs/project/handoff/IMG-002-BIT-34.md`.

## File được chạm

`assets/bits/**` · `docs/project/handoff/IMG-002-BIT-34.md`. Không sửa code (khung đã có).

## Nghiệm thu

`image_kit.py status` báo **49/49**, `assets/bits/` ≤ 10 MB. CI `Web preview build`,
`Size report` và `Web offline E2E` xanh. PR có lưới ảnh nhỏ (contact sheet) hoặc mô tả từng ảnh
để HUB duyệt nhanh.
