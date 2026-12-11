# CONTENT-015-HOIDONG-V3B — Hội đồng AI vòng 3: cột `ai_2`, 22 dòng đã sửa

## Mục tiêu

Sau `CONTENT-011-SUA-VONG2` (PR #30, index v12), **22 dòng** đã về `self_checked` và đã xoá trắng
`ai_1`/`ai_2`. Muốn lên `peer_reviewed` thì cần lại **≥ 2 kết luận ĐẠT độc lập** (D32).
Phiếu này là **một** thành viên hội đồng vòng 3, làm cột `ai_2` cho cả 22 dòng.
Thành viên kia làm cột `ai_1` ở phiếu `CONTENT-014-HOIDONG-V3A`.

**Loại trừ:** phiên đã làm `CONTENT-011-SUA-VONG2` (người sửa) và phiên đã nhận `CONTENT-014-HOIDONG-V3A`
không nhận phiếu này. **Không mở** file khác trong `docs/review/hoi_dong/`, không đọc cột
`ai_*`/`po_xac_nhan`. Lỡ thấy kết luận của người khác thì ghi rõ trong PR.

## Việc

1. Đọc **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md)
   và quyết định **D36** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách 22 khoá `bit#level`: [`docs/review/vong3_danh_sach.txt`](../../review/vong3_danh_sach.txt).
   Nội dung từng dòng: `docs/review/review_nhom_{A,B,C,D}.csv`. **Chú giải** (`chu_giai_vi`,
   `chu_giai_nguon`) không có trong CSV: đọc trong `assets/data/<bit>.json`, đúng level đó.
3. Nhật ký người sửa: [`docs/review/sua_doi/CONTENT-011-SUA-VONG2.md`](../../review/sua_doi/CONTENT-011-SUA-VONG2.md).
   Chỉ để biết đã sửa gì; **không** coi đó là bằng chứng đúng, tự kiểm lại.
4. Ngoài 5 tiêu chí, chấm thêm **tiêu chí D36**:
   - `fact_vi` chỉ nói điều mà câu Pali trích nói; diễn giải phải nằm ở `chu_giai_vi`.
   - `chu_giai_nguon` không bịa ("Chú giải, cần dẫn cụ thể" là chấp nhận được).
   - Số kinh văn xuôi theo SuttaCentral, số kệ theo CST có nhãn "(CST)" (D36 §2).
     AN 10.60 giữ `anicchāsaññā` theo CST (D36 §1): **không** bắt lỗi điều đã chốt.
   - Riêng `snp2.4#10`: `citation_full` còn thiếu nhãn "(CST)" + số kệ. Việc này thuộc định dạng
     (D38, HUB sẽ sửa sau vòng 3); **không** chấm SỬA chỉ vì lỗi định dạng này.
5. Đối chiếu Pali với `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`), lấy từng file,
   không clone. Có thể dùng `python3 tool/kiem_trich_dan.py --khong-ghi` để kiểm máy. Không đoán:
   không chắc thì **SỬA** kèm "cần kiểm lại …".
6. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-015-HOIDONG-V3B.md` theo mẫu trong `HOI_DONG_AI.md`.
   Dòng đầu phần thân là `Cột: ai_2`, rồi `Nhóm: A, B, C, D`, rồi `Mô hình: …`, rồi
   **đủ 22 dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`.
7. Tự kiểm (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-015-HOIDONG-V3B.md
# phải báo: cột ai_2, đủ 22 khoá trong vong3_danh_sach.txt, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí và tiêu chí D36 đều ổn. Không cho ĐẠT để "đủ số".
- **SỬA** phải có đề xuất làm được ngay: câu thay thế, số kinh đúng, hoặc đúng điều cần kiểm.
- **SAI** phải có dẫn chứng: đoạn Pali, số kinh, hoặc lý do giáo lý.
- Tiếng Việt là **diễn ý** (D29). Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng.
- Điểm còn mở do người sửa ghi lại (`mn26#3` sắc thái `pamuñcantu saddhaṃ`): chấm theo Pali CST;
  nếu thấy cách diễn ý hiện tại chấp nhận được thì ĐẠT, nếu không thì SỬA kèm câu thay.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-015-HOIDONG-V3B.md` (mới). Không sửa `assets/data/**`, CSV, hay file khác.

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 22 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi: số ĐẠT / SỬA / SAI, các phát hiện quan trọng nhất, nguồn Pali đã mở được.
3. Hết lượt giữa chừng: push file dở và ghi phần còn lại vào `docs/project/handoff/CONTENT-015-HOIDONG-V3B.md`.
