# Hội đồng AI duyệt nội dung MicroGems (D32)

> **Mục đích:** thay cho việc chờ học giả Pali, nội dung được duyệt bởi một **hội đồng gồm ít nhất 2 mô hình AI độc lập** trên Arena, rồi **Product Owner xác nhận** trước khi phát hành.
> **Vì sao cần ≥ 2 mô hình và mô hình soạn không được tự duyệt:** một mô hình có thể sai một cách tự tin. Hai mô hình độc lập cùng sai ở cùng một chỗ thì ít gặp hơn nhiều. Mô hình đã soạn bản nháp chỉ được *tự kiểm* (`self_checked`), không được tính là người duyệt.

## Quy trình (mỗi đợt duyệt khoảng 15–20 phút)

1. Mở Google Sheet **“MicroGems · Duyệt nội dung nhóm A”**, **“… nhóm B”**, **“… nhóm C”** hoặc **“… nhóm D”** (thư mục *MicroGems — Duyệt nội dung* trên Drive).
2. Mở Arena ở chế độ **so sánh hai mô hình** (side-by-side / battle). Dán **lời nhắc** bên dưới, kèm 5–10 dòng của bảng (copy các cột `bit_id` … `ghi_chu_soan_thao`).
3. Mỗi mô hình trả lời một dòng kết luận cho từng sự thật. Dán kết luận của mô hình thứ nhất vào cột `ai_1`, mô hình thứ hai vào cột `ai_2` (cột `ai_3` dùng khi hai mô hình bất đồng).
4. Thầy (Product Owner) đọc các dòng có hai kết luận **ĐẠT**; nếu đồng ý thì gõ `x` vào cột `po_xac_nhan`.
5. Tải bảng về dạng CSV (Tệp → Tải xuống → .csv) rồi gửi lại; con chạy:
   `python3 tool/content_sheet.py import review.csv` → trạng thái được tính tự động:

| Kết luận của hội đồng | Trạng thái mới | App phát hành có hiện không? |
|---|---|---|
| Có ít nhất một **SAI** | `disputed` + ghi lý do | Không |
| Có **SỬA** (chưa có SAI) | giữ nguyên, sửa rồi duyệt lại | Không |
| ≥ 2 **ĐẠT**, chưa có `x` | `peer_reviewed` | Không (chỉ bản xem trước) |
| ≥ 2 **ĐẠT** + `x` của PO | `approved` | **Có** |

Người học nhìn thấy ai đã duyệt: màn “Nguồn & trích dẫn” hiện `reviewed_by` = *“Hội đồng AI Arena (2 mô hình) · PO xác nhận”*. Ghi như vậy để minh bạch, không ghi là học giả duyệt.

## Lời nhắc cho hội đồng (copy nguyên văn)

```
Bạn là thành viên hội đồng thẩm định nội dung Phật học Theravāda cho ứng dụng
học thuộc kinh (người học: trẻ em, cư sĩ, người xuất gia). Mỗi dòng dưới đây là
một "sự thật" gồm: bản Pali (trích từ Chaṭṭha Saṅgāyana Tipiṭaka – VRI), câu
tiếng Việt (diễn ý, không phải bản dịch nguyên văn), và trích dẫn.

Hãy thẩm định ĐỘC LẬP từng dòng theo 5 tiêu chí:
1. Trung thành: tiếng Việt có diễn đạt đúng ý bản Pali không? Có thêm ý không
   có trong kinh, hoặc bỏ sót ý quan trọng không?
2. Giáo lý: có điểm nào sai với giáo lý Theravāda không (thuật ngữ: khổ, vô
   ngã, ái, Niết-bàn, lậu hoặc…)?
3. Pali: bản Pali có lỗi chính tả, dấu, hoặc ghép sai đoạn không? Có dị bản
   đáng lưu ý không?
4. Trích dẫn: số kinh / số kệ có khớp với đoạn trích không (theo cách đánh số
   PTS / SuttaCentral)?
5. Sư phạm: câu có rõ, dễ hiểu và đủ ngắn cho một thẻ học không?

Trả lời MỖI dòng đúng một dòng, theo mẫu:
<bit_id>#<level>: ĐẠT | SỬA: <đề xuất cụ thể> | SAI: <lỗi và dẫn chứng>
Chỉ dùng ĐẠT khi cả 5 tiêu chí đều ổn. Nếu không chắc, chọn SỬA và nói rõ
cần kiểm lại điều gì. Đừng đoán; nếu không nhớ chắc một đoạn kinh, hãy nói
vậy. Cột "ghi_chu_soan_thao" là ghi chú của người soạn, hãy xem xét nó.
```

## Thành viên hội đồng là agent Arena (song song, từ 2026-12-09)

Để đi nhanh, mỗi phiên agent Arena mới làm **một cột** cho **hai nhóm**. Bốn phiên chạy
song song là đủ 2 kết luận độc lập cho cả 154 sự thật:

| Lane | Cột | Nhóm | Số dòng |
|---|---|---|---|
| `CONTENT-001-HOIDONG-AD1` | `ai_1` | A + D | 79 |
| `CONTENT-002-HOIDONG-BC1` | `ai_1` | B + C | 75 |
| `CONTENT-003-HOIDONG-AD2` | `ai_2` | A + D | 79 |
| `CONTENT-004-HOIDONG-BC2` | `ai_2` | B + C | 75 |

**Agent làm gì:**

1. Đọc các cột `bit_id` … `ghi_chu_soan_thao` của `docs/review/review_nhom_<X>.csv`.
   **Không đọc** cột `ai_*`, `po_xac_nhan`, và **không mở** file của thành viên khác trong
   `docs/review/hoi_dong/`. Hai cột phải là hai kết luận độc lập.
2. Chấm từng dòng theo **5 tiêu chí** của lời nhắc ở trên.
3. Đối chiếu bản Pali khi có thể: repo công khai
   `https://github.com/VipassanaTech/tipitaka-xml` (thư mục `romn/`, bản CST/VRI; file
   UTF-16, nếu lỗi thì đọc UTF-8). Đoạn nào không đối chiếu được thì **không đoán**:
   chọn SỬA và ghi "cần kiểm lại …".
4. Nộp **đúng một file** `docs/review/hoi_dong/<MÃ>.md` (đây là ngoại lệ duy nhất của
   luật `docs/review/**` chỉ HUB sửa). Mẫu:

```
# Kết luận Hội đồng AI — <MÃ>

Cột: ai_1
Nhóm: A, D
Mô hình: <tên mô hình nếu Arena hiển thị; nếu không: không hiển thị>
Nguồn đối chiếu Pali: <file romn đã mở, hoặc "không mở được">

snp2.4#1: ĐẠT
snp2.4#2: SỬA: <đề xuất cụ thể, câu thay thế nếu có>
dc6#3: SAI: <lỗi và dẫn chứng>
```

Mỗi sự thật đúng **một dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`. Ngoài các dòng
đó có thể thêm phần "Ghi chú chung" ở cuối, ví dụ dị bản cần PO chọn.

**HUB làm gì:** `python3 tool/hoi_dong.py gop docs/review/hoi_dong/<MÃ>.md` điền cột,
rồi `python3 tool/content_sheet.py import docs/review/review_nhom_<X>.csv` để tính trạng
thái. `python3 tool/hoi_dong.py tinh-trang` cho số đếm. Dòng SỬA thì HUB sửa câu (nội
dung Pháp vẫn chỉ HUB sửa), rồi mời chấm lại. Dòng có 2 ĐẠT thành `peer_reviewed`.

**PO xác nhận:** Thầy đọc các dòng `peer_reviewed` (trên Google Sheet, hoặc trên
"Bảng duyệt" trong app bản xem trước khi `APP-001-REVIEW-PANEL` xong), rồi gửi HUB danh
sách `<bit_id>#<level>`. HUB chạy `python3 tool/hoi_dong.py po <danh-sách>`, và chỉ dòng
có ≥ 2 ĐẠT sạch mới được đánh `x` → `approved`.

**Rủi ro đã biết:** sandbox Agent Mode có thể không cho biết tên mô hình. Nếu Thầy thấy
tên mô hình trên Arena thì nên chọn **hai mô hình khác nhau** cho hai cột của cùng một
nhóm, và mô hình của phiên HUB (người soạn) không làm thành viên. Vì AI có thể cùng sai,
tiêu chí launch #5 (sign-off người) vẫn giữ nguyên (D32).

## Nguyên tắc

- Mô hình đã soạn bản nháp (tác tử phát triển) **không** được điền cột `ai_*`.
- Mỗi cột `ai_*` phải là một mô hình **khác nhau**; nên ghi tên mô hình vào `reviewer_comment` nếu Arena hiển thị.
- **Chuẩn là Pali gốc CST/VRI** (D40, thay phần ưu tiên của D39). Chữ Pali nhiều nghĩa thì xem chú giải CST. Bản dịch Myanmar / Thái / Sri Lanka / HT. Thích Minh Châu (`suttacentral/sc-data`, `html_text/<my|th|si|vi>/pli/sutta/…`) chỉ để tham khảo nghĩa: chọn cách hiểu sát Pali nhất. Lệch **nghĩa Pali** thì chấm SỬA, kèm câu thay thế và nguồn. Khác chữ Minh Châu mà vẫn sát Pali thì không chấm SỬA. Vẫn diễn ý và trích ngắn (D29).
- Khi phát hiện dị bản (ví dụ AN 10.60: *anicchāsaññā* / *aniccasaññā*), ghi vào `reviewer_comment` để PO chọn.

## Tình trạng các bảng

| Bảng | Số sự thật | Đã có kết luận hội đồng | approved |
|---|---|---|---|
| Nhóm A — Kinh nền tảng (`review_nhom_A.csv`) | 37 | 2 cột (28 ĐẠT kép · 9 SỬA) | 0 (28 `peer_reviewed`) |
| Nhóm D — Khái niệm Pháp học (`review_nhom_D.csv`) | 42 | 2 cột (23 ĐẠT kép · 19 SỬA) | 0 (23 `peer_reviewed`) |
| Nhóm C — Trung Bộ (`review_nhom_C.csv`) | 45 | 2 cột (21 ĐẠT kép · 24 SỬA) | 0 (21 `peer_reviewed`) |
| Nhóm B — Trường Bộ (`review_nhom_B.csv`) | 30 | 2 cột (13 ĐẠT kép · 17 SỬA) | 0 (13 `peer_reviewed`) |
| **Tổng** | **154** | 308/308 kết luận · 0 SAI (2026-12-10) | 0 (85 `peer_reviewed`, chờ PO) |

Nhóm D có những dòng **cần hội đồng chú ý** (xem `ghi_chu_soan_thao`): số kinh AN 3.89 (gợi ý cũ AN 3.88) và AN 11.15/11.16; số kệ Bv 2 theo CST; các câu diễn giải theo Chú giải (dc6 L3, dc13 L2).

Nhóm C cần chú ý: thuật ngữ khó (*ekāyano maggo* — mn10 L1; *papañcasaññāsaṅkhā* — mn18 L2; *pamuñcantu saddhaṃ* — mn26 L3); câu “ai thấy duyên khởi là thấy Pháp” (mn28 L3) không rõ nguồn gốc trong kinh hiện còn; mn118 và mn135 trùng kinh với dc13/dc9 nhưng khác đoạn.

Nhóm B cần chú ý: kệ *viññāṇaṃ anidassanaṃ* (dn11 L3) có nhiều cách hiểu; thuật ngữ *adhivacanapatha / niruttipatha / paññattipatha* (dn15 L3); dn22 chọn các đoạn không trùng với mn10; một số chi tiết ngữ cảnh trong diễn ý không nằm trong câu Pali trích (dn2 L3, dn13 L1, dn26 L1 — có ghi chú).
