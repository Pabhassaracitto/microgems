# CONTENT-009-TEN-VIET-49 — Đề xuất chuẩn hoá tên Việt 49 Bit theo bản HT. Thích Minh Châu

## Vì sao

D29 và Plan 0.5: tên kinh tiếng Việt chuẩn hoá theo bản dịch HT. Thích Minh Châu. Hiện
`name_vi` do người soạn tự đặt, chưa đối chiếu. Người tu và cư sĩ quen tên trong bản HT. Minh
Châu (ví dụ "Kinh Đại Niệm Xứ"), lệch tên làm giảm độ tin cậy.

## Việc

1. Với từng Bit trong `assets/data/*.json` (49 Bit): đọc `ref`, `name_vi`, `name_pali`.
2. Tìm tên bài kinh trong bản dịch HT. Thích Minh Châu: nguồn công khai như budsas.org,
   thuvienhoasen.org, hoặc bản tiếng Việt trên SuttaCentral (ghi rõ người dịch). Ghi **URL cụ
   thể** cho từng tên. Không tìm được thì ghi "chưa tìm được nguồn", **không đoán**.
3. Nhóm D (Khái niệm Pháp học, `dc*`) không phải tên kinh: giữ tên khái niệm, chỉ đề xuất nếu
   thuật ngữ khác cách dịch quen thuộc của HT. Minh Châu (ghi nguồn).
4. Ghi `docs/review/ten_viet/CONTENT-009-TEN-VIET-49.md`: bảng
   `bit_id | ref | name_vi hiện tại | tên theo HT. Minh Châu | nguồn (URL) | đề xuất | lý do`,
   và phần tóm tắt: bao nhiêu tên giữ, bao nhiêu đề xuất đổi, bao nhiêu chưa có nguồn. Tên
   cho trẻ cần ngắn: nếu tên HT. Minh Châu dài, đề xuất thêm một dạng ngắn và nói rõ.

## File được chạm

**Chỉ** `docs/review/ten_viet/**`. Không sửa `assets/data/**`. HUB áp dụng sau khi Hội đồng
vòng 2 xong, và đọc lại 49 clip tên Bit nếu tên đổi.

## Nghiệm thu

Đủ 49 dòng, mỗi đề xuất đổi có URL nguồn; PR ghi số giữ / đổi / chưa có nguồn; CI xanh.
