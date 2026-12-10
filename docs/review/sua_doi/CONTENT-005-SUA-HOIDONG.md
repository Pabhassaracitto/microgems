# Nhật ký sửa đổi — CONTENT-005-SUA-HOIDONG

- Ngày: 2026-12-10
- Nhánh: `arena/528e1d8c-microgems`
- Nguồn: 69 dòng có ít nhất một cờ SỬA trong `docs/review/review_nhom_{A,B,C,D}.csv` (đối chiếu `docs/review/hoi_dong/CONTENT-00{1,2,3,4}-*.md`, quyết định D36).
- Ghi chú chung: không tách level mới (cấu trúc 3 mức/bit cố định); các đề xuất "tách thẻ" được xử lý bằng cách rút gọn/tái cấu trúc trong chính level đó.

| # | bit#level | Sửa gì (cũ → mới, rút gọn) | Theo đề xuất / lý do |
|---|---|---|---|
| 1 | snp2.4#10 | fact_vi rút gọn 3 kệ 11–13 thành câu ngắn gọn hơn, giữ đủ ý (phạm hạnh/Thánh đế/Niết-bàn; tâm bất động trước pháp thế gian; kết luận điềm lành); không tách level. | ai_1 + ai_2 (đều đề nghị tách); xử lý bằng rút gọn vì không thể thêm level. |
| 2 | sn56.11#3 | fact_vi rút gọn định nghĩa 4 Thánh đế (bỏ lặp, gọn câu) nhưng giữ đủ 4 đế; không tách level. | ai_1 + ai_2 (đều đề nghị tách); xử lý bằng rút gọn. |
| 3 | sn22.59#3 | fact_vi rút gọn (bỏ "bằng chánh trí tuệ" lặp, rút câu kết), giữ cả quán 5 uẩn và kết quả 5 tỳ-khưu giải thoát. | ai_1 + ai_2. |
| 4 | sn35.28#1 | fact_pali bổ sung câu vedanā CST: `Yampidaṃ cakkhusamphassapaccayā uppajjati vedayitaṃ ... tampi ādittaṃ.` để khớp fact_vi. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0304m. |
| 5 | sn35.28#2 | fact_pali bổ sung đuôi `…pe… mano āditto, dhammā ādittā, manoviññāṇaṃ ādittaṃ, manosamphasso āditto …pe…` (CST) để khớp phần VI mở rộng sang 6 căn. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0304m. |
| 6 | snp1.8#1 | fact_pali `suvaco` → `sūvaco` (ū dài) theo CST. | ai_1 (ai_2 ĐẠT). Đối chiếu CST s0505m. |
| 7 | an3.65#2 | fact_vi rút gọn mạnh (470→283 ký tự), giữ đủ 10 điều không nên tin và tiêu chuẩn tự biết bất thiện/ nên từ bỏ; không tách level. | ai_1 + ai_2. |
| 8 | an10.60#2 | Giữ nguyên fact_vi/fact_pali `anicchāsaññā` theo D36 §1. Thêm `chu_giai_vi`/`chu_giai_nguon` ghi dị bản PTS `aniccasaññā`. | ai_1 + ai_2; quyết định đã chốt ở D36 §1. |
| 9 | an10.60#3 | fact_vi rút gọn (bỏ "khu rừng, gốc cây hay nhà trống" → "nơi vắng", gọn câu cuối), giữ cả định nghĩa quán vô thường và kết quả Girimānanda khỏi bệnh. | ai_1 (ai_2 ĐẠT). |
| 10 | dn1#2 | fact_vi bổ sung "vượt ngoài suy luận" (từ `atakkāvacarā` trong Pali trích). fact_pali thêm dấu mở ngoặc `‘` trước `Pāṇātipātaṃ...`. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0101m. |
| 11 | dn2#3 | fact_vi bỏ câu bối cảnh "Vua Ajātasattu sám hối..." (ngoài đoạn trích) → chuyển sang `chu_giai_vi`/`chu_giai_nguon` (trỏ đoạn trước §251, `issariyakāraṇā jīvitā voropesiṃ`). fact_pali sửa ngoặc kép bao trọn lời Phật theo CST (`‘Yato ca kho... āpajjatī’ti`). | ai_2 (ai_1 ĐẠT). D36 §3 (tách chú giải). Đối chiếu CST s0101m. |
| 12 | dn11#2 | fact_vi: "Ta nhàm chán, hổ thẹn, ghê sợ nó" → "Ta kinh sợ, hổ thẹn, ghê tởm nó" (aṭṭīyāmi/harāyāmi/jigucchāmi). "Giáo hóa mới là thần biến chân thật:" → "Thế nào là thần biến giáo hóa? Ở đây, vị tỳ-khưu giáo hóa rằng:" (bỏ nhận định so sánh ngoài Pali trích). | ai_1 + ai_2. |
| 13 | dn11#3 | fact_pali thêm dấu mở `‘` đầu bài kệ để cân với `’ti` cuối (CST §499). | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0101m. |
| 14 | dn13#2 | fact_pali bổ sung câu áp dụng §544 từ CST: `… Evameva kho, vāseṭṭha, tevijjā brāhmaṇā ... ‘indamavhayāma … brahmamavhayāmā’ti … netaṃ ṭhānaṃ vijjati.` để khớp câu kết trong fact_vi. | ai_2 (ai_1 ĐẠT, nhưng ai_1 cũng xác nhận câu áp dụng khớp §544). Đối chiếu CST s0101m. |
| 15 | dn13#3 | fact_vi bổ sung ý "khi tâm từ được tu tập như thế, nghiệp hữu hạn đã làm không còn đứng lại" (khớp evameva bridge). fact_pali bổ sung cầu nối CST: `evameva kho, vāseṭṭha, evaṃ bhāvitāya mettāya cetovimuttiyā yaṃ pamāṇakataṃ kammaṃ na taṃ tatrāvasissati, na taṃ tatrāvatiṭṭhati.` | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0101m. |
| 16 | dn15#1 | fact_vi bỏ câu bối cảnh "Tôn giả Ānanda thưa..." (ngoài đoạn trích) → `chu_giai_vi`/`chu_giai_nguon`; bổ sung đủ 3 hình ảnh ẩn dụ: "rối như cuộn chỉ, vướng như búi chỉ, lẫn như cỏ muñja và lau sậy" (có `kulagaṇṭhikajātā`). | ai_2 (ai_1 ĐẠT). D36 §3. |
| 17 | dn15#2 | fact_vi bổ sung "lời qua tiếng lại" cho `tuvaṃtuvaṃ` (giữa tranh chấp và nói hai lưỡi). | ai_2 (ai_1 ĐẠT). |
| 18 | dn15#3 | fact_vi bổ sung "để chỉ bày trạng thái hiện hữu này" cho `itthattaṃ paññāpanāya`. | ai_2 (ai_1 ĐẠT). |
| 19 | dn16#1 | fact_pali `atāpī` → `ātāpī` (lỗi in CST s0102m §165; DN 22/MN 10 cùng đoạn dùng `ātāpī`). | ai_2 (ai_1 ĐẠT). Ghi chú lỗi in CST trong nhật ký. |
| 20 | dn22#2 | fact_vi bổ sung chỉ dấu các nhóm khả ái, khả lạc tiếp theo (sắc... cho đến tầm và tứ). fact_pali bổ sung đuôi CST: `Rūpā loke …pe… dhammavicāro loke piyarūpaṃ sātarūpaṃ ... nivisati.` | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0102m. |
| 21 | dn22#3 | fact_vi "nếu còn dư y" → "nếu còn dư tác" (upādisese). | ai_1 (ai_2 ĐẠT). |
| 22 | dn26#3 | fact_vi nêu rõ các nhóm `anuyantesu` ("hàng vương tôn chư hầu") và `negamajānapadesu` ("dân thị thành và thôn quê") thay vì gộp "các giai cấp". | ai_2 (ai_1 ĐẠT). |
| 23 | dn27#1 | fact_vi bổ sung 3 phẩm tính A-la-hán còn thiếu: `vusitavā` (phạm hạnh đã thành), `anuppattasadattho` (mục đích đã đạt), `parikkhīṇabhavasaṃyojano` (hữu kiết sử đã đoạn tận). | ai_2 (ai_1 ĐẠT). |
| 24 | dn27#2 | fact_vi sắp lại theo thứ tự Pali (quan sát trước, lời tuyên bố sau) và bổ sung đủ 4 mệnh đề: cao nhất/thấp kém; trắng/đen (`sukko/kaṇhā`); thanh tịnh (`sujjhanti`); con Phạm thiên. | ai_2 (ai_1 ĐẠT). |
| 25 | dn27#3 | fact_pali thêm dấu mở `‘` trước `Khattiyo seṭṭho...` để cân ngoặc. | ai_2 (ai_1 ĐẠT). |
| 26 | dn31#3 | fact_vi rút gọn và sửa `dāyajjaṃ paṭipajjāmi` "xứng đáng thừa tự" → "xứng đáng nhận phần thừa tự" (sát sắc thái tiếp nhận/gánh vác). | ai_2 (ai_1 ĐẠT). Ghi chú dị bản `bhato ne/nesaṃ` (CST §267) giữ nguyên Pali hiện có. |
| 27 | mn2#3 | fact_pali thêm `…’` cuối đoạn đồ ăn để cân dấu nháy đơn và báo hiệu câu còn tiếp (CST). | ai_2 (ai_1 ĐẠT). |
| 28 | mn7#3 | fact_vi bỏ bối cảnh Bāhukā/Sundarikabhāradvāja (ngoài đoạn kệ Pali trích) → `chu_giai_vi`/`chu_giai_nguon`. | ai_2 (ai_1 ĐẠT). D36 §3. |
| 29 | mn9#3 | fact_vi "nuôi dưỡng chúng sinh" → "giúp duy trì các chúng sinh đã sinh và nâng đỡ các chúng sinh đang tìm chỗ sinh" (khớp `bhūtānaṃ… sambhavesīnaṃ`). | ai_2 (ai_1 ĐẠT). |
| 30 | mn18#1 | fact_vi "vị đã lìa dục..." → "vị bà-la-môn đã lìa dục..." (khớp `taṃ brāhmaṇaṃ`). | ai_2 (ai_1 ĐẠT). |
| 31 | mn18#3 | fact_vi bỏ "có trí" gán cho `dabbajātiko` (nghĩa chưa chốt), giữ `paññāya` làm công cụ khảo sát; rút gọn câu. fact_pali bổ sung `Seyyathāpi, bhante, puriso` đầu câu theo CST. | ai_1 + ai_2. Đối chiếu CST s0201m. |
| 32 | mn21#3 | fact_pali bổ sung mở đầu `Tatrāpi vo, bhikkhave, evaṃ sikkhitabbaṃ – ‘` (CST) để khớp "Trong mọi trường hợp, hãy tập như sau" và cân ngoặc. | ai_2 (ai_1 ĐẠT). |
| 33 | mn22#1 | fact_pali rút gọn danh sách 9 thể loại bằng `…` và bổ sung câu kết CST: `Te upārambhānisaṃsā ceva dhammaṃ pariyāpuṇanti itivādappamokkhānisaṃsā ca. … Tesaṃ te dhammā duggahitā dīgharattaṃ ahitāya dukkhāya saṃvattanti.` | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0201m. |
| 34 | mn22#3 | fact_pali bổ sung `Tasmātiha, bhikkhave, yaṃ` theo CST (khớp "Cái gì..." trong fact_vi). | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0201m. |
| 35 | mn26#1 | fact_pali bổ sung vế tiêu biểu `anariyā pariyesanā` (CST §274) và dấu `…` cuối `ariyā pariyesanā` để khớp VI diễn giải cả hai vế. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0201m. |
| 36 | mn26#2 | fact_vi "ưa thích, đắm say chấp thủ" → "ưa thích chỗ bám víu, đắm say chỗ bám víu, hoan hỷ trong chỗ bám víu" (khớp 3 tính từ `ālayarāmā/ālayaratā/ālayasammuditā`; tránh lẫn `ālaya` với `upādāna`). | ai_2 (ai_1 ĐẠT). |
| 37 | mn26#3 | fact_pali thêm dấu mở `‘` trước `Desetu...`; bổ sung trọn 4 câu kệ CST (thêm `Vihiṃsasaññī... brahme’ti`), sửa dấu chấm sau `saddhaṃ` thành `;`. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0201m. |
| 38 | mn28#1 | fact_pali bổ sung `Seyyathāpi, āvuso, yāni kānici` đầu câu theo CST. | ai_2 (ai_1 ĐẠT). |
| 39 | mn28#2 | fact_vi bỏ liệt kê giải phẫu trong ngoặc (ngoài Pali trích) → `chu_giai_vi`/`chu_giai_nguon`; chuẩn hóa công thức vô ngã 3 mệnh đề sát Pali (`netaṃ mama, nesohamasmi, na meso attā`). | ai_2 (ai_1 ĐẠT). D36 §3. |
| 40 | mn28#3 | fact_vi "Thế Tôn đã dạy" → "Tôn giả Sāriputta dẫn lời Thế Tôn" (đúng chủ thể nói trong MN 28). fact_pali đổi ngoặc kép kép thành ngoặc đơn lồng theo CST. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0201m. |
| 41 | mn61#2 | fact_pali bổ sung `Evameva kho, rāhula, yassa kassaci` theo CST. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0202m. |
| 42 | mn61#3 | fact_pali bổ sung mở đầu `“Taṃ kiṃ maññasi, rāhula, kimatthiyo ādāso”ti? ...` và sửa mảnh cuối thành câu hỏi phản tỉnh đầy đủ (`yaṃ nu kho... dukkhavipāka’nti?`) theo CST. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0202m. |
| 43 | mn63#1 | fact_pali bổ sung câu kết ví dụ CST: `… abyākatameva taṃ, mālukyaputta, tathāgatena assa, atha so puggalo kālaṃ kareyya.` | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0202m. |
| 44 | mn63#3 | fact_pali bổ sung `Tasmātiha, mālukyaputta,` đầu câu theo CST (khớp "Vậy..." trong fact_vi). | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0202m. |
| 45 | mn86#2 | fact_vi "Đức Phật dạy Tôn giả Aṅgulimāla nói..." → "Theo lời Đức Phật dạy, Tôn giả Aṅgulimāla nói..." (khớp Pali trích là lần Tôn giả nói trực tiếp). | ai_2 (ai_1 ĐẠT). |
| 46 | mn86#3 | fact_pali đồng bộ ngoặc kép 2 kệ thành một khối `‘...’ti` nhất quán. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0202m; ghi nhận dị bản `pidhīyati/pithīyati`. |
| 47 | mn118#3 | fact_pali thêm dấu mở `‘` trước `Aniccānupassī...`. | ai_2 (ai_1 ĐẠT). |
| 48 | mn131#3 | fact_pali đồng bộ ngoặc kép 2 kệ thành một khối `‘...’ti` nhất quán. | ai_2 (ai_1 ĐẠT). Đối chiếu CST s0203m. |
| 49 | mn135#2 | fact_pali bổ sung `Idha, māṇava,` / `Idha pana, māṇava,` và hoàn chỉnh vế đối xứng (`na kuppati na byāpajjati na patiṭṭhīyati na kopañca dosañca appaccayañca pātukaroti`). fact_vi "đoan chánh" → "đẹp đẽ, dễ nhìn" (đối với `pāsādiko` đối xứng `dubbaṇṇo` xấu xí). | ai_2 (ai_1 ĐẠT về "đoan chánh"; chọn nghĩa ngoại hình theo ngữ cảnh đối xứng dubbaṇṇo/pāsādiko). Đối chiếu CST s0203m. |
| 50 | mn135#3 | fact_vi bổ sung cặp thiếu `kiṃ sāvajjaṃ, kiṃ anavajjaṃ` ("Điều gì có tội, điều gì không có tội?") và nửa đầu cặp 4 `ahitāya dukkhāya` ("bất hạnh, đau khổ lâu dài, hay lợi ích, an lạc lâu dài"). | ai_2 (ai_1 ĐẠT). |
| 51 | dc1#3 | fact_vi bổ sung 4 phẩm chất hành trì Tăng: `ñāyappaṭipanno` (đúng đường), `sāmīcippaṭipanno` (đúng mực); và 4 đức xứng đáng: `āhuneyyo/pāhuneyyo/dakkhiṇeyyo/añjalikaraṇīyo` (đáng được cúng dường/tiếp đón/bố thí/chắp tay). | ai_1 + ai_2. |
| 52 | dc2#3 | fact_vi sửa `asaṃkiṇṇāni/asaṃkiṇṇapubbāni/na saṃkiyanti na saṃkiyissanti` từ "không bị nghi ngờ" (sai) → "vốn không bị pha tạp và sẽ không bị pha tạp"; giữ "không bị các sa-môn, bà-la-môn có trí quở trách" cho `appaṭikuṭṭhāni...`. | ai_2 (ai_1 ĐẠT). |
| 53 | dc3#1 | fact_pali thêm `…` sau câu mở đầu để báo hiệu phần 8 chi tiếp theo trong kinh (Pali trích chỉ là câu quả lớn). fact_vi giữ 8 chi nhưng diễn đạt gọn hơn. | ai_1 (ai_2 ĐẠT). |
| 54 | dc4#3 | fact_vi "rừng sīsapā" → "rừng Sīsapāvana" (theo CST/citation_full). | ai_1 (ai_2 ĐẠT). |
| 55 | dc6#2 | fact_vi bỏ câu giải thích "vì vô thường, không có gì do duyên tạo thành..." (ngoài Pali trích) → `chu_giai_vi`/`chu_giai_nguon`. | ai_1 + ai_2. D36 §3. |
| 56 | dc6#3 | fact_vi giữ câu kinh "tất cả các pháp là vô ngã" và bỏ phần diễn giải Chú giải (ngoài đoạn trích) → `chu_giai_vi`/`chu_giai_nguon`. | ai_1 + ai_2. D36 §3. |
| 57 | dc7#2 | fact_vi bỏ mệnh đề "chính năm thủ uẩn là khổ, như Kinh Chuyển Pháp Luân đã nói" (ngoài Pali trích SN 22.48) → `chu_giai_vi`/`chu_giai_nguon` trỏ rõ SN 56.11. | ai_1 + ai_2. D36 §3. |
| 58 | dc8#2 | fact_vi ngắt câu giữa mắt xích 6–7 để dễ đọc; giữ đủ 12 mắt xích (không tách level). | ai_1 (ai_2 ĐẠT). Không thể tách level. |
| 59 | dc8#3 | fact_vi đổi "do... nên...; ... nên..." → "diệt tận thì... diệt, ... diệt thì..." cho rõ chiều đoạn diệt; giữ chuỗi gọn (không tách level). | ai_1 (ai_2 ĐẠT). Không thể tách level. |
| 60 | dc10#1 | Không đổi nội dung. D36 §2 đã chốt: kinh văn xuôi dùng số SuttaCentral; AN 3.89 (SC) = CST [90] Paṭhamasikkhattaya — số hiện tại đúng. | Không sửa (D36 đã xác nhận). Giữ ai_* trong CSV. |
| 61 | dc10#2 | Không đổi nội dung. Lý do như dc10#1 (D36 §2 xác nhận AN 3.89 SC). | Không sửa (D36 đã xác nhận). Giữ ai_* trong CSV. |
| 62 | dc10#3 | fact_vi "un đúc" → "tu dưỡng" cho `paribhāvito/paribhāvitā/paribhāvitaṃ` (3 chỗ). | ai_1 (ai_2 ĐẠT). |
| 63 | dc11#2 | Không đổi nội dung. D36 §2 dùng số SC cho kinh văn xuôi; AN 11.15 (SC/CST) đúng theo quy ước; khác biệt AN 11.16 chỉ ở nguồn Access to Insight (khác hệ). | Không sửa (D36 đã xác nhận quy ước số SC). Giữ ai_* trong CSV. |
| 64 | dc11#3 | fact_vi "có bốn điều an ủi" → "có bốn điều an ủi. Đây là hai điều được trích: ..." để khớp Pali chỉ trích assāsa 1–2. | ai_1 + ai_2. |
| 65 | dc12#1 | fact_pali thêm `…pe…` cuối đoạn để báo hiệu 4 triền cái còn lại lặp cùng khuôn trong kinh (VI khái quát 5 triền cái). | ai_2 (ai_1 ĐẠT). |
| 66 | dc13#2 | fact_vi bỏ mệnh đề "đây là nguồn gốc của bài tụng Bojjhaṅga paritta" (ngoài kinh) → `chu_giai_vi`/`chu_giai_nguon`. | ai_1 + ai_2. D36 §3. |
| 67 | dc14#1 | fact_vi "ngoài ra không có pháp nào khác" → "ngoài những pháp ấy không có pháp nào khác" (dịu sắc thái tuyệt đối, sát `tatuddhaṃ natthi aññatra`). Giữ số kệ CST có nhãn theo D36 §2. | ai_1 (phần dịch) + ai_2 (phần đánh số: D36 xác nhận). Số kệ không đổi (D36). |
| 68 | dc14#2 | Không đổi nội dung. D36 §2 đã chốt: kệ dùng số CST có nhãn; `Buddhavaṃsa 2, kệ 118–119 (CST)` đúng theo quy ước. | Không sửa (D36 đã xác nhận). Giữ ai_* trong CSV. |
| 69 | dc14#3 | Không đổi nội dung. D36 §2 đã chốt: kệ dùng số CST có nhãn; `Buddhavaṃsa 2, kệ 163–164 (CST)` đúng theo quy ước. | Không sửa (D36 đã xác nhận). Giữ ai_* trong CSV. |

## Tóm tắt

- Tổng dòng SỬA: 69
- Đã sửa nội dung (fact_vi/fact_pali/citation/chú giải): 64
- Không đổi nội dung (D36 đã xác nhận số đúng): 5 (`dc10#1`, `dc10#2`, `dc11#2`, `dc14#2`, `dc14#3`) — giữ `ai_*` trong CSV, ghi lý do.
- Dòng có `chu_giai_vi`/`chu_giai_nguon` mới: 9 (`an10.60#2`, `dn2#3`, `dn15#1`, `mn7#3`, `mn28#2`, `dc6#2`, `dc6#3`, `dc7#2`, `dc13#2`) + đã xét các dòng được nêu trong ticket (`dc6#2`, `dc6#3`, `dc13#2`, `an10.60#2`, `dn2#3`, `dn13#1`, `dn26#1`): `dn13#1` và `dn26#1` là ĐẠT kép (không đụng) — ghi chú giải nằm ở ngoặc trong fact_vi nhưng row đang ĐẠT kép nên giữ nguyên theo ràng buộc "giữ nguyên 85 dòng ĐẠT kép".
- `version` index.json: 9 → 10.
- Không đụng `assets/audio/**`, `docs/audio/**`.
