# APP-003-VONG-DOI-D28 — Đối chiếu Lifecycle + Dashboard với MicroView PRD v4.0 (tiêu chí #9)

## Vì sao

Tiêu chí launch #9 (D28): *tuân thủ hành vi Lifecycle + Dashboard của MicroView PRD v4.0*.
D28 ghi "đã có trong code (30 lượt xem, cất thẻ, mở lại sau 30 ngày, Dashboard 3 buổi)",
nhưng **chưa có bảng đối chiếu từng điều**, và chưa chắc mỗi hành vi có test khoá.

## Việc

1. Đọc MicroView PRD v4.0 và code lifecycle/dashboard của MicroView (repo công khai
   `Pabhassaracitto/microview`, đọc qua `gh api`; **không** sửa repo đó).
2. Lập bảng `docs/qa/D28-VONG-DOI.md`: `điều trong PRD | MicroView làm thế nào | MicroGems ở
   file/hàm nào | test nào khoá | khớp / lệch / không áp dụng (lý do)`. Đủ mọi điều về
   lifecycle và Dashboard.
3. Hành vi đã khớp mà **chưa có test**: viết test khoá (`test/**`).
4. Hành vi **lệch** mà PRD bắt buộc và nằm trong spec MicroGems: sửa trong `lib/**`, có test.
   Lệch vì MicroGems cố ý khác (D22 Hành giả, D26 chỉ `approved`…): ghi "không áp dụng" kèm số
   quyết định, không sửa.
5. Không thêm tính năng ngoài spec (D21).

## File được chạm

`lib/domain/**`, `lib/presentation/screens/dashboard/**`, `lib/services/**` (chỉ khi sửa
lệch), `test/**`, `docs/qa/**`. Không chạm `assets/**`, `web/**`.

## Nghiệm thu

Bảng đủ mọi điều; mỗi dòng "khớp" có test; PR ghi số khớp / lệch đã sửa / không áp dụng;
CI `Web preview build` + `Android debug build` xanh.
