# CONTENT-016-SUA-TRICH-DAN — Nhật ký sửa cơ học D38

Nguồn: `VipassanaTech/tipitaka-xml`, `romn/<mã>.mul.xml`, đọc ngày 2026-12-11 qua `gh api`. Không chép XML vào repo. Bản máy kiểm chưa có chữ ký học giả.

Giữ nguyên `fact_vi`, `citation`, `qa_status`, `reviewed_by`, mọi `ai_*`, audio và toàn bộ 22 dòng vòng 3. CSV chỉ đồng bộ hai cột thay đổi; index 12 → 13.

## Bảy dòng cần đối chiếu lại

| Dòng | Kết luận | Văn chính CST / xử lý |
|---|---|---|
| mn131#3 | Lỗi chép thật, không phải sandhi | s0203m: `Taṃ ve bhaddekarattoti, santo ācikkhate muni’’`; `munīti` chỉ nằm trong note dị bản, không dùng. Bỏ `ti` thêm sai. |
| mn86#3 | Lỗi chép thật, không phải sandhi | s0202m: `Somaṃ lokaṃ pabhāseti, abbhā muttova candimā.`; còn các kệ tiếp theo, không có `ti` tại đây. |
| dc5#3 | Máy báo nhầm sandhi | s0305m SN 45.8: `ayaṃ vuccati, bhikkhave, sammāsamādhī’’ti`; chuẩn hoá ī + ngoặc + ti ↔ i + ngoặc + ti. Không sửa dữ liệu. |
| snp2.4#10 | Máy báo nhầm sandhi; đang vòng 3 | s0501m Khp 5 kệ 13: `taṃ tesaṃ maṅgalamuttama’’nti`; chuẩn hoá a + ngoặc + nti ↔ aṃ + ngoặc + ti. Không sửa dòng này. HUB bổ sung citation_full sau vòng 3: `Sutta Nipāta 2.4, kệ 270–271, 273 (CST) · Khuddakapāṭha 5` (trích bỏ kệ 272). |
| snp1.8#1 | Lỗi chép thật | s0501m Khp 9 kệ 1: `suvaco cassa mudu anatimānī`; không xoá dấu dài nói chung trong máy kiểm. |
| mn63#1 | Lỗi chép thật tại đoạn trích thứ hai | s0202m MN 63: `abyākatameva taṃ, mālukyaputta, tathāgatena assa, atha so puggalo kālaṅkareyya.`; lần xuất hiện trước có `kālaṃ kareyya` nhưng khác thứ tự, máy giữ kiểm thứ tự. |
| dn13#2 | Đuôi đóng lời trích đặt sai | s0101m DN 13: `indamavhayāma, somamavhayāma, varuṇamavhayāma, īsānamavhayāma, pajāpatimavhayāma, brahmamavhayāma, mahiddhimavhayāma, yamamavhayāmā’’ti`. Giữ nguyên từ được chọn và dấu lược, chỉ trả `brahmamavhayāma` về văn chính, không thêm/bớt ý. |

## Định dạng: đối chiếu thiết bị đánh số XML

- s0505m Sn 1.1: kệ 1, 2–3, 4; Sn 1.6: 91–92, 94/96, 98/100.
- s0505m Sn 1.8: 143–144, 145–147, 149–150 (tương ứng s0501m Khp 9: 1–2, 3–5, 7–8).
- s0505m Sn 2.1: **226, 227, 229**, không phải số cũ 224, 225, 227; s0501m Khp 6: 3, 4, 6.
- s0505m Sn 2.4: 261–269 cho level 1–9; s0501m Khp 5: 2–10.
- s0501m Khp 1 Saraṇattaya không có `hangnum` số kệ, chỉ thêm `(CST)`, không tự đặt số.

## Từng trường đã sửa (cũ → mới)

### dc1#1 · `citation_full`

- Cũ: Khuddakapāṭha 1 · Saraṇattaya
- Mới: Khuddakapāṭha 1 · Saraṇattaya (CST)

### dn13#2 · `fact_pali`

- Cũ: Seyyathāpi, vāseṭṭha, ayaṃ aciravatī nadī pūrā udakassa samatittikā kākapeyyā. Atha puriso āgaccheyya pāratthiko pāragavesī pāragāmī pāraṃ taritukāmo. So orime tīre ṭhito pārimaṃ tīraṃ avheyya – “ehi pārāpāraṃ, ehi pārāpāra”nti. … “Taṃ kiṃ maññasi, vāseṭṭha, api nu tassa purisassa avhāyanahetu vā āyācanahetu vā patthanahetu vā abhinandanahetu vā aciravatiyā nadiyā pārimaṃ tīraṃ orimaṃ tīraṃ āgaccheyyā”ti? “No hidaṃ, bho gotama”. … Evameva kho, vāseṭṭha, tevijjā brāhmaṇā ye dhammā brāhmaṇakārakā te dhamme pahāya vattamānā … ‘indamavhayāma … brahmamavhayāmā’ti … netaṃ ṭhānaṃ vijjati.
- Mới: Seyyathāpi, vāseṭṭha, ayaṃ aciravatī nadī pūrā udakassa samatittikā kākapeyyā. Atha puriso āgaccheyya pāratthiko pāragavesī pāragāmī pāraṃ taritukāmo. So orime tīre ṭhito pārimaṃ tīraṃ avheyya – “ehi pārāpāraṃ, ehi pārāpāra”nti. … “Taṃ kiṃ maññasi, vāseṭṭha, api nu tassa purisassa avhāyanahetu vā āyācanahetu vā patthanahetu vā abhinandanahetu vā aciravatiyā nadiyā pārimaṃ tīraṃ orimaṃ tīraṃ āgaccheyyā”ti? “No hidaṃ, bho gotama”. … Evameva kho, vāseṭṭha, tevijjā brāhmaṇā ye dhammā brāhmaṇakārakā te dhamme pahāya vattamānā … ‘indamavhayāma … brahmamavhayāma’ … netaṃ ṭhānaṃ vijjati.

### mn131#3 · `fact_pali`

- Cũ: ‘Ajjeva kiccamātappaṃ, ko jaññā maraṇaṃ suve; Na hi no saṅgaraṃ tena, mahāsenena maccunā. Evaṃ vihāriṃ ātāpiṃ, ahorattamatanditaṃ; Taṃ ve bhaddekarattoti, santo ācikkhate muni’ti.
- Mới: ‘Ajjeva kiccamātappaṃ, ko jaññā maraṇaṃ suve; Na hi no saṅgaraṃ tena, mahāsenena maccunā. Evaṃ vihāriṃ ātāpiṃ, ahorattamatanditaṃ; Taṃ ve bhaddekarattoti, santo ācikkhate muni’.

### mn63#1 · `fact_pali`

- Cũ: Seyyathāpi, mālukyaputta, puriso sallena viddho assa savisena gāḷhapalepanena. Tassa mittāmaccā ñātisālohitā bhisakkaṃ sallakattaṃ upaṭṭhapeyyuṃ. So evaṃ vadeyya – ‘na tāvāhaṃ imaṃ sallaṃ āharissāmi yāva na taṃ purisaṃ jānāmi yenamhi viddho, khattiyo vā brāhmaṇo vā vesso vā suddo vā’ti; … abyākatameva taṃ, mālukyaputta, tathāgatena assa, atha so puggalo kālaṃ kareyya.
- Mới: Seyyathāpi, mālukyaputta, puriso sallena viddho assa savisena gāḷhapalepanena. Tassa mittāmaccā ñātisālohitā bhisakkaṃ sallakattaṃ upaṭṭhapeyyuṃ. So evaṃ vadeyya – ‘na tāvāhaṃ imaṃ sallaṃ āharissāmi yāva na taṃ purisaṃ jānāmi yenamhi viddho, khattiyo vā brāhmaṇo vā vesso vā suddo vā’ti; … abyākatameva taṃ, mālukyaputta, tathāgatena assa, atha so puggalo kālaṅkareyya.

### mn86#3 · `fact_pali`

- Cũ: ‘Yo pubbeva pamajjitvā, pacchā so nappamajjati; Somaṃ lokaṃ pabhāseti, abbhā muttova candimā. Yassa pāpaṃ kataṃ kammaṃ, kusalena pidhīyati; Somaṃ lokaṃ pabhāseti, abbhā muttova candimā’ti.
- Mới: ‘Yo pubbeva pamajjitvā, pacchā so nappamajjati; Somaṃ lokaṃ pabhāseti, abbhā muttova candimā. Yassa pāpaṃ kataṃ kammaṃ, kusalena pidhīyati; Somaṃ lokaṃ pabhāseti, abbhā muttova candimā’.

### snp1.1#1 · `citation_full`

- Cũ: Sutta Nipāta 1.1, kệ 1
- Mới: Sutta Nipāta 1.1, kệ 1 (CST)

### snp1.1#2 · `citation_full`

- Cũ: Sutta Nipāta 1.1, kệ 2–3
- Mới: Sutta Nipāta 1.1, kệ 2–3 (CST)

### snp1.1#3 · `citation_full`

- Cũ: Sutta Nipāta 1.1, kệ 4
- Mới: Sutta Nipāta 1.1, kệ 4 (CST)

### snp1.6#1 · `citation_full`

- Cũ: Sutta Nipāta 1.6, kệ 91–92
- Mới: Sutta Nipāta 1.6, kệ 91–92 (CST)

### snp1.6#2 · `citation_full`

- Cũ: Sutta Nipāta 1.6, kệ 94, 96
- Mới: Sutta Nipāta 1.6, kệ 94, 96 (CST)

### snp1.6#3 · `citation_full`

- Cũ: Sutta Nipāta 1.6, kệ 98, 100
- Mới: Sutta Nipāta 1.6, kệ 98, 100 (CST)

### snp1.8#1 · `fact_pali`

- Cũ: Karaṇīyamatthakusalena, yantasantaṃ padaṃ abhisamecca; Sakko ujū ca suhujū ca, sūvaco cassa mudu anatimānī. Santussako ca subharo ca, appakicco ca sallahukavutti; Santindriyo ca nipako ca, appagabbho kulesvananugiddho.
- Mới: Karaṇīyamatthakusalena, yantasantaṃ padaṃ abhisamecca; Sakko ujū ca suhujū ca, suvaco cassa mudu anatimānī. Santussako ca subharo ca, appakicco ca sallahukavutti; Santindriyo ca nipako ca, appagabbho kulesvananugiddho.

### snp1.8#1 · `citation_full`

- Cũ: Sutta Nipāta 1.8, kệ 143–144 · Khuddakapāṭha 9
- Mới: Sutta Nipāta 1.8, kệ 143–144 · Khuddakapāṭha 9 (CST)

### snp1.8#2 · `citation_full`

- Cũ: Sutta Nipāta 1.8, kệ 145–147 · Khuddakapāṭha 9
- Mới: Sutta Nipāta 1.8, kệ 145–147 · Khuddakapāṭha 9 (CST)

### snp1.8#3 · `citation_full`

- Cũ: Sutta Nipāta 1.8, kệ 149–150 · Khuddakapāṭha 9
- Mới: Sutta Nipāta 1.8, kệ 149–150 · Khuddakapāṭha 9 (CST)

### snp2.1#1 · `citation_full`

- Cũ: Sutta Nipāta 2.1, kệ 224 · Khuddakapāṭha 6
- Mới: Sutta Nipāta 2.1, kệ 226 (CST) · Khuddakapāṭha 6

### snp2.1#2 · `citation_full`

- Cũ: Sutta Nipāta 2.1, kệ 225 · Khuddakapāṭha 6
- Mới: Sutta Nipāta 2.1, kệ 227 (CST) · Khuddakapāṭha 6

### snp2.1#3 · `citation_full`

- Cũ: Sutta Nipāta 2.1, kệ 227 · Khuddakapāṭha 6
- Mới: Sutta Nipāta 2.1, kệ 229 (CST) · Khuddakapāṭha 6

### snp2.4#1 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 261 (CST) · Khuddakapāṭha 5

### snp2.4#2 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 262 (CST) · Khuddakapāṭha 5

### snp2.4#3 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 263 (CST) · Khuddakapāṭha 5

### snp2.4#4 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 264 (CST) · Khuddakapāṭha 5

### snp2.4#5 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 265 (CST) · Khuddakapāṭha 5

### snp2.4#6 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 266 (CST) · Khuddakapāṭha 5

### snp2.4#7 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 267 (CST) · Khuddakapāṭha 5

### snp2.4#8 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 268 (CST) · Khuddakapāṭha 5

### snp2.4#9 · `citation_full`

- Cũ: Sutta Nipāta 2.4 · Khuddakapāṭha 5
- Mới: Sutta Nipāta 2.4, kệ 269 (CST) · Khuddakapāṭha 5

## Kiểm tra

- `python3 tool/test_kiem_trich_dan.py`: 32/32 xanh (6 test mới: hai chiều sandhi, trích dừng trước ti, không che lỗi dấu dài, không bỏ ti sai, giữ thứ tự/không tái sử dụng đoạn).
- `python3 tool/kiem_trich_dan.py`: **154 KHỚP**, 0 lỗi mở nguồn; chỉ còn định dạng `snp2.4#10` chờ vòng 3.
- `python3 tool/hoi_dong.py tinh-trang`: **132 ĐẠT kép** không đổi.
- So sánh JSON và CSV với commit gốc: 22 dòng vòng 3 nguyên vẹn; không trường nào ngoài `fact_pali`/`citation_full` thay đổi ở các level/cột duyệt.
- CI Flutter: xem số run và kết quả tại PR #37. Chưa kiểm máy thật.
