# CONTENT-003-HOIDONG-AD2 — Hội đồng AI: cột `ai_2`, nhóm A, D (79 sự thật)

## Mục tiêu

Nút thắt lớn nhất trước launch: **0/154 sự thật `approved`**. Bản phát hành chỉ hiện
`approved` (D26), mà muốn `approved` thì cần **≥ 2 kết luận ĐẠT độc lập** của Hội đồng AI
cộng xác nhận của PO (D32). Phiếu này là **một** thành viên hội đồng, làm cột `ai_2` cho
nhóm A (Kinh nền tảng, 37 dòng) + D (Khái niệm Pháp học, 42 dòng).

Bạn là thành viên **thứ hai**. Thành viên thứ nhất có thể đã nộp kết luận vào HUB. **Không mở** file khác trong `docs/review/hoi_dong/`, **không đọc** cột `ai_1`/`ai_2`/`ai_3`/`po_xac_nhan`. Nếu lỡ thấy kết luận của người khác thì ghi rõ trong PR, vì kết luận của bạn sẽ không còn độc lập.

## Việc

1. Đọc quy trình và **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md),
   mục "Lời nhắc cho hội đồng" và "Thành viên hội đồng là agent Arena".
2. Đọc `docs/review/review_nhom_A.csv` và `docs/review/review_nhom_D.csv`: các cột `bit_id` … `ghi_chu_soan_thao`. Cột `ghi_chu_soan_thao` là
   ghi chú của người soạn, chỉ ra chỗ cần chú ý (số kinh, dị bản, câu diễn theo Chú giải).
3. Đối chiếu Pali với `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`) khi làm
   được. Không đoán: không chắc thì **SỬA** kèm "cần kiểm lại …".
4. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-003-HOIDONG-AD2.md` theo mẫu trong
   `HOI_DONG_AI.md`. Dòng đầu phần thân là `Cột: ai_2`, rồi `Nhóm: A, D`, rồi
   **đủ 79 dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`.
5. Tự kiểm trước khi bỏ draft (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-003-HOIDONG-AD2.md
# phải báo: cột ai_2, 79/79 dòng của nhóm A, D, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí đều ổn. Không cho ĐẠT để "đủ số".
- **SỬA** phải có đề xuất làm được ngay: câu thay thế, số kinh đúng, hoặc đúng điều cần kiểm.
- **SAI** phải có dẫn chứng: đoạn Pali, số kinh, hoặc lý do giáo lý.
- Tiếng Việt là **diễn ý**, không phải bản dịch nguyên văn (D29). Đừng bắt lỗi chỉ vì khác
  câu chữ bản HT. Thích Minh Châu. Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-003-HOIDONG-AD2.md` (mới). Không sửa `assets/data/**`, CSV, hay file
khác của HUB: đề xuất sửa nằm trong dòng SỬA, HUB sẽ sửa.

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 79/79 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi: số ĐẠT / SỬA / SAI, 3–5 phát hiện quan trọng nhất, và nguồn Pali đã mở được.
3. Nếu hết lượt giữa chừng: push file đang làm dở (dòng nào đã chấm thì giữ) và ghi phần còn
   lại vào `docs/project/handoff/CONTENT-003-HOIDONG-AD2.md`.
