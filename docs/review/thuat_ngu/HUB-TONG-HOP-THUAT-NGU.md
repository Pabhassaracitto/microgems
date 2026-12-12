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

> **Đã áp (2026-12-12):** Thầy duyệt “chỉnh lại theo khuyến nghị” → A1–A6 đã áp, các dòng 2b/2c giữ nguyên. Gói v20.
> Vết sửa (chữ cũ nguyên văn, căn cứ, cách hoàn lại): [`../sua_doi/HUB-SUA-D40.md`](../sua_doi/HUB-SUA-D40.md).

> **Xét lại theo D40 (Thầy, 2026-12-11):** Pali gốc là chuẩn; bản dịch Myanmar, Thái, Sri Lanka, Minh Châu chỉ để
> tham khảo nghĩa, bản nào sát Pali thì lấy. Bảng ở mục 2 đã làm lại theo nguyên tắc này và **thay bảng cũ**
> (bảng cũ theo D39, còn trong lịch sử Git ở commit `d422120`).

## 2. Kết quả xét lại theo D40

**Nguồn đối chiếu:**
- Pali và chú giải: `VipassanaTech/tipitaka-xml` `romn/…` (CST).
- Bản dịch: `suttacentral/sc-data` `html_text/<my|th|si|vi>/pli/sutta/…`:
  - **my**: Pitaka Myanmar Translation;
  - **th**: Siam Rath;
  - **si**: A.P. de Zoysa;
  - **vi**: HT. Thích Minh Châu.
- Bản Thái không có kp6 và snp2.4.

### 2a. Đề xuất ĐỔI theo D40 — Thầy ghi `x` vào cột “Thầy duyệt”

| # | Khoá | Cũ → Mới | Căn cứ (Pali · chú giải · bản dịch) | Thầy duyệt |
|---|---|---|---|---|
| A1 | dn16#3 | “các pháp hữu vi **đều hoại diệt**; **hãy tinh tấn, chớ buông lung**” → “các pháp hữu vi **có tánh hoại diệt**; **hãy thành tựu bằng sự không phóng dật**” | Pali *vayadhammā saṅkhārā, appamādena sampādetha*. Sv: *satiavippavāsena sabbakiccāni sampādeyyātha* (thành tựu mọi việc bằng chánh niệm không rời). th: “มีความเสื่อมเป็นธรรมดา … จงยังความไม่ประมาทให้ถึงพร้อม”. my (cùng công thức, đoạn 185): “ပျက်စီးခြင်း သဘောရှိကုန်၏၊ မမေ့သော သတိတရားဖြင့် ကိစ္စပြီးစီးအောင် အားထုတ်ကြကုန်လော့”. Pali không có chữ “tinh tấn”. | **x** (2026-12-12, đã áp — [`HUB-SUA-D40.md`](../sua_doi/HUB-SUA-D40.md)) |
| A2 | dn31#1 | “Bốn **điều ô uế trong hành động**” → “Bốn **nghiệp phiền não**” | Pali *cattāro kammakilesā*. th: “กรรมกิเลส”. vi: “bốn nghiệp phiền não”. | **x** (2026-12-12, đã áp — [`HUB-SUA-D40.md`](../sua_doi/HUB-SUA-D40.md)) |
| A3 | mn7#1 | “cõi **khổ** … cõi **lành**” → “cõi **ác** … cõi **thiện**” | Pali *duggati / sugati* (*du-* xấu, *su-* tốt). th: “ทุคติ”. vi: “cõi ác … cõi thiện”. | **x** (2026-12-12, đã áp — [`HUB-SUA-D40.md`](../sua_doi/HUB-SUA-D40.md)) |
| A4 | mn2#2 | “nhờ thấy **(chánh kiến)**” → “nhờ thấy” | Pali *dassanā pahātabbā*. Ps: *dassanena pahātabbā*. Chữ “chánh kiến” (*sammādiṭṭhi*) không có trong câu Pali; bỏ phần chú thêm. | **x** (2026-12-12, đã áp — [`HUB-SUA-D40.md`](../sua_doi/HUB-SUA-D40.md)) |
| A5 | dc9#1 | “Ta nói **tác ý** (cetanā) chính là nghiệp. **Sau khi tác ý**, người ta tạo nghiệp…” → “Ta nói **tư** (cetanā) chính là nghiệp. **Có chủ ý rồi**, người ta mới tạo nghiệp…” | Pali *cetanāhaṃ … kammaṃ vadāmi. cetayitvā kammaṃ karoti*. th: “เรากล่าวเจตนาว่าเป็นกรรม บุคคลคิดแล้วจึงกระทำกรรม”; my giữ “စေတနာ”. Trong thuật ngữ Việt, *cetanā* là “tư”, còn “tác ý” là *manasikāra*, một tâm sở khác. | **x** (2026-12-12, đã áp — [`HUB-SUA-D40.md`](../sua_doi/HUB-SUA-D40.md)) |
| A6 | dc11#3 | (a) “cõi thiện, cõi trời**, cõi đời này**” → “cõi thiện, cõi trời”. (b) An ổn 3 → “Nếu người làm ác phải gặp điều ác, mà ta không nghĩ điều ác cho ai cả, thì khổ đau từ đâu chạm đến ta, người không làm ác?”. (c) An ổn 4 → “Nếu người làm ác không phải gặp điều ác, thời ở cả hai phương diện, ta quán thấy ta thanh tịnh.” | (a) Pali *sugatiṃ saggaṃ lokaṃ*: *saggaṃ lokaṃ* là “cõi trời”. th: “สุคติโลกสวรรค์”; my: “ကောင်းသော လားရာဖြစ်သော နတ်ပြည်”. (b) Pali *sace kho pana karoto karīyati pāpaṃ, na kho panāhaṃ kassaci pāpaṃ cetemi; akarontaṃ … kuto dukkhaṃ phusissati*. (c) Pali *karoto na karīyati pāpaṃ … ubhayeneva visuddhaṃ*. Mp: *yañca pāpaṃ na karomi, yañca karotopi na karīyati* (ta không làm ác, và dù có làm ác cũng không đến). my cũng hiểu như vậy. Chú thêm “(do ta làm vô ý hay cố ý)” của bản vi không có trong Pali lẫn chú giải. | **x** (2026-12-12, đã áp — [`HUB-SUA-D40.md`](../sua_doi/HUB-SUA-D40.md)) |

Nếu A6 được duyệt, dc11#3 không còn là nguyên văn Minh Châu nữa. Khi đó cần sửa 3 chỗ: dòng ghi công trong thẻ, `NOTICE`, và thư xin phép bản dịch (đổi thành “dựa theo bản dịch, sửa theo Pali”). dc2#3 đối chiếu Pali **đủ nghĩa**, nên giữ.

### 2b. Đề xuất của agent (theo Minh Châu) mà HUB đề nghị GIỮ chữ cũ theo D40

| Khoá | Đề xuất bản vi | Vì sao giữ (sát Pali hơn) |
|---|---|---|
| snp2.4#10 | “Nhiệt tâm” → “Khắc khổ” | Khp-a: *tapo* là phòng hộ các căn hoặc tinh tấn; người có nó gọi là *ātāpī* (nhiệt tâm). si: “ඉන්ද්‍රිය සංවරය හා වීර්යය” (phòng hộ căn và tinh tấn); my: “pháp hành thiêu đốt bất thiện”. Không bản nào hiểu là khổ hạnh. |
| snp2.1#1–3 | “mong được an lành” → “được sống chơn hạnh phúc” | Pali *suvatthi hotu*. Khp-a: *sobhanānaṃ atthitā hotu, arogatā, nirupaddavatā* (mong được tốt lành, không bệnh, không tai nạn). si: “සෙත් වේවා”; my: “ချမ်းသာကြပါစေ”. Chữ “sống” và “chơn” không có trong Pali. |
| an3.65#1 | “Kesamutta” → “Kesaputta” | CST ghi *kesamuttaṃ*, tên kinh *Kesamuttisuttaṃ*; my cũng ghi “ကေသမုတ္တိ”. th và si theo dị bản “Kesaputta”. Giữ theo CST (D36, D40). |
| dn16#1 | “hòn đảo” → “ngọn đèn” | Sv: *mahāsamuddagatadīpaṃ viya* (như hòn đảo giữa biển). th: “จงมีตนเป็นเกาะ” (tự mình là hòn đảo); my: “မှီခိုရာ” (chỗ nương). |
| dn31#3 | “hồi hướng phước” → “làm tang lễ” | Sv: *pattidānaṃ katvā … dānaṃ anuppadassāmi* (hồi hướng phước, bố thí). th: “ทักษิณา”; si: “දක්ෂිණාව දෙන්නෙමි (පින් අනුමෝදන්)”; my: “အလှူပေးအံ့” (sẽ bố thí). |
| mn10#1 | “chánh đạo” → “chánh trí” | Ps: *ñāyo vuccati ariyo aṭṭhaṅgiko maggo* (*ñāya* là Thánh đạo tám ngành). my: “အရိယမဂ်”; si: “ඤාය නම් ලද ආර්ය මාර්ගය”. |
| dc13#3 | “minh và giải thoát” → “minh giải thoát” | th: “วิชชาและวิมุตติ” (minh **và** giải thoát). my: *vijjāvimutti* là A-la-hán đạo và quả, tức hai pháp. Giữ “minh và giải thoát”. |
| mn118#3 | “minh và giải thoát” → “minh giải thoát” | Loại: thẻ mn118#3 không có cụm này (agent nhầm dòng). |

### 2c. Dòng agent ghi “cần Thầy xem” — HUB đề nghị GIỮ

| Khoá | Ý HUB theo D40 |
|---|---|
| an10.60#2 | CST ghi *anicchāsaññā* (tưởng không mong cầu). si theo dị bản *aniccasaññā*. Giữ theo CST. |
| an10.60#3 | “năm thủ uẩn” đúng *upādānakkhandha*. Chữ “thú uẩn” trong bản sc-data là lỗi gõ. |
| dn13#3 | Câu “nghiệp hữu hạn đã làm không còn đứng lại” có trong Pali (*yaṃ pamāṇakataṃ kammaṃ na taṃ tatrāvasissati*). Giữ. |
| mn7#2 | Ba từ của thẻ sát các bản th, si, my hơn bản vi: *paḷāsa* (th “ยกตนเทียบเท่า”, my “ဂုဏ်ပြိုင်ခြင်း”) là “ganh đua”; *sāṭheyya* (si “කෛරාටිකකම”, my “စဉ်းလဲခြင်း”) là “lừa gạt”; *sārambha* (th “แข่งดี”) là “cạnh tranh”. Giữ. |
| mn26#3 | Ps: *pamuñcantu saddhaṃ = saddhaṃ vissajjentu* (hãy bày tỏ niềm tin); my: “သဒ္ဓါတရားကို စေလွှတ်ကြ”. “Hãy khởi lòng tin” đúng hướng. Bản vi “từ bỏ tín tâm” ngược chú giải. Giữ. |
| dc2#1 | Câu Pali L1 chỉ liệt kê năm điều kiêng giữ. “Năm giới” là tên chuẩn. Giữ. |

## 3. Bước sau khi Thầy duyệt

1. ✅ HUB áp các dòng A1–A6 được ghi `x`: chỉ thay đúng cụm, không đụng Pali. Nâng gói nội dung lên v20.
2. ✅ Dòng đổi nghĩa chuyển về `self_checked` (D38); ✅ mở **vòng 6 Hội đồng** (THƯ-23/24, `docs/review/vong6_danh_sach.txt`) chấm theo D40 (D32).
3. ✅ Thu lại audio tiếng Việt cho 6 câu đổi (giọng `voice-01`).
4. ⬜ Phát hành khi Thầy ra lệnh.
