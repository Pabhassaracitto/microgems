# CONTENT-008-KIEM-TRICH-DAN — Máy kiểm trích dẫn Pali 154 sự thật (bản Verified_Citations_v1)

## Vì sao

Tiêu chí launch #5 cần `Verified_Citations_v2.pdf` có học giả ký (Plan 0.1, 3.2). Học giả
ký nhanh và chắc hơn nhiều nếu đã có **bản máy kiểm**: từng câu `fact_pali` có thật sự nằm
trong bản CST của bài kinh được trích hay không. Hiện chưa có bước kiểm này; Hội đồng AI chỉ
đối chiếu tay, có lúc không mở được nguồn.

## Việc

1. Viết `tool/kiem_trich_dan.py` (chỉ thư viện chuẩn):
   - Đọc 154 level trong `assets/data/*.json`. Tên file CST lấy từ `source_note` (ví dụ
     `s0402m2`, `s0101m`; kệ Sn/Bv có mã riêng, đọc kỹ `source_note`).
   - Tải `romn/<file>.mul.xml` của `VipassanaTech/tipitaka-xml` **từng file** bằng
     `gh api -H "Accept: application/vnd.github.raw" repos/VipassanaTech/tipitaka-xml/contents/romn/<file>.mul.xml`
     (repo gốc ~860 MB, **không clone**). File là UTF-16, có khi UTF-8. Cache ở `/tmp` hoặc
     `~/.cache`, **không commit** file XML.
   - Chuẩn hoá cả hai phía: NFC, chữ thường, bỏ thẻ XML, bỏ dấu câu và ngoặc ‘ ’ “ ”, gộp
     khoảng trắng. Tách `fact_pali` tại `…` và `…pe…` thành các đoạn; **mỗi đoạn phải tìm
     thấy, đúng thứ tự** trong file.
   - Kết quả mỗi level: `KHỚP` (mọi đoạn), `MỘT PHẦN` (ghi đoạn nào thiếu), `KHÔNG KHỚP`,
     `KHÔNG MỞ ĐƯỢC NGUỒN` (ghi lý do). Không đoán.
   - Kiểm thêm định dạng trích dẫn theo D36 §2: văn xuôi dùng số SuttaCentral, kệ ghi
     "(CST)"; `citation` khớp `ref` của Bit.
2. Test `tool/test_kiem_trich_dan.py` với **fixture nhỏ trong repo** (không gọi mạng):
   khớp đủ, thiếu một đoạn, sai thứ tự, có `…pe…`, UTF-16.
3. Chạy thật trên 154 level, ghi `docs/review/kiem_trich_dan/Verified_Citations_v1.md`:
   bảng `bit#level | citation | file CST + đoạn | kết quả | ghi chú`, phần tóm tắt đếm theo
   kết quả, và câu đầu ghi rõ **"bản máy kiểm, chưa có chữ ký học giả"**. Kèm bản `.csv` cùng
   thư mục.

## File được chạm

`tool/kiem_trich_dan.py`, `tool/test_kiem_trich_dan.py`, `tool/fixtures/kiem_trich_dan/**`,
`docs/review/kiem_trich_dan/**`. **Không** sửa `assets/data/**`: lệch ở đâu thì ghi vào báo
cáo, HUB sửa.

## Nghiệm thu

1. Test xanh; chạy lại được bằng một lệnh, ghi lệnh trong PR.
2. Báo cáo đủ 154 dòng; PR ghi số KHỚP / MỘT PHẦN / KHÔNG KHỚP / KHÔNG MỞ ĐƯỢC và 5 lệch quan trọng nhất.
3. CI `Web preview build` xanh.
