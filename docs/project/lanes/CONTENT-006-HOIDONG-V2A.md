# CONTENT-006-HOIDONG-V2A — Hội đồng AI vòng 2: cột `ai_1`, 69 dòng đã sửa

## Mục tiêu

Sau `CONTENT-005-SUA-HOIDONG` và quyết định D36, **69 dòng** đã về `self_checked` và
đã xoá trắng `ai_1`/`ai_2`. Muốn lên `peer_reviewed` thì cần lại **≥ 2 kết luận ĐẠT độc lập**
(D32). Phiếu này là **một** thành viên hội đồng vòng 2, làm cột `ai_1` cho cả 69 dòng.
Thành viên kia làm cột `ai_2` ở phiếu `CONTENT-007-HOIDONG-V2B`.

**Không mở** file khác trong `docs/review/hoi_dong/`, không đọc cột `ai_*`/`po_xac_nhan`.
Nếu lỡ thấy kết luận của người khác thì ghi rõ trong PR, vì kết luận của bạn sẽ không còn độc lập.

## Việc

1. Đọc **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md)
   và quyết định **D36** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách 69 khoá `bit#level` nằm ở [`docs/review/vong2_danh_sach.txt`](../../review/vong2_danh_sach.txt).
   Nội dung từng dòng: `docs/review/review_nhom_{A,B,C,D}.csv`. **Chú giải** (`chu_giai_vi`,
   `chu_giai_nguon`) không có trong CSV: đọc trong `assets/data/<bit>.json`, đúng level đó.
3. Nhật ký người sửa: [`docs/review/sua_doi/CONTENT-005-SUA-HOIDONG.md`](../../review/sua_doi/CONTENT-005-SUA-HOIDONG.md).
   Dùng để biết đã sửa gì; **không** coi đó là bằng chứng đúng, tự kiểm lại.
4. Ngoài 5 tiêu chí, chấm thêm **tiêu chí D36**:
   - `fact_vi` chỉ nói điều mà câu Pali trích nói; diễn giải phải nằm ở `chu_giai_vi`.
   - `chu_giai_nguon` không bịa. Ghi "Chú giải, cần dẫn cụ thể" là chấp nhận được; nếu con
     biết nguồn cụ thể (tên Chú giải, đoạn) thì đề xuất trong dòng SỬA.
   - Số kinh văn xuôi theo SuttaCentral, số kệ theo CST có nhãn "(CST)" (D36 §2).
     AN 10.60 giữ `anicchāsaññā` theo CST (D36 §1): **không** bắt lỗi điều đã chốt này.
5. Đối chiếu Pali với `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`) khi làm được.
   Không đoán: không chắc thì **SỬA** kèm "cần kiểm lại …".
6. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md` theo mẫu trong `HOI_DONG_AI.md`.
   Dòng đầu phần thân là `Cột: ai_1`, rồi `Nhóm: A, B, C, D`, rồi `Mô hình: …`, rồi
   **đủ 69 dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`.
7. Tự kiểm (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md
# phải báo: cột ai_1, đủ 69 khoá trong vong2_danh_sach.txt, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí và tiêu chí D36 đều ổn. Không cho ĐẠT để "đủ số".
  Vòng 1 có một thành viên chấm 72/75 ĐẠT trong khi người kia chấm ~35: HUB coi đó là dấu hiệu nương tay.
- **SỬA** phải có đề xuất làm được ngay: câu thay thế, số kinh đúng, hoặc đúng điều cần kiểm.
- **SAI** phải có dẫn chứng: đoạn Pali, số kinh, hoặc lý do giáo lý.
- Tiếng Việt là **diễn ý** (D29). Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md` (mới). Không sửa `assets/data/**`, CSV, hay file
khác của HUB.

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 69 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi: số ĐẠT / SỬA / SAI, 3–5 phát hiện quan trọng nhất, nguồn Pali đã mở được.
3. Nếu hết lượt giữa chừng: push file đang làm dở và ghi phần còn lại vào
   `docs/project/handoff/CONTENT-006-HOIDONG-V2A.md`.
