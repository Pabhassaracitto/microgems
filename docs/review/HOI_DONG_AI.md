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

## Nguyên tắc

- Mô hình đã soạn bản nháp (tác tử phát triển) **không** được điền cột `ai_*`.
- Mỗi cột `ai_*` phải là một mô hình **khác nhau**; nên ghi tên mô hình vào `reviewer_comment` nếu Arena hiển thị.
- Bản Pali gốc để đối chiếu: tipitaka.org (VRI) hoặc opentipitaka.org. Bản dịch HT. Thích Minh Châu dùng để tham khảo khi diễn ý (D29), không sao chép.
- Khi phát hiện dị bản (ví dụ AN 10.60: *anicchāsaññā* / *aniccasaññā*), ghi vào `reviewer_comment` để PO chọn.

## Tình trạng các bảng

| Bảng | Số sự thật | Đã có kết luận hội đồng | approved |
|---|---|---|---|
| Nhóm A — Kinh nền tảng (`review_nhom_A.csv`) | 37 | 0 | 0 |
| Nhóm D — Khái niệm Pháp học (`review_nhom_D.csv`) | 42 | 0 | 0 |
| Nhóm C — Trung Bộ (`review_nhom_C.csv`) | 45 | 0 | 0 |
| Nhóm B — Trường Bộ (`review_nhom_B.csv`) | 30 | 0 | 0 |
| **Tổng** | **154** | 0 | 0 |

Nhóm D có những dòng **cần hội đồng chú ý** (xem `ghi_chu_soan_thao`): số kinh AN 3.89 (gợi ý cũ AN 3.88) và AN 11.15/11.16; số kệ Bv 2 theo CST; các câu diễn giải theo Chú giải (dc6 L3, dc13 L2).

Nhóm C cần chú ý: thuật ngữ khó (*ekāyano maggo* — mn10 L1; *papañcasaññāsaṅkhā* — mn18 L2; *pamuñcantu saddhaṃ* — mn26 L3); câu “ai thấy duyên khởi là thấy Pháp” (mn28 L3) không rõ nguồn gốc trong kinh hiện còn; mn118 và mn135 trùng kinh với dc13/dc9 nhưng khác đoạn.

Nhóm B cần chú ý: kệ *viññāṇaṃ anidassanaṃ* (dn11 L3) có nhiều cách hiểu; thuật ngữ *adhivacanapatha / niruttipatha / paññattipatha* (dn15 L3); dn22 chọn các đoạn không trùng với mn10; một số chi tiết ngữ cảnh trong diễn ý không nằm trong câu Pali trích (dn2 L3, dn13 L1, dn26 L1 — có ghi chú).
