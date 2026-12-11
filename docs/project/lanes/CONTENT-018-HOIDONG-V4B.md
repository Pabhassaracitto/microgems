# CONTENT-018-HOIDONG-V4B — Hội đồng AI vòng 4: cột `ai_2`, 3 dòng HUB đã sửa

## Mục tiêu

Hội đồng vòng 3 (#35 THƯ-14, #36 THƯ-15) đưa **151/154 dòng** lên `peer_reviewed`. Ba dòng còn một SỬA
đã được HUB sửa đúng theo đề xuất (nhật ký: [`docs/review/sua_doi/HUB-SUA-VONG3.md`](../../review/sua_doi/HUB-SUA-VONG3.md)),
về `self_checked`, xoá trắng `ai_*`. Muốn lên `peer_reviewed` cần lại **≥ 2 kết luận ĐẠT độc lập** (D32).
Phiếu này là **một** thành viên hội đồng vòng 4, làm cột `ai_2` cho cả 3 dòng.
Thành viên kia làm cột `ai_1` ở phiếu `CONTENT-017-HOIDONG-V4A`.

**Loại trừ:** phiên đã làm THƯ-14 hoặc THƯ-15 (đã chấm và đề xuất sửa chính các dòng này), và phiên đã nhận
`CONTENT-017-HOIDONG-V4A`, không nhận phiếu này. **Không mở** file khác trong `docs/review/hoi_dong/`, không đọc cột
`ai_*`/`po_xac_nhan`. Lỡ thấy kết luận của người khác thì ghi rõ trong PR.

## Việc

1. Đọc **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md)
   và quyết định **D36** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách 3 khoá: [`docs/review/vong4_danh_sach.txt`](../../review/vong4_danh_sach.txt) — `mn21#3`, `dc2#3`, `dc11#3`.
   Nội dung: `docs/review/review_nhom_{C,D}.csv`. **Chú giải** (`chu_giai_vi`, `chu_giai_nguon`) đọc trong
   `assets/data/<bit>.json`, đúng level đó.
3. Nhật ký HUB sửa chỉ để biết đã sửa gì; **không** coi đó là bằng chứng đúng, tự kiểm lại với CST.
4. Ngoài 5 tiêu chí, chấm thêm **tiêu chí D36**: `fact_vi` chỉ nói điều câu Pali trích nói; diễn giải
   nằm ở `chu_giai_vi`; `chu_giai_nguon` không bịa.
5. Đối chiếu Pali với `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`), lấy từng file, không clone
   (MN 21: `s0201m`; AN 8.39: `s0404m1`; AN 3.65: `s0402m2`). Không chắc thì **SỬA** kèm "cần kiểm lại …".
6. `dc11#3`: thẻ nói "bốn điều an ủi" (AN 3.65) trong Bit "Tứ Vô Lượng Tâm". Việc có đổi đoạn Pali hay không là
   quyết định của Thầy, **không** chấm SỬA vì lý do phạm vi này; chỉ chấm đoạn hiện có có đúng không.
7. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-018-HOIDONG-V4B.md` theo mẫu trong `HOI_DONG_AI.md`:
   `Cột: ai_2`, `Nhóm: C, D`, `Mô hình: …`, rồi **đủ 3 dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`.
8. Tự kiểm (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-018-HOIDONG-V4B.md
# phải báo: cột ai_2, 3 dòng, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí và tiêu chí D36 đều ổn.
- **SỬA** phải có câu thay thế làm được ngay. **SAI** phải có dẫn chứng.
- Tiếng Việt là **diễn ý** (D29). Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-018-HOIDONG-V4B.md` (mới).

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 3 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi: số ĐẠT / SỬA / SAI và lý do từng dòng.
