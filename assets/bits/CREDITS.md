# Ảnh Bit — nguồn và giấy phép (IMG-001-BIT-49 · task 0.3 Legal)

Toàn bộ ảnh trong thư mục này do **AI tạo trên Arena.ai**, ngày 2026-12-10, cho dự
án MicroGems. Không dùng ảnh của bên thứ ba, không cần xin phép.

- Hướng mỹ thuật: `docs/project/lanes/IMG-001-BIT-49.md` (D35) — không vẽ hình Đức
  Phật dạng người, không chữ trong ảnh, vuông 1:1, nền sáng ấm `#FDFBF9`.
- **Ảnh mẫu phong cách**: `snp2.4` (phương án A — màu nước mềm, lá bồ-đề phát sáng
  cùng hai bàn tay dâng từ phía sau). Thầy chốt 2026-12-10. 48 ảnh sau truyền ảnh
  mẫu này vào tham số `images` của `generate_image`.
- Ảnh nguồn PNG **không commit**; chỉ commit WebP đã chuẩn hóa bằng
  `python3 tool/image_kit.py normalize-dir <thư_mục>` (1024×1024, q≈80, ≤ 200 KB).

## Lô 1 — 5 ảnh (PR 1)

| File | Bit | Nội dung (Level 1) | Kích thước |
|---|---|---|---|
| `snp2.4.webp` | Sn 2.4 Kinh Hạnh Phúc | lá bồ-đề phát sáng + hai bàn tay dâng + 8 điềm lành — **ảnh mẫu** | 51 KB |
| `sn56.11.webp` | SN 56.11 Chuyển Pháp Luân | bánh xe Pháp 8 nan trên tòa sen, hai lối rẽ hai bên | 35 KB |
| `sn22.59.webp` | SN 22.59 Vô Ngã Tướng | bình bát với năm viên sỏi, một viên nằm ngoài (năm uẩn, không bị giữ chặt) | 32 KB |
| `sn35.28.webp` | SN 35.28 Lửa Cháy | ngọn đèn nhỏ thanh thản + sáu đốm sáng dịu (giác niệm, không cảnh lửa) | 15 KB |
| `snp2.1.webp` | Sn 2.1 Kinh Châu Báu | ba viên ngọc trên ba tòa sen (Tam Bảo) | 37 KB |

Prompt rút gọn của mỗi ảnh: "flashcard Phật giáo cho bé, màu nước mềm, vuông 1:1,
nền `#FDFBF9`, một chủ thể ở giữa, không chữ, không hình người cận mặt" + câu mô tả
nội dung ở cột trên.
