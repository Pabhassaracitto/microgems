# HUB — áp D40 A1–A6 (vết sửa để truy cứu / hoàn lại) · 2026-12-12

> **Lệnh PO (Thầy), 2026-12-12:** *“Hãy chỉnh lại theo khuyến nghị. nhưng nhớ có lưu vết để khi cần truy cứu hay thay đổi lại.”*
> Khuyến nghị = bảng §2a của [`../thuat_ngu/HUB-TONG-HOP-THUAT-NGU.md`](../thuat_ngu/HUB-TONG-HOP-THUAT-NGU.md) (commit `087a859`):
> **đổi A1–A6, giữ mọi dòng ở §2b/§2c.** Nguyên tắc: **D40** (Pali CST là chuẩn → Chú giải CST → bản dịch my/th/si/vi chỉ để tham khảo nghĩa).

## Tóm tắt

| Mã | Khoá | File · đường dẫn JSON | Trạng thái trước → sau |
|---|---|---|---|
| A1 | `dn16#3` | `assets/data/dn16.json` · `intelligence_programs[2].fact_vi` | `peer_reviewed` (Hội đồng AI Arena, 2 mô hình) → `self_checked` |
| A2 | `dn31#1` | `assets/data/dn31.json` · `intelligence_programs[0].fact_vi` | `peer_reviewed` (Hội đồng AI Arena, 2 mô hình) → `self_checked` |
| A4 | `mn2#2` | `assets/data/mn2.json` · `intelligence_programs[1].fact_vi` | `peer_reviewed` (Hội đồng AI Arena, 2 mô hình) → `self_checked` |
| A3 | `mn7#1` | `assets/data/mn7.json` · `intelligence_programs[0].fact_vi` | `peer_reviewed` (Hội đồng AI Arena, 2 mô hình) → `self_checked` |
| A5 | `dc9#1` | `assets/data/dc9.json` · `intelligence_programs[0].fact_vi` | `peer_reviewed` (Hội đồng AI Arena, 2 mô hình) → `self_checked` |
| A6 | `dc11#3` | `assets/data/dc11.json` · `intelligence_programs[2].fact_vi` | `approved` → `self_checked` |

- **Pali (`fact_pali`) không đổi một chữ.** Máy kiểm trích dẫn sau khi sửa: 154/154 KHỚP.
- **Trạng thái:** theo **D38** (đổi nghĩa → về `self_checked`), 6 dòng xoá `reviewed_by`, xoá cột `ai_*`/`po_xac_nhan` trong CSV (cột `qa_status` CSV vốn đã ghi `self_checked`; trạng thái thật do `ai_*` tính); cột
  `reviewer_comment` ghi “D40 (Ax) … Vết sửa: docs/review/sua_doi/HUB-SUA-D40.md”. Bit dn31, mn7, dc9 (đổi ở Level 1) nên trạng thái cả Bit cũng về `self_checked`.
  Kết quả gói: **147 `peer_reviewed` + 1 `approved` (dc2#3) + 6 `self_checked`**. Hội đồng vòng 6 (THƯ-23/24) chấm lại 6 dòng.
- **Gói nội dung:** `assets/data/index.json` **v19 → v20**.
- **Audio tiếng Việt:** 6 clip `<bit>_l<N>_vi.mp3` thu lại bằng giọng voice-01 (Arena TTS, D34), `docs/audio/audio_manifest.json` cập nhật mã băm. Pali audio không liên quan.
- **Ghi chú soạn thảo:** `docs/review/author_notes.json` (cột `ghi_chu_soan_thao`) thêm dòng “D40 (Ax, 2026-12-12)”.

## Cách truy cứu và hoàn lại

- **Commit trước khi sửa:** `087a859` (gói v19). **Commit áp D40: `f187684`** (tiêu đề `…(HUB-001-ORCHESTRATE): áp D40 A1–A6 …`). Mã trên là mã
  **trên `main`** sau phát hành PR #52 (2026-12-13; mã cũ trên HUB trước phát hành: `cbe1c05`, `aebb7cf`). Nếu mã đổi nữa, tìm lại bằng `git log --oneline -- docs/review/sua_doi/HUB-SUA-D40.md`.
- **Xem toàn bộ thay đổi:** `git show f187684 --stat`, hoặc `git diff 087a859 f187684 -- assets/data/`.
- **Hoàn lại cả 6 dòng:** `git revert f187684` (trả lại chữ, trạng thái, audio, ghi công, v19 — nhớ tăng `index.json` lên số kế tiếp (hiện v21 → v22) thay vì về v19 để app tải lại; vòng 6 đã sửa thêm mn2#2, mn7#1 nên revert sẽ xung đột ở hai dòng đó — xem `HUB-SUA-VONG6.md`).
- **Hoàn lại MỘT dòng:** chép “Cũ” bên dưới vào `fact_vi` của dòng đó trong CSV nhóm tương ứng, chạy
  `python3 tool/content_sheet.py import docs/review/review_nhom_<X>.csv`, tăng `index.json`, rồi `python3 tool/audio_kit.py status` để biết clip nào phải thu lại.
  Trạng thái cũ ghi ở cột “Trạng thái trước” — chỉ được trả về trạng thái đó nếu chữ trả về **đúng y** bản cũ (Hội đồng đã chấm đúng bản ấy).
  Riêng A6: hoàn lại thì phải trả cả ghi công “nguyên văn bản dịch” ở 5 file nói trong mục A6.

---

## A1 — `dn16#3` · DN 16 · Mahāparinibbānasutta (CST s0102m, đoạn [218])

- **Vị trí:** `assets/data/dn16.json` → `intelligence_programs[2]` (level 3); CSV `docs/review/review_nhom_B.csv`.
- **Trạng thái trước:** `peer_reviewed` · reviewed_by “Hội đồng AI Arena (2 mô hình)” · CSV ai_1 ĐẠT · ai_2 ĐẠT. **Sau:** `self_checked`.

**Cũ (nguyên văn, để hoàn lại):**

> Lời cuối cùng của Như Lai: “Này các tỳ-khưu, giờ Ta khuyên các thầy: các pháp hữu vi đều hoại diệt; hãy tinh tấn, chớ buông lung.”

**Mới:**

> Lời cuối cùng của Như Lai: “Này các tỳ-khưu, giờ Ta khuyên các thầy: các pháp hữu vi có tánh hoại diệt; hãy thành tựu bằng sự không phóng dật.”

**Căn cứ:**

- **Pali (CST):** *Handa dāni, bhikkhave, āmantayāmi vo, vayadhammā saṅkhārā appamādena sampādethā* — *vaya-dhammā* = “có tánh (pháp) hoại diệt”; *appamādena sampādetha* = “hãy thành tựu bằng (sự) không phóng dật”. Không có chữ nào tương ứng với “tinh tấn” (*vīriya*), và “chớ buông lung” đổi câu khẳng định (công cụ cách) thành câu cấm.
- **Chú giải Sv (CST s0102a.att):** *Appamādena sampādethāti satiavippavāsena sabbakiccāni sampādeyyātha* — “thành tựu mọi việc bằng chánh niệm không rời”; Sv còn nói 45 năm thuyết pháp gói trong một chữ *appamāda*.
- **Bản dịch tham khảo:** Thái (Siam Rath) “มีความเสื่อมเป็นธรรมดา … จงยังความไม่ประมาทให้ถึงพร้อม” (có sự hoại là thường … hãy làm cho sự không phóng dật được viên mãn); Miến (Pitaka Myanmar Translation, cùng công thức) “ပျက်စီးခြင်း သဘောရှိကုန်၏၊ မမေ့သော သတိတရားဖြင့် ကိစ္စပြီးစီးအောင် အားထုတ်ကြကုန်လော့” (có bản chất hoại diệt; hãy nỗ lực hoàn tất phận sự bằng chánh niệm không quên). Cả hai sát Pali hơn bản cũ.

## A2 — `dn31#1` · DN 31 · Siṅgālasutta (CST s0103m)

- **Vị trí:** `assets/data/dn31.json` → `intelligence_programs[0]` (level 1); CSV `docs/review/review_nhom_B.csv`.
- **Trạng thái trước:** `peer_reviewed` · reviewed_by “Hội đồng AI Arena (2 mô hình)” · CSV ai_1 ĐẠT · ai_2 ĐẠT. **Sau:** `self_checked`.

**Cũ (nguyên văn, để hoàn lại):**

> Bốn điều ô uế trong hành động mà người đệ tử bậc Thánh đã từ bỏ: sát sinh, lấy của không cho, tà dâm và nói dối.

**Mới:**

> Bốn nghiệp phiền não mà người đệ tử bậc Thánh đã từ bỏ: sát sinh, lấy của không cho, tà dâm và nói dối.

**Căn cứ:**

- **Pali (CST):** *cattāro kammakilesā* — *kamma* (nghiệp) + *kilesa* (phiền não, ô nhiễm).
- **Bản dịch tham khảo:** Thái “กรรมกิเลส” (giữ nguyên thuật ngữ); Việt (HT. Thích Minh Châu) “bốn nghiệp phiền não”. Bản cũ “điều ô uế trong hành động” là diễn ý, không sai hẳn nhưng không giữ thuật ngữ.

## A4 — `mn2#2` · MN 2 · Sabbāsavasutta (CST s0201m)

- **Vị trí:** `assets/data/mn2.json` → `intelligence_programs[1]` (level 2); CSV `docs/review/review_nhom_C.csv`.
- **Trạng thái trước:** `peer_reviewed` · reviewed_by “Hội đồng AI Arena (2 mô hình)” · CSV ai_1 ĐẠT · ai_2 ĐẠT. **Sau:** `self_checked`.

**Cũ (nguyên văn, để hoàn lại):**

> Có bảy cách đoạn trừ lậu hoặc: có lậu hoặc đoạn trừ nhờ thấy (chánh kiến), nhờ phòng hộ (các căn), nhờ thọ dụng (đúng mức), nhờ kham nhẫn, nhờ tránh xa, nhờ trừ diệt và nhờ tu tập.

**Mới:**

> Có bảy cách đoạn trừ lậu hoặc: có lậu hoặc đoạn trừ nhờ thấy, nhờ phòng hộ (các căn), nhờ thọ dụng (đúng mức), nhờ kham nhẫn, nhờ tránh xa, nhờ trừ diệt và nhờ tu tập.

**Căn cứ:**

- **Pali (CST):** *Atthi, bhikkhave, āsavā dassanā pahātabbā* — chỉ có *dassanā* (nhờ thấy).
- **Chú giải Ps (CST s0201a.att):** *dassanā pahātabbāti dassanena pahātabbā* — giải “thấy” bằng “thấy”, không nêu *sammādiṭṭhi*.
- Chữ “(chánh kiến)” là phần chú thêm của người soạn (xem `author_notes.json` cũ), không có trong câu Pali; D36 không cho thêm diễn giải. Hai chú thích ngoặc còn lại “(các căn)”, “(đúng mức)” giữ — nằm ngoài A4, Thầy chưa duyệt bỏ.

## A3 — `mn7#1` · MN 7 · Vatthasutta (CST s0201m)

- **Vị trí:** `assets/data/mn7.json` → `intelligence_programs[0]` (level 1); CSV `docs/review/review_nhom_C.csv`.
- **Trạng thái trước:** `peer_reviewed` · reviewed_by “Hội đồng AI Arena (2 mô hình)” · CSV ai_1 ĐẠT · ai_2 ĐẠT. **Sau:** `self_checked`.

**Cũ (nguyên văn, để hoàn lại):**

> Tấm vải dơ bẩn, dù thợ nhuộm nhúng vào màu xanh, vàng, đỏ hay hồng, màu vẫn xấu, không trong — vì vải không sạch. Cũng vậy, khi tâm bị ô nhiễm, cõi khổ có thể chờ đợi. Tấm vải sạch thì nhuộm màu nào cũng đẹp, trong; khi tâm không ô nhiễm, cõi lành có thể chờ đợi.

**Mới:**

> Tấm vải dơ bẩn, dù thợ nhuộm nhúng vào màu xanh, vàng, đỏ hay hồng, màu vẫn xấu, không trong — vì vải không sạch. Cũng vậy, khi tâm bị ô nhiễm, cõi ác có thể chờ đợi. Tấm vải sạch thì nhuộm màu nào cũng đẹp, trong; khi tâm không ô nhiễm, cõi thiện có thể chờ đợi.

**Căn cứ:**

- **Pali (CST):** *citte saṃkiliṭṭhe, duggati pāṭikaṅkhā … citte asaṃkiliṭṭhe, sugati pāṭikaṅkhā* — *du-gati* (đường xấu) / *su-gati* (đường tốt).
- **Bản dịch tham khảo:** Thái “ทุคติ / สุคติ”; Việt (HT. Thích Minh Châu) “ác thú … thiện thú” / “cõi ác … cõi thiện”. “Cõi khổ / cõi lành” đổi trọng tâm từ thiện–ác sang khổ–vui.

## A5 — `dc9#1` · AN 6.63 · Nibbedhikasutta (CST s0403m2)

- **Vị trí:** `assets/data/dc9.json` → `intelligence_programs[0]` (level 1); CSV `docs/review/review_nhom_D.csv`.
- **Trạng thái trước:** `peer_reviewed` · reviewed_by “Hội đồng AI Arena (2 mô hình)” · CSV ai_1 ĐẠT · ai_2 ĐẠT. **Sau:** `self_checked`.

**Cũ (nguyên văn, để hoàn lại):**

> Đức Phật dạy: “Này các tỳ-khưu, Ta nói tác ý (cetanā) chính là nghiệp. Sau khi tác ý, người ta tạo nghiệp bằng thân, bằng lời và bằng ý.”

**Mới:**

> Đức Phật dạy: “Này các tỳ-khưu, Ta nói tư (cetanā) chính là nghiệp. Có chủ ý rồi, người ta mới tạo nghiệp bằng thân, bằng lời và bằng ý.”

**Căn cứ:**

- **Pali (CST, đúng như `fact_pali` của thẻ):** *Cetanāhaṃ, bhikkhave, kammaṃ vadāmi. Cetayitvā kammaṃ karoti – kāyena vācāya manasā.*
- **Thuật ngữ Việt:** *cetanā* = “tư” (tâm sở tư, chủ ý); “tác ý” là *manasikāra*, một tâm sở khác — dùng “tác ý” cho *cetanā* là lẫn thuật ngữ Abhidhamma. *cetayitvā* (đã chủ ý) → “có chủ ý rồi … mới”.
- **Bản dịch tham khảo:** Thái “เรากล่าวเจตนาว่าเป็นกรรม บุคคลคิดแล้วจึงกระทำกรรม” (Ta nói cetanā là nghiệp; người ta nghĩ rồi mới làm nghiệp); Miến giữ “စေတနာ”.

## A6 — `dc11#3` · AN 3.65 · Kesamuttisutta (CST s0402m2, đoạn [66])

- **Vị trí:** `assets/data/dc11.json` → `intelligence_programs[2]` (level 3); CSV `docs/review/review_nhom_D.csv`.
- **Trạng thái trước:** `approved` · reviewed_by “Thầy (PO) duyệt trực tiếp 2026-12-11 · nguyên văn bản dịch HT. Thích Minh Châu (D39)” · CSV po_xac_nhan x (ai_* trống). **Sau:** `self_checked`.

**Cũ (nguyên văn, để hoàn lại):**

> Thánh đệ tử ấy, này các Kālāma, với tâm không oán như vậy, không sân như vậy, không uế nhiễm như vậy, thanh tịnh như vậy, ngay trong hiện tại, người ấy đạt được bốn sự an ổn: “Nếu có đời sau, nếu có kết quả dị thục các nghiệp thiện ác, sau khi thân hoại mạng chung, ta sẽ sanh lên cõi thiện, cõi trời, cõi đời này”; đây là an ổn thứ nhất vị ấy có được. “Nếu không có đời sau, nếu không có kết quả dị thục các nghiệp thiện ác, thời ở đây, trong hiện tại, ta tự sống với tâm không oán, không sân, không phiền não, được an lạc”; đây là an ổn thứ hai vị ấy có được. “Nếu việc ác có làm, nhưng ta không có tâm ác đối với ai cả, và nếu ta không làm điều ác, sao ta có thể cảm thọ khổ đau được”; đây là an ổn thứ ba vị ấy có được. “Nếu việc ác không có làm, như vậy, cả hai phương diện (do ta làm vô ý hay cố ý), ta quán thấy ta hoàn toàn thanh tịnh”; đây là an ổn thứ tư vị ấy có được.

**Mới:**

> Thánh đệ tử ấy, này các Kālāma, với tâm không oán như vậy, không sân như vậy, không uế nhiễm như vậy, thanh tịnh như vậy, ngay trong hiện tại, người ấy đạt được bốn sự an ổn: “Nếu có đời sau, nếu có kết quả dị thục các nghiệp thiện ác, sau khi thân hoại mạng chung, ta sẽ sanh lên cõi thiện, cõi trời”; đây là an ổn thứ nhất vị ấy có được. “Nếu không có đời sau, nếu không có kết quả dị thục các nghiệp thiện ác, thời ở đây, trong hiện tại, ta tự sống với tâm không oán, không sân, không phiền não, được an lạc”; đây là an ổn thứ hai vị ấy có được. “Nếu người làm ác phải gặp điều ác, mà ta không nghĩ điều ác cho ai cả, thì khổ đau từ đâu chạm đến ta, người không làm ác?”; đây là an ổn thứ ba vị ấy có được. “Nếu người làm ác không phải gặp điều ác, thời ở cả hai phương diện, ta quán thấy ta thanh tịnh”; đây là an ổn thứ tư vị ấy có được.

**Căn cứ:**

- **(a) Pali:** *sugatiṃ saggaṃ lokaṃ upapajjissāmi* — *saggaṃ lokaṃ* = “cõi trời” (một cụm), không có “cõi đời này”. Thái “สุคติโลกสวรรค์”; Miến “ကောင်းသော လားရာဖြစ်သော နတ်ပြည်” (cõi trời là nơi đến tốt đẹp).
- **(b) Pali:** *Sace kho pana karoto karīyati pāpaṃ, na kho panāhaṃ kassaci pāpaṃ cetemi. Akarontaṃ kho pana maṃ pāpakammaṃ kuto dukkhaṃ phusissatī* — “nếu người làm [ác] thì ác đến với họ; mà ta không nghĩ ác cho ai; ta không làm ác, khổ từ đâu chạm đến ta?”. Bản Minh Châu cũ “Nếu việc ác có làm, nhưng ta không có tâm ác…” hiểu *karoto karīyati* thành “việc ác có làm” — lệch cấu trúc (người làm → bị [quả]).
- **(c) Pali:** *Sace kho pana karoto na karīyati pāpaṃ, athāhaṃ ubhayeneva visuddhaṃ attānaṃ samanupassāmī*. Chú giải **Mp (CST s0402a.att):** *yañca pāpaṃ na karomi, yañca karotopi na karīyati, iminā ubhayenāpi visuddhaṃ* — “ác ta không làm, và [nếu] người làm cũng không bị [quả]; vì cả hai lẽ ấy ta thanh tịnh”. Phần ngoặc cũ “(do ta làm vô ý hay cố ý)” không có trong Pali lẫn Mp → bỏ; “hoàn toàn” không có trong Pali → bỏ.
- **Hệ quả bản quyền/ghi công:** dc11#3 không còn là nguyên văn bản dịch HT. Thích Minh Châu. Đã đổi ghi công thành “dựa theo bản dịch HT. Thích Minh Châu, sửa theo Pali (D40)” ở `chu_giai_vi`/`chu_giai_nguon` của thẻ, `NOTICE`, màn hình “Nguồn & giấy phép”, thư xin phép `BAN_DICH_MINH_CHAU_vi.md`, `KIEM_TRA_GIAY_PHEP_v1.md`. dc2#3 (AN 8.39) vẫn nguyên văn, không đổi.
- **`chu_giai_vi` cũ:** “Câu trên trích theo bản dịch của HT. Thích Minh Châu (Tăng Chi Bộ, Chương Ba Pháp, kinh 65 “Các Vị Ở Kesaputta”). Phần trong ngoặc đơn là lời giải thích của dịch giả.”
- **`chu_giai_nguon` cũ:** “Tiếng Việt: bản dịch HT. Thích Minh Châu, Tăng Chi Bộ 3.65 (suttacentral.net/an3.65/vi/minh_chau). Pali: Aṅguttara Nikāya 3.65 · Kesamuttisutta (CST, s0402m2, đoạn [66]).”

---

## Không đổi (đã xét, giữ theo D40)

> **Thầy xác nhận lại (2026-12-12, sau khi áp):** Thầy gửi nhầm danh sách “nên duyệt” của bảng cũ theo D39 (`430fff9`):
> snp2.1#1–3 “được sống chơn hạnh phúc”, dn16#3 “chớ có phóng dật”, mn2#2 “nhờ tri kiến”, mn10#1 “chánh trí”, dc13#3 “minh giải thoát”
> (cùng dn31#1, mn7#1, hai dòng này đã đúng như vậy). HUB hỏi lại. Thầy chọn **“Giữ bản D40 đã áp”** và ghi: *“ưu tiên gốc pali. như đã
> thống nhất cãy tôi nhầm”*. Vì vậy không đổi thêm dòng nào; các dòng dưới đây giữ nguyên.

Các dòng ở §2b/§2c của `HUB-TONG-HOP-THUAT-NGU.md` giữ nguyên chữ: snp2.4#10 (Nhiệt tâm), snp2.1#1–3 (an lành), an3.65 (Kesamutta),
dn16#1 (hòn đảo), dn31#3 (hồi hướng phước), mn10#1 (chánh đạo), dc13#3 (minh và giải thoát), an10.60#2–3, dn13#3, mn7#2, mn26#3, dc2#1.
mn118#3 bỏ khỏi danh sách (cụm từ không có trên thẻ).
