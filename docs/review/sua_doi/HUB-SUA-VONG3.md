# HUB sửa sau Hội đồng vòng 3 (2026-12-11, index v15)

Vòng 3: #35 (THƯ-14, cột `ai_1`) 21 ĐẠT · 1 SỬA; #36 (THƯ-15, cột `ai_2`) 20 ĐẠT · 2 SỬA. Sau khi gộp:
**151/154 dòng ĐẠT kép** (`peer_reviewed`). Ba dòng còn một SỬA được HUB sửa đúng theo đề xuất của
thành viên, đưa về `self_checked`, xoá trắng `ai_*` (D32) và chuyển sang vòng 4
(`docs/review/vong4_danh_sach.txt`). Một dòng sửa cơ học theo D38 (giữ trạng thái).

| Dòng | Đã sửa (cũ → mới) | Theo | Trạng thái |
|---|---|---|---|
| `mn21#3` | `fact_vi` mở đầu: "Trong mọi trường hợp, hãy tập như sau:" → "Ngay trong trường hợp ấy, này các tỳ-khưu, hãy học tập như sau:" (`tatrāpi vo, bhikkhave` nối với ví dụ cái cưa ngay trước; thêm hô ngữ `bhikkhave`). Phần còn lại giữ nguyên. | ai_1 (#35) | `self_checked`, vòng 4 |
| `dc2#3` | `fact_vi`: "thuộc dòng truyền thống xưa" → "đã thành truyền thống từ xưa" (`vaṃsaññāni porāṇāni`). Thêm `chu_giai_vi` "Năm đại thí ấy là năm giới của người đệ tử: từ bỏ sát sinh, … rượu và các chất say." + `chu_giai_nguon` AN 8.39 (CST s0404m1), phần `katamāni pañca` ngay sau đoạn trích. Pali không đổi. | ai_2 (#36) | `self_checked`, vòng 4 |
| `dc11#3` | `fact_vi`: bỏ "Hai điều được trích:" (lời biên tập); gọi đúng "Điều thứ nhất … Điều thứ hai …" theo `paṭhamo assāso` / `dutiyo assāso` (AN 3.65, CST s0402m2). Pali không đổi. Ghi chú PO của #36 (thẻ L3 nói "bốn điều an ủi", không phải tứ vô lượng tâm) **chưa** áp dụng: đổi phạm vi đoạn Pali là quyết định của Thầy. | ai_2 (#36) | `self_checked`, vòng 4 |
| `snp2.4#10` | `citation_full`: "Sutta Nipāta 2.4 · Khuddakapāṭha 5" → "Sutta Nipāta 2.4, kệ 270–272 (CST) · Khuddakapāṭha 5". HUB đếm `paranum` trong CST `s0505m`: Tapo ca… = 270, Phuṭṭhassa… = 271, Etādisāni… = 272 (khớp #35; đề xuất "270–271, 273" trong PR #37 là nhầm). | D38 (cơ học) | giữ `peer_reviewed` |

Máy kiểm sau khi sửa: `kiem_trich_dan.py` 154/154 KHỚP. `hoi_dong.py tinh-trang`: 151 ĐẠT kép, 3 dòng `ai_*` trống.
Audio: clip `fact_vi` của 3 dòng trên đã cũ — đọc lại bằng `voice-01` sau vòng 4.
