# Bàn giao IMG-001-BIT-49 — phần còn treo

> File riêng của việc này (AGENTS.md §4 ngoại lệ). Cập nhật 2026-12-10.

## Đang ở đâu

- Nhánh: `arena/2a974197-microgems` · PR **#15** (đã bỏ draft) vào HUB `arena/fbcf9af0-microgems`.
- **PR 1 xong và xanh**: khung code (`imagePathFor`/`cardImagePathFor`), `tool/image_kit.py`,
  7 test, **5 ảnh lô 1**. Run: `48466001189` (web) · `48466001165` (size) · `48466001190` (android).
- **PR 2 đang làm**: đã có **10/44 ảnh** (lô 2 đợt 1) → `image_kit.py status` báo **15/49**.
  Commit `2d8884f`.
- **Trần của Arena: 10 ảnh mỗi lượt** (`generate_image`). Mỗi lượt chỉ sinh được 10 ảnh,
  nên 44 ảnh cần **5 lượt**. Kế hoạch: 3 đợt nữa (10 + 10 + 10) + 1 đợt 4 ảnh cuối.

## Còn thiếu 34 ảnh (thứ tự làm đề xuất)

`dc6 dc7 dc8 dc9 dc10 dc11 dc12 dc13 dc14` · `mn2 mn7 mn9 mn10 mn18 mn21 mn22 mn26 mn28
mn61 mn63 mn86 mn118 mn131 mn135` · `dn1 dn2 dn11 dn13 dn15 dn16 dn22 dn26 dn27 dn31`

Prompt đã soạn sẵn cho `dc6`–`dc11` trong lịch sử PR/phiên (xem mô tả Level 1 ở
`assets/data/<id>.json`). Công thức prompt dùng lại được:

```
Same art style, same palette, same warm off-white (#FDFBF9) background, same soft
watercolor-and-ink children's flashcard look as the reference image. Square 1:1,
single clear subject centered in the central 80%, minimal detail, plenty of empty
warm space, no text, no letters, no numbers, no human faces, no Buddha figure as a
person, nothing frightening.
New subject: <một chủ thể biểu tượng theo Level 1>
```
+ `images=["ảnh mẫu snp2.4 (phong cách A)"]`, `offer_options=false`,
`file_path=/tmp/img/src_<id>.png`.
Rồi: `cp /tmp/img/src_<id>.png /tmp/lotN/<id>.png` →
`/tmp/iv/bin/python tool/image_kit.py normalize-dir /tmp/lotN` (venv có Pillow) →
ghi bảng vào `assets/bits/CREDITS.md` → commit `feat(IMG-001-BIT-49): …`.

## Lưu ý mỹ thuật đã rút ra

- Bit "nặng" phải vẽ bằng biểu tượng, **không cảnh bạo lực**: MN 21 (cưa) → cái cưa đặt
  xuống + bàn tay mở; MN 135 → cán cân/đôi tay; DN 13 (người mù) → **tránh**, dùng hàng
  đèn dẫn đường; SN 35.28 đã làm bằng đèn + đốm sáng.
- Ảnh có người: chỉ **từ xa / từ sau lưng**, không mặt (D35).
- Mỗi ảnh ≤ 200 KB, vuông 1024. Tổng dự phóng 49 ảnh ≈ 1,7 MB (ngân sách 10 MB).

## Trước khi bỏ draft lần cuối (nếu còn commit lẻ)

Gom về 1–3 commit theo `lanes/README.md` §2b, rebase lên HUB, ghi số run CI mới vào PR.
