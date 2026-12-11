# HUB — Tổng hợp rà thuật ngữ theo HT. Thích Minh Châu (THƯ-21 + THƯ-22, D39)

Mã: HUB-001-ORCHESTRATE · Ngày: 2026-12-11
Nguồn báo cáo: [`CONTENT-021-THUAT-NGU-AB.md`](CONTENT-021-THUAT-NGU-AB.md) (PR #48, THƯ-21) và
[`CONTENT-022-THUAT-NGU-CD.md`](CONTENT-022-THUAT-NGU-CD.md) (PR #49, THƯ-22).

## 1. Nghiệm thu

| Thư | PR | Máy kiểm `tool/kiem_thuat_ngu.py` | GIỮ | ĐỔI | KHÔNG CÓ BẢN MC |
|---|---|---|---|---|---|
| THƯ-21 (`CONTENT-021-THUAT-NGU-AB`) | #48 | 67/67 dòng · 0 lỗi | 52 | 9 | 6 (Sn 1.1, Sn 1.6) |
| THƯ-22 (`CONTENT-022-THUAT-NGU-CD`) | #49 | 85/85 dòng · 0 lỗi | 77 | 5 | 3 (Bv 2, bản sc-data không phải MC) |
| **Cộng** | | **152/152** | **129** | **14** | **9** |

HUB kiểm lại cả 14 đề xuất ĐỔI theo 3 cách:
1. **Bản Minh Châu:** mở lại file sc-data, tìm đúng câu được dẫn. Cả 13 câu dẫn đều có thật.
2. **Câu cũ có trong thẻ không:** đối chiếu với `fact_vi` trong `assets/data/*.json` v19. 13/14 có. Riêng **mn118#3 không có** cụm “minh và giải thoát”: agent nhầm sang dc13#3.
3. **Pali và chú giải theo CST** (`VipassanaTech/tipitaka-xml`, D36), để xét đúng nghĩa.

Chưa sửa dữ liệu. Thầy duyệt từng dòng; dòng nào đổi sẽ đi lại hội đồng (D32/D38).

## 2. Bảng đề xuất ĐỔI — Thầy ghi `x` vào cột “Thầy duyệt”

Khuyến nghị: ✅ nên duyệt · ⚖️ Thầy chọn (bản Minh Châu khác chú giải) · ❌ không nên duyệt · 🚫 loại (đề xuất sai chỗ).

| # | Khoá | Cũ → Mới | Nguồn Minh Châu | HUB | Thầy duyệt |
|---|---|---|---|---|---|
| 1 | snp2.4#10 | “Nhiệt tâm” → “Khắc khổ” (*tapo*) | `kn/snp/chau/snp2.4.html`: “Khắc khổ và Phạm hạnh” | ⚖️ nghiêng GIỮ | |
| 2 | snp2.1#1 | “mong được an lành” → “được sống chơn hạnh phúc” (*suvatthi hotu*) | `kn/kp/kp6.html`: “Mong với sự thật này, Được sống chơn hạnh phúc” | ✅ | |
| 3 | snp2.1#2 | như #2 | như #2 | ✅ | |
| 4 | snp2.1#3 | như #2 | như #2 | ✅ | |
| 5 | an3.65#1 | “Kesamutta” → “Kesaputta” | `an/an3/an3.65.html` TTC 1: “Kesaputta” | ❌ GIỮ | |
| 6 | dn16#1 | “hòn đảo” → “ngọn đèn” (2 chỗ; *attadīpa, dhammadīpa*) | `dn/dn16.html`: “tự mình là ngọn đèn … Dùng Chánh pháp làm ngọn đèn” | ⚖️ nghiêng GIỮ | |
| 7 | dn16#3 | “chớ buông lung” → “chớ có phóng dật” | `dn/dn16.html`: “Các pháp hữu vi là vô thường, hãy tinh tấn, chớ có phóng dật” | ✅ | |
| 8 | dn31#1 | “Bốn điều ô uế trong hành động” → “Bốn nghiệp phiền não” (*kammakilesā*) | `dn/dn31.html`: “bốn nghiệp phiền não được diệt trừ” | ✅ | |
| 9 | dn31#3 | “hồi hướng phước khi cha mẹ qua đời” → “làm tang lễ khi cha mẹ qua đời” (*dakkhiṇaṃ anuppadassāmi*) | `dn/dn31.html`: “tôi sẽ làm tang lễ khi cha mẹ qua đời” | ⚖️ nghiêng GIỮ | |
| 10 | mn2#2 | “nhờ thấy (chánh kiến)” → “nhờ tri kiến” (*dassanā*) | `mn/mn2.html`: “lậu hoặc phải do tri kiến được đoạn trừ” | ✅ | |
| 11 | mn7#1 | “cõi khổ … cõi lành” → “cõi ác … cõi thiện” | `mn/mn7.html`: “cõi ác chờ đợi một tâm cấu uế” | ✅ | |
| 12 | mn10#1 | “thành tựu chánh đạo” → “thành tựu chánh trí” (*ñāyassa adhigamāya*) | `mn/mn10.html`: “thành tựu chánh trí, chứng ngộ Niết-bàn” | ✅ | |
| 13 | mn118#3 | “minh và giải thoát” → “minh giải thoát” | — | 🚫 loại: thẻ mn118#3 không có cụm này | — |
| 14 | dc13#3 | “minh và giải thoát” → “minh giải thoát” (*vijjāvimutti*) | `mn/mn118.html`: “minh giải thoát (vijjavimutti)” | ✅ | |

### Lý do các dòng ❌ và ⚖️ (trích CST)

- **#5 an3.65#1 — Kesamutta (❌):** CST (`romn/s0402m2.mul.xml`) ghi tên kinh **“Kesamuttisuttaṃ”** và tên làng **“kesamuttaṃ”** (4 lần). “kesaputtaṃ” chỉ là dị bản ghi trong chú thích. `citation_full` của thẻ cũng ghi “Kesamuttisutta”. Theo D36 (chính tả CST) và lệnh của Thầy (Pali khớp CST/VRI), “Kesamutta” **không sai**. Bản Minh Châu theo dị bản PTS “Kesaputta”. Nếu muốn ghi công Ngài, có thể thêm chú thích “(bản HT. Minh Châu: Kesaputta)”, nhưng HUB không khuyến nghị đổi chữ trong thẻ.
- **#6 dn16#1 — hòn đảo / ngọn đèn (⚖️):** chú giải DN (`romn/s0102a.att.xml`) viết: “*Attadīpāti mahāsamuddagatadīpaṃ viya attānaṃ dīpaṃ patiṭṭhaṃ katvā viharatha*”, nghĩa là “như hòn đảo giữa biển lớn, lấy chính mình làm hòn đảo, làm chỗ đứng”. Chú giải hiểu là **hòn đảo**, khớp với thẻ hiện nay. “Ngọn đèn” là cách dịch truyền thống của HT. Minh Châu. Nếu Thầy chọn theo Ngài thì đổi cả hai chỗ (“tự mình là ngọn đèn … lấy Pháp làm ngọn đèn”).
- **#9 dn31#3 — hồi hướng phước / làm tang lễ (⚖️):** chú giải DN (`romn/s0103a.att.xml`) viết: “*Dakkhiṇaṃ anuppadassāmīti tesaṃ pattidānaṃ katvā tatiyadivasato paṭṭhāya dānaṃ anuppadassāmi*”, nghĩa là “hồi hướng phần phước cho các vị, và từ ngày thứ ba trở đi sẽ bố thí”. Thẻ hiện nay (“hồi hướng phước”) sát nghĩa chú giải hơn “làm tang lễ”.
- **#1 snp2.4#10 — Nhiệt tâm / Khắc khổ (⚖️):** chú giải Khp (`romn/s0501a.att.xml`) viết: “*tapo nāma … indriyasaṃvaro, kosajjassa vā tapanato vīriyaṃ, tehi samannāgato puggalo ātāpīti vuccati*”. Nghĩa là *tapo* ở đây là phòng hộ các căn hoặc tinh tấn; người có nó gọi là *ātāpī* (nhiệt tâm). “Khắc khổ” dễ bị hiểu thành khổ hạnh, nên HUB nghiêng giữ “Nhiệt tâm”.

Ghi chú cho dòng ✅ #14 dc13#3: chú giải MN (`romn/s0203a.att.xml`) gọi chung là “*vijjāvimuttiphalanibbānaṃ*”, coi đây là một pháp. Như vậy “minh giải thoát” không mâu thuẫn chú giải.

## 3. Dòng GIỮ mà agent ghi “cần Thầy xem” (không phải đề xuất đổi)

| Khoá | Vấn đề | Ý HUB |
|---|---|---|
| an10.60#2 | Bản Ngài ghi “vô thường trong tất cả hành”; thẻ ghi “không mong cầu mọi hành” cho *sabbasaṅkhāresu anicchāsaññā* | Giữ thẻ: *anicchā* là “không mong cầu”, không phải *anicca* |
| an10.60#3 | Bản Ngài ghi “năm thú uẩn”; thẻ ghi “năm thủ uẩn” (*upādānakkhandha*) | Giữ thẻ (đúng Pali; chữ “thú” trong bản sc-data có lẽ do gõ sai) |
| dn13#3 | Câu “nghiệp hữu hạn đã làm không còn đứng lại” có trong Pali nhưng bản Ngài không có | Giữ theo Pali |
| mn7#2 | 3/16 từ khác bản Ngài: ganh đua↔não hại (*paḷāsa*), lừa gạt↔khi cuống (*sāṭheyya*), cạnh tranh↔cấp tháo (*sārambha*) | Thầy chọn; nếu theo D39 thì dùng 3 từ của Ngài |
| mn26#3 | *pamuñcantu saddhaṃ*: thẻ ghi “hãy khởi lòng tin”; Ngài ghi “hãy từ bỏ tín tâm không chính xác của mình” | Câu này các nhà dịch hiểu khác nhau; Thầy chọn |
| dc2#1 | Kinh gọi năm điều là “năm bố thí” (*dāna*); thẻ gọi “năm giới” | Giữ (thẻ học giới); Thầy xem |
| dc9#1 | *cetanā*: thẻ ghi “tác ý”, Ngài ghi “suy tư” | Thầy xem: trong A-tì-đàm tiếng Việt, *cetanā* thường là “tư”, còn “tác ý” thường dùng cho *manasikāra*. Có thể đổi thành “tư (cetanā)” hoặc “suy tư” theo Ngài |

## 4. Bước sau khi Thầy duyệt

1. HUB áp các dòng Thầy ghi `x` vào `assets/data/*.json`. Thay đúng cụm được duyệt, không đụng Pali. Bump index lên v20.
2. Dòng đổi nghĩa chuyển về `self_checked` (D38), rồi mở **vòng 6 Hội đồng** cho các dòng đó (D32). Cần ≥2 ĐẠT thì về `peer_reviewed`. Thầy `x` thì `approved`.
3. Thu lại audio tiếng Việt cho các câu đổi (giọng `voice-01`).
4. Phát hành khi Thầy ra lệnh.
