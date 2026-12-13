# Verified_Citations_v2 — Bản nháp chờ ký (154 level)

> **BẢN NHÁP — CHƯA CÓ CHỮ KÝ**

> Bản nháp để học giả Pali và Thầy (PO) ký. Công cụ này **không ký thay ai, không đổi nội dung**: nguyên văn Pali xuất **không đổi một chữ** so với `assets/data/*.json`.

> Xuất ngày 2026-12-13 · commit Git đã xuất: `67c2fd7` · phiên bản gói: `index.json` version 21 (49 Bit) · test: `python3 tool/test_xuat_verified.py`

> Dữ liệu được đọc ở commit ghi trên; file này nằm trong commit sinh ra ngay sau đó, dữ liệu không đổi.

## Phạm vi và nguồn

- **Phạm vi:** 154 level (49 Bit, thứ tự theo `assets/data/index.json`). Mỗi level một mục kèm ô **“Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú”**.

- **Nguồn Pali:** Chaṭṭha Saṅgāyana Tipiṭaka (CST/VRI) qua `VipassanaTech/tipitaka-xml` — `romn/<mã>.mul.xml`, tải **từng file** qua `gh api` (không clone), cache ở `~/.cache/microgems_tipitaka/` (không commit XML). Xem `tool/kiem_trich_dan.py` (không sửa logic so khớp).

- **Tiếng Việt:** diễn ý theo D29; Pali gốc là chuẩn cuối cùng về chữ và nghĩa (D40). Sửa cơ học giữ `qa_status` (D38); cách đánh số trích dẫn theo D36 §2.

- **Quy cách so khớp (chép từ v1):** `fact_pali` tách đoạn tại `…` và `…pe…`; chuẩn hoá NFC + chữ thường + chuẩn hoá sandhi a’nti/aṃ”ti, ī’ti/i”ti tại ranh giới ngoặc + bỏ dấu câu/ngoặc + gộp khoảng trắng; mỗi đoạn phải tìm thấy **đúng thứ tự** trong file CST. Loại khỏi văn bản đối chiếu: chú thích `<note>` và thiết bị đánh số CST (`<p rend="hangnum">`, `<hi rend="paranum">`) — fact trích văn chính, không trích chú thích và số tham khảo; dấu ngắt `- ` bị bỏ kèm khoảng trắng (ngắt bản in).

- **Cách ký:** học giả Pali tick **☐ đúng** hoặc **☐ cần sửa** ở mỗi mục và ghi chú nếu cần; ký khung cuối (học giả Pali + Product Owner). Dòng nào máy kiểm không KHỚP được **in đậm** — học giả mở lại nguồn CST trước khi ký.

## Tóm tắt kết quả máy kiểm

| Kết quả | Số dòng |
|---|---|
| KHỚP | 154 |
| MỘT PHẦN | 0 |
| KHÔNG KHỚP | 0 |
| KHÔNG MỞ ĐƯỢC NGUỒN | 0 |
| **Tổng** | **154** |

Không có dòng nào lệch: cả 154 dòng đều KHỚP.

## Nội dung 154 level (thứ tự theo `assets/data/index.json`)

### snp2.4#1 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 261 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Bahū devā manussā ca, maṅgalāni acintayuṃ; Ākaṅkhamānā sotthānaṃ, brūhi maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Kinh do Đức Phật thuyết tại Jetavana (Kỳ Viên), thành Sāvatthī, để trả lời một vị thiên: chư thiên và loài người mong cầu sự an lành, đã suy nghĩ nhiều về điềm lành — vậy đâu là điềm lành tối thượng?

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#2 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 262 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Asevanā ca bālānaṃ, paṇḍitānañca sevanā; Pūjā ca pūjaneyyānaṃ, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Không gần gũi kẻ ngu, thân cận bậc trí, và tôn kính những vị đáng tôn kính — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#3 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 263 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Patirūpadesavāso ca, pubbe ca katapuññatā; Attasammāpaṇidhi ca, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Sống ở nơi thích hợp, đã tạo phước từ trước, và tự hướng tâm mình một cách chân chánh — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#4 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 264 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Bāhusaccañca sippañca, vinayo ca susikkhito; Subhāsitā ca yā vācā, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Học rộng, có nghề nghiệp, khéo rèn luyện kỷ luật, và nói lời tốt đẹp — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#5 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 265 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Mātāpitu upaṭṭhānaṃ, puttadārassa saṅgaho; Anākulā ca kammantā, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Phụng dưỡng cha mẹ, chăm lo vợ con, và làm việc không rối ren — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#6 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 266 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Dānañca dhammacariyā ca, ñātakānañca saṅgaho; Anavajjāni kammāni, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Bố thí, sống đúng theo Pháp, giúp đỡ thân quyến, và làm những việc không đáng chê trách — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#7 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 267 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Āratī viratī pāpā, majjapānā ca saṃyamo; Appamādo ca dhammesu, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Xa lánh và từ bỏ điều ác, chế ngự việc uống rượu, và không phóng dật trong các pháp — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#8 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 268 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Gāravo ca nivāto ca, santuṭṭhi ca kataññutā; Kālena dhammassavanaṃ, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Tôn kính, khiêm nhường, biết đủ, biết ơn, và nghe Pháp đúng thời — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#9 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 269 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Khantī ca sovacassatā, samaṇānañca dassanaṃ; Kālena dhammasākacchā, etaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Nhẫn nại, dễ dạy, được gặp các bậc sa-môn, và đàm luận về Pháp đúng thời — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.4#10 — Maṅgala Sutta / Kinh Hạnh Phúc

- Trích dẫn: `Sn 2.4` — Sutta Nipāta 2.4, kệ 270–272 (CST) · Khuddakapāṭha 5
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP
- Ghi chú máy kiểm: mã CST suy ra (source_note không nêu mã)

**Pali (nguyên văn, không đổi một chữ):**

```
Tapo ca brahmacariyañca, ariyasaccāna dassanaṃ; Nibbānasacchikiriyā ca, etaṃ maṅgalamuttamaṃ. Phuṭṭhassa lokadhammehi, cittaṃ yassa na kampati; Asokaṃ virajaṃ khemaṃ, etaṃ maṅgalamuttamaṃ. Etādisāni katvāna, sabbatthamaparājitā; Sabbattha sotthiṃ gacchanti, taṃ tesaṃ maṅgalamuttamaṃ.
```

**Tiếng Việt (diễn ý):**

Nhiệt tâm, sống phạm hạnh, thấy các Thánh đế, chứng ngộ Niết-bàn. Gặp các pháp thế gian mà tâm không dao động, không sầu, không nhiễm, an ổn. Làm được vậy thì đi đâu cũng không bị khuất phục, luôn an lành — đó là điềm lành tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn56.11#1 — Dhammacakkappavattana Sutta / Kinh Chuyển Pháp Luân

- Trích dẫn: `SN 56.11` — Saṃyutta Nikāya 56.11 · Saccasaṃyutta
- File CST + đoạn: `s0305m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Dveme, bhikkhave, antā pabbajitena na sevitabbā. … Ete kho, bhikkhave, ubho ante anupagamma majjhimā paṭipadā tathāgatena abhisambuddhā cakkhukaraṇī ñāṇakaraṇī upasamāya abhiññāya sambodhāya nibbānāya saṃvattati.
```

**Tiếng Việt (diễn ý):**

Tại vườn Lộc Uyển (Isipatana) gần Bārāṇasī, Đức Phật dạy năm vị tỳ-khưu: người xuất gia không nên theo hai cực đoan — đắm say dục lạc, và tự hành khổ thân. Tránh cả hai, Như Lai đã giác ngộ Trung đạo — con đường làm phát sinh mắt, phát sinh trí, đưa đến an tịnh, thắng trí, giác ngộ và Niết-bàn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn56.11#2 — Dhammacakkappavattana Sutta / Kinh Chuyển Pháp Luân

- Trích dẫn: `SN 56.11` — Saṃyutta Nikāya 56.11 · Saccasaṃyutta
- File CST + đoạn: `s0305m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ayameva ariyo aṭṭhaṅgiko maggo, seyyathidaṃ – sammādiṭṭhi sammāsaṅkappo sammāvācā sammākammanto sammāājīvo sammāvāyāmo sammāsati sammāsamādhi.
```

**Tiếng Việt (diễn ý):**

Trung đạo ấy chính là Bát Thánh Đạo: chánh kiến, chánh tư duy, chánh ngữ, chánh nghiệp, chánh mạng, chánh tinh tấn, chánh niệm, chánh định.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn56.11#3 — Dhammacakkappavattana Sutta / Kinh Chuyển Pháp Luân

- Trích dẫn: `SN 56.11` — Saṃyutta Nikāya 56.11 · Saccasaṃyutta
- File CST + đoạn: `s0305m · 4/4 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Idaṃ kho pana, bhikkhave, dukkhaṃ ariyasaccaṃ – jātipi dukkhā, jarāpi dukkhā, byādhipi dukkho, maraṇampi dukkhaṃ, appiyehi sampayogo dukkho, piyehi vippayogo dukkho, yampicchaṃ na labhati tampi dukkhaṃ – saṃkhittena pañcupādānakkhandhā dukkhā. … yāyaṃ taṇhā ponobbhavikā nandirāgasahagatā tatratatrābhinandinī, seyyathidaṃ – kāmataṇhā, bhavataṇhā, vibhavataṇhā. … yo tassāyeva taṇhāya asesavirāganirodho cāgo paṭinissaggo mutti anālayo. … Idaṃ kho pana, bhikkhave, dukkhanirodhagāminī paṭipadā ariyasaccaṃ – ayameva ariyo aṭṭhaṅgiko maggo.
```

**Tiếng Việt (diễn ý):**

Bốn Thánh đế: Khổ — sanh, già, bệnh, chết, gặp điều không ưa, xa điều ưa, cầu không được; tóm lại, năm thủ uẩn là khổ. Tập — ái dẫn đến tái sinh, đi cùng hỷ và tham, ưa thích hết chỗ này đến chỗ khác (dục ái, hữu ái, phi hữu ái). Diệt — ly tham, đoạn diệt hoàn toàn chính ái ấy; xả bỏ, từ bỏ, giải thoát, không chấp trước. Đạo — Bát Thánh Đạo.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn22.59#1 — Anattalakkhaṇa Sutta / Kinh Vô Ngã Tướng

- Trích dẫn: `SN 22.59` — Saṃyutta Nikāya 22.59 · Khandhasaṃyutta
- File CST + đoạn: `s0303m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Rūpaṃ, bhikkhave, anattā. Rūpañca hidaṃ, bhikkhave, attā abhavissa, nayidaṃ rūpaṃ ābādhāya saṃvatteyya, labbhetha ca rūpe – ‘evaṃ me rūpaṃ hotu, evaṃ me rūpaṃ mā ahosī’ti.
```

**Tiếng Việt (diễn ý):**

Tại Isipatana, Đức Phật dạy năm vị tỳ-khưu: sắc là vô ngã. Nếu sắc là tự ngã, sắc đã không đưa đến bệnh hoạn, và ta có thể bảo sắc: “Hãy như thế này, đừng như thế kia.” Vì sắc là vô ngã nên không được như vậy. Thọ, tưởng, hành, thức cũng thế.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn22.59#2 — Anattalakkhaṇa Sutta / Kinh Vô Ngã Tướng

- Trích dẫn: `SN 22.59` — Saṃyutta Nikāya 22.59 · Khandhasaṃyutta
- File CST + đoạn: `s0303m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Taṃ kiṃ maññatha, bhikkhave, rūpaṃ niccaṃ vā aniccaṃ vā”ti? “Aniccaṃ, bhante”. “Yaṃ panāniccaṃ dukkhaṃ vā taṃ sukhaṃ vā”ti? “Dukkhaṃ, bhante”. “Yaṃ panāniccaṃ dukkhaṃ vipariṇāmadhammaṃ, kallaṃ nu taṃ samanupassituṃ – ‘etaṃ mama, esohamasmi, eso me attā’”ti? “No hetaṃ, bhante”.
```

**Tiếng Việt (diễn ý):**

“Sắc là thường hay vô thường?” — “Vô thường.” “Cái gì vô thường là khổ hay lạc?” — “Là khổ.” “Cái gì vô thường, khổ, chịu biến hoại, có hợp lý chăng khi xem rằng: cái này là của tôi, cái này là tôi, cái này là tự ngã của tôi?” — “Thưa không.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn22.59#3 — Anattalakkhaṇa Sutta / Kinh Vô Ngã Tướng

- Trích dẫn: `SN 22.59` — Saṃyutta Nikāya 22.59 · Khandhasaṃyutta
- File CST + đoạn: `s0303m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Sabbaṃ rūpaṃ – ‘netaṃ mama, nesohamasmi, na meso attā’ti evametaṃ yathābhūtaṃ sammappaññāya daṭṭhabbaṃ. … Nibbindaṃ virajjati; virāgā vimuccati. … pañcavaggiyānaṃ bhikkhūnaṃ anupādāya āsavehi cittāni vimucciṃsūti.
```

**Tiếng Việt (diễn ý):**

Bất cứ sắc nào — quá khứ, vị lai, hiện tại, trong hay ngoài, thô hay tế, xa hay gần — cần thấy đúng như thật: “Đây không phải của tôi, không phải là tôi, không phải tự ngã của tôi.” Thấy vậy, vị Thánh đệ tử nhàm chán, ly tham, giải thoát. Nghe kinh này, tâm năm vị tỳ-khưu được giải thoát khỏi các lậu hoặc.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn35.28#1 — Āditta Sutta (Ādittapariyāya) / Kinh Lửa Cháy

- Trích dẫn: `SN 35.28` — Saṃyutta Nikāya 35.28 · Saḷāyatanasaṃyutta
- File CST + đoạn: `s0304m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Sabbaṃ, bhikkhave, ādittaṃ. Kiñca, bhikkhave, sabbaṃ ādittaṃ? Cakkhu, bhikkhave, ādittaṃ, rūpā ādittā, cakkhuviññāṇaṃ ādittaṃ, cakkhusamphasso āditto. Yampidaṃ cakkhusamphassapaccayā uppajjati vedayitaṃ sukhaṃ vā dukkhaṃ vā adukkhamasukhaṃ vā tampi ādittaṃ.
```

**Tiếng Việt (diễn ý):**

Này các tỳ-khưu, tất cả đều bốc cháy. Mắt, các sắc, nhãn thức, nhãn xúc đều bốc cháy; mọi cảm thọ — lạc, khổ hay không khổ không lạc — sinh do nhãn xúc cũng vậy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn35.28#2 — Āditta Sutta (Ādittapariyāya) / Kinh Lửa Cháy

- Trích dẫn: `SN 35.28` — Saṃyutta Nikāya 35.28 · Saḷāyatanasaṃyutta
- File CST + đoạn: `s0304m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Kena ādittaṃ? ‘Rāgagginā, dosagginā, mohagginā ādittaṃ, jātiyā jarāya maraṇena sokehi paridevehi dukkhehi domanassehi upāyāsehi āditta’nti vadāmi. …pe… mano āditto, dhammā ādittā, manoviññāṇaṃ ādittaṃ, manosamphasso āditto …pe…
```

**Tiếng Việt (diễn ý):**

Cháy bởi gì? Cháy bởi lửa tham, lửa sân, lửa si; cháy bởi sanh, già, chết, sầu, bi, khổ, ưu, não. Tai, mũi, lưỡi, thân, ý cùng đối tượng của chúng cũng đang cháy như vậy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### sn35.28#3 — Āditta Sutta (Ādittapariyāya) / Kinh Lửa Cháy

- Trích dẫn: `SN 35.28` — Saṃyutta Nikāya 35.28 · Saḷāyatanasaṃyutta
- File CST + đoạn: `s0304m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Evaṃ passaṃ, bhikkhave, sutavā ariyasāvako cakkhusmimpi nibbindati … Nibbindaṃ virajjati; virāgā vimuccati … tassa bhikkhusahassassa anupādāya āsavehi cittāni vimucciṃsūti.
```

**Tiếng Việt (diễn ý):**

Thấy vậy, vị Thánh đệ tử nhàm chán mắt, các sắc, nhãn thức, nhãn xúc… cho đến ý; nhàm chán nên ly tham, ly tham nên giải thoát. Khi bài kinh được thuyết, tâm một ngàn vị tỳ-khưu được giải thoát khỏi các lậu hoặc, không còn chấp thủ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.1#1 — Ratana Sutta / Kinh Châu Báu (Tam Bảo)

- Trích dẫn: `Sn 2.1` — Sutta Nipāta 2.1, kệ 226 (CST) · Khuddakapāṭha 6
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yaṃ kiñci vittaṃ idha vā huraṃ vā, saggesu vā yaṃ ratanaṃ paṇītaṃ; Na no samaṃ atthi tathāgatena, idampi buddhe ratanaṃ paṇītaṃ; Etena saccena suvatthi hotu.
```

**Tiếng Việt (diễn ý):**

Bất cứ tài sản nào ở đời này hay đời sau, hay châu báu quý nhất ở các cõi trời, không gì sánh bằng Như Lai. Đây là châu báu thù thắng nơi Đức Phật. Do lời chân thật này, mong được an lành.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.1#2 — Ratana Sutta / Kinh Châu Báu (Tam Bảo)

- Trích dẫn: `Sn 2.1` — Sutta Nipāta 2.1, kệ 227 (CST) · Khuddakapāṭha 6
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Khayaṃ virāgaṃ amataṃ paṇītaṃ, yadajjhagā sakyamunī samāhito; Na tena dhammena samatthi kiñci, idampi dhamme ratanaṃ paṇītaṃ; Etena saccena suvatthi hotu.
```

**Tiếng Việt (diễn ý):**

Sự đoạn tận, ly tham, bất tử, thù thắng mà bậc Thích-ca Mâu-ni với tâm an định đã chứng đạt — không gì sánh bằng Pháp ấy. Đây là châu báu thù thắng nơi Giáo Pháp. Do lời chân thật này, mong được an lành.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp2.1#3 — Ratana Sutta / Kinh Châu Báu (Tam Bảo)

- Trích dẫn: `Sn 2.1` — Sutta Nipāta 2.1, kệ 229 (CST) · Khuddakapāṭha 6
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ye puggalā aṭṭha sataṃ pasatthā, cattāri etāni yugāni honti; Te dakkhiṇeyyā sugatassa sāvakā, etesu dinnāni mahapphalāni; Idampi saṅghe ratanaṃ paṇītaṃ, etena saccena suvatthi hotu.
```

**Tiếng Việt (diễn ý):**

Tám hạng người được bậc thiện nhân tán thán, hợp thành bốn đôi — đó là các đệ tử của Đức Thiện Thệ, xứng đáng được cúng dường; vật thí dâng các vị ấy đem lại quả lớn. Đây là châu báu thù thắng nơi Tăng già. Do lời chân thật này, mong được an lành.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.8#1 — Karaṇīya Metta Sutta / Kinh Từ Bi

- Trích dẫn: `Sn 1.8` — Sutta Nipāta 1.8, kệ 143–144 · Khuddakapāṭha 9 (CST)
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Karaṇīyamatthakusalena, yantasantaṃ padaṃ abhisamecca; Sakko ujū ca suhujū ca, suvaco cassa mudu anatimānī. Santussako ca subharo ca, appakicco ca sallahukavutti; Santindriyo ca nipako ca, appagabbho kulesvananugiddho.
```

**Tiếng Việt (diễn ý):**

Người khéo léo trong điều lợi ích, muốn đạt đến cảnh giới an tịnh, nên: có năng lực, ngay thẳng, thật ngay thẳng, dễ khuyên bảo, nhu hòa, không kiêu mạn; biết đủ, dễ nuôi, ít bận rộn, sống giản dị, các căn an tịnh, thận trọng, khiêm tốn, không tham luyến các gia đình.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.8#2 — Karaṇīya Metta Sutta / Kinh Từ Bi

- Trích dẫn: `Sn 1.8` — Sutta Nipāta 1.8, kệ 145–147 · Khuddakapāṭha 9 (CST)
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Na ca khuddamācare kiñci, yena viññū pare upavadeyyuṃ; Sukhinova khemino hontu, sabbasattā bhavantu sukhitattā. Ye keci pāṇabhūtatthi, tasā vā thāvarā vanavasesā; Dīghā vā yeva mahantā, majjhimā rassakā aṇukathūlā. Diṭṭhā vā yeva adiṭṭhā, ye va dūre vasanti avidūre; Bhūtā va sambhavesī va, sabbasattā bhavantu sukhitattā.
```

**Tiếng Việt (diễn ý):**

Không làm điều sai quấy dù nhỏ mà bậc trí có thể chê trách. Nguyện cho tất cả chúng sinh được an vui, an ổn, hạnh phúc — dù yếu hay mạnh, dài hay lớn, vừa, ngắn, nhỏ hay thô; thấy hay không thấy, ở xa hay ở gần, đã sinh hay đang tìm sự sinh.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.8#3 — Karaṇīya Metta Sutta / Kinh Từ Bi

- Trích dẫn: `Sn 1.8` — Sutta Nipāta 1.8, kệ 149–150 · Khuddakapāṭha 9 (CST)
- File CST + đoạn: `s0501m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Mātā yathā niyaṃ puttamāyusā ekaputtamanurakkhe; Evampi sabbabhūtesu, mānasaṃ bhāvaye aparimāṇaṃ. Mettañca sabbalokasmi, mānasaṃ bhāvaye aparimāṇaṃ; Uddhaṃ adho ca tiriyañca, asambādhaṃ averamasapattaṃ.
```

**Tiếng Việt (diễn ý):**

Như người mẹ đem cả mạng sống bảo vệ đứa con một của mình, cũng vậy, hãy phát triển tâm vô lượng đối với tất cả chúng sinh. Hãy rải tâm từ vô lượng khắp thế gian — bên trên, bên dưới, bề ngang — không chướng ngại, không oán thù, không địch ý.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### an3.65#1 — Kālāma Sutta (Kesamutti Sutta) / Kinh Kālāma

- Trích dẫn: `AN 3.65` — Aṅguttara Nikāya 3.65 · Kesamuttisutta
- File CST + đoạn: `s0402m2 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Alañhi vo, kālāmā, kaṅkhituṃ alaṃ vicikicchituṃ. Kaṅkhanīyeva pana vo ṭhāne vicikicchā uppannā”.
```

**Tiếng Việt (diễn ý):**

Người Kālāma ở Kesamutta bối rối: nhiều sa-môn, bà-la-môn đến đây, ai cũng đề cao thuyết của mình và chê bai thuyết người khác — vậy ai nói thật, ai nói dối? Đức Phật đáp: các vị nghi ngờ là phải, vì nghi ngờ đã khởi lên ở chỗ đáng nghi ngờ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### an3.65#2 — Kālāma Sutta (Kesamutti Sutta) / Kinh Kālāma

- Trích dẫn: `AN 3.65` — Aṅguttara Nikāya 3.65 · Kesamuttisutta
- File CST + đoạn: `s0402m2 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Etha tumhe, kālāmā, mā anussavena, mā paramparāya, mā itikirāya, mā piṭakasampadānena, mā takkahetu, mā nayahetu, mā ākāraparivitakkena, mā diṭṭhinijjhānakkhantiyā, mā bhabbarūpatāya, mā samaṇo no garūti. Yadā tumhe, kālāmā, attanāva jāneyyātha – ‘ime dhammā akusalā, ime dhammā sāvajjā, ime dhammā viññugarahitā, ime dhammā samattā samādinnā ahitāya dukkhāya saṃvattantī’”ti, atha tumhe, kālāmā, pajaheyyātha.
```

**Tiếng Việt (diễn ý):**

Đừng chỉ dựa vào lời truyền miệng, truyền thống, lời đồn, kinh điển, suy luận, lý lẽ, suy xét bề ngoài, chấp thuận một kiến giải sau khi nghiền ngẫm, người nói có vẻ đáng tin, hay nghĩ: “Vị sa-môn này là bậc thầy đáng kính của ta.” Khi tự biết: “Các pháp này bất thiện, đáng chê, bị người trí quở trách; nếu thực hành, sẽ đưa đến hại và khổ” — hãy từ bỏ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### an3.65#3 — Kālāma Sutta (Kesamutti Sutta) / Kinh Kālāma

- Trích dẫn: `AN 3.65` — Aṅguttara Nikāya 3.65 · Kesamuttisutta
- File CST + đoạn: `s0402m2 · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yadā tumhe, kālāmā, attanāva jāneyyātha – ‘ime dhammā kusalā, ime dhammā anavajjā, ime dhammā viññuppasatthā, ime dhammā samattā samādinnā hitāya sukhāya saṃvattantī’ti, atha tumhe, kālāmā, upasampajja vihareyyātha. … neva pāṇaṃ hanati, na adinnaṃ ādiyati, na paradāraṃ gacchati, na musā bhaṇati.
```

**Tiếng Việt (diễn ý):**

Ngược lại, khi tự mình biết rõ: “Các pháp này là thiện, không đáng chê, được người trí tán thán; nếu thực hành sẽ đem lại lợi ích và an lạc” — thì hãy thực hành và an trú trong đó. Người không bị tham, sân, si chi phối thì không sát sinh, không lấy của không cho, không tà dâm, không nói dối.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.1#1 — Uraga Sutta / Kinh Rắn

- Trích dẫn: `Sn 1.1` — Sutta Nipāta 1.1, kệ 1 (CST)
- File CST + đoạn: `s0505m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yo uppatitaṃ vineti kodhaṃ, visaṭaṃ sappavisaṃva osadhehi; So bhikkhu jahāti orapāraṃ, urago jiṇṇamivattacaṃ purāṇaṃ.
```

**Tiếng Việt (diễn ý):**

Ai chế ngự được cơn giận vừa khởi lên, như dùng thuốc chế ngự nọc rắn độc đang lan — vị tỳ-khưu ấy từ bỏ bờ bên này lẫn bờ bên kia, như rắn lột bỏ lớp da cũ đã mòn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.1#2 — Uraga Sutta / Kinh Rắn

- Trích dẫn: `Sn 1.1` — Sutta Nipāta 1.1, kệ 2–3 (CST)
- File CST + đoạn: `s0505m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yo rāgamudacchidā asesaṃ, bhisapupphaṃva saroruhaṃ vigayha; … Yo taṇhamudacchidā asesaṃ, saritaṃ sīghasaraṃ visosayitvā; So bhikkhu jahāti orapāraṃ, urago jiṇṇamivattacaṃ purāṇaṃ.
```

**Tiếng Việt (diễn ý):**

Ai cắt đứt hoàn toàn tham dục, như người lội xuống hồ ngắt đóa sen; ai cắt đứt hoàn toàn khát ái, như làm khô cạn dòng sông chảy xiết — vị tỳ-khưu ấy từ bỏ bờ này lẫn bờ kia, như rắn lột bỏ lớp da cũ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.1#3 — Uraga Sutta / Kinh Rắn

- Trích dẫn: `Sn 1.1` — Sutta Nipāta 1.1, kệ 4 (CST)
- File CST + đoạn: `s0505m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yo mānamudabbadhī asesaṃ, naḷasetuṃva sudubbalaṃ mahogho; So bhikkhu jahāti orapāraṃ, urago jiṇṇamivattacaṃ purāṇaṃ.
```

**Tiếng Việt (diễn ý):**

Ai phá tan hoàn toàn kiêu mạn, như dòng lũ lớn cuốn trôi cây cầu lau sậy yếu ớt — vị tỳ-khưu ấy từ bỏ bờ này lẫn bờ kia, như rắn lột bỏ lớp da cũ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.6#1 — Parābhava Sutta / Kinh Bại Vong

- Trích dẫn: `Sn 1.6` — Sutta Nipāta 1.6, kệ 91–92 (CST)
- File CST + đoạn: `s0505m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Parābhavantaṃ purisaṃ, mayaṃ pucchāma gotama; Bhagavantaṃ puṭṭhumāgamma, kiṃ parābhavato mukhaṃ”. “Suvijāno bhavaṃ hoti, suvijāno parābhavo; Dhammakāmo bhavaṃ hoti, dhammadessī parābhavo”.
```

**Tiếng Việt (diễn ý):**

Tại Jetavana, một vị thiên hỏi Đức Phật: “Đâu là cửa ngõ đưa người đến bại vong?” Đức Phật đáp: “Người hưng thịnh dễ biết, người bại vong dễ biết: ai yêu thích Pháp thì hưng thịnh, ai ghét bỏ Pháp thì bại vong.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.6#2 — Parābhava Sutta / Kinh Bại Vong

- Trích dẫn: `Sn 1.6` — Sutta Nipāta 1.6, kệ 94, 96 (CST)
- File CST + đoạn: `s0505m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Asantassa piyā honti, sante na kurute piyaṃ; Asataṃ dhammaṃ roceti, taṃ parābhavato mukhaṃ”. … “Niddāsīlī sabhāsīlī, anuṭṭhātā ca yo naro; Alaso kodhapaññāṇo, taṃ parābhavato mukhaṃ”.
```

**Tiếng Việt (diễn ý):**

Ưa thích kẻ xấu, không quý mến người tốt, thích làm theo pháp của kẻ bất thiện — đó là cửa ngõ bại vong. Ham ngủ, ham tụ tập chuyện trò, không siêng năng, lười biếng, hay nổi giận — đó là cửa ngõ bại vong.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### snp1.6#3 — Parābhava Sutta / Kinh Bại Vong

- Trích dẫn: `Sn 1.6` — Sutta Nipāta 1.6, kệ 98, 100 (CST)
- File CST + đoạn: `s0505m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Yo mātaraṃ pitaraṃ vā, jiṇṇakaṃ gatayobbanaṃ; Pahu santo na bharati, taṃ parābhavato mukhaṃ”. … “Yo brāhmaṇaṃ samaṇaṃ vā, aññaṃ vāpi vanibbakaṃ; Musāvādena vañceti, taṃ parābhavato mukhaṃ”.
```

**Tiếng Việt (diễn ý):**

Có khả năng mà không phụng dưỡng cha mẹ đã già yếu — đó là cửa ngõ bại vong. Dùng lời dối trá lừa gạt bà-la-môn, sa-môn hay người hành khất — đó là cửa ngõ bại vong.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### an10.60#1 — Girimānanda Sutta / Kinh Girimānanda

- Trích dẫn: `AN 10.60` — Aṅguttara Nikāya 10.60 · Girimānandasutta
- File CST + đoạn: `s0404m3 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Sace kho tvaṃ, ānanda, girimānandassa bhikkhuno dasa saññā bhāseyyāsi, ṭhānaṃ kho panetaṃ vijjati yaṃ girimānandassa bhikkhuno dasa saññā sutvā so ābādho ṭhānaso paṭippassambheyya.
```

**Tiếng Việt (diễn ý):**

Tại Jetavana, Tôn giả Girimānanda lâm bệnh nặng. Đức Phật bảo Tôn giả Ānanda: nếu đến nói cho Girimānanda nghe mười tưởng, có thể nghe xong bệnh ấy sẽ lắng dịu ngay.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### an10.60#2 — Girimānanda Sutta / Kinh Girimānanda

- Trích dẫn: `AN 10.60` — Aṅguttara Nikāya 10.60 · Girimānandasutta
- File CST + đoạn: `s0404m3 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katamā dasa? Aniccasaññā, anattasaññā, asubhasaññā, ādīnavasaññā, pahānasaññā, virāgasaññā, nirodhasaññā, sabbaloke anabhiratasaññā, sabbasaṅkhāresu anicchāsaññā, ānāpānassati.
```

**Tiếng Việt (diễn ý):**

Mười tưởng là: tưởng vô thường, tưởng vô ngã, tưởng bất tịnh, tưởng nguy hại, tưởng đoạn trừ, tưởng ly tham, tưởng đoạn diệt, tưởng không thích thú toàn thế gian, tưởng không mong cầu mọi hành, và niệm hơi thở vào ra.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### an10.60#3 — Girimānanda Sutta / Kinh Girimānanda

- Trích dẫn: `AN 10.60` — Aṅguttara Nikāya 10.60 · Girimānandasutta
- File CST + đoạn: `s0404m3 · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Idhānanda, bhikkhu araññagato vā rukkhamūlagato vā suññāgāragato vā iti paṭisañcikkhati – ‘rūpaṃ aniccaṃ, vedanā aniccā, saññā aniccā, saṅkhārā aniccā, viññāṇaṃ anicca’nti. Iti imesu pañcasu upādānakkhandhesu aniccānupassī viharati. … Atha kho āyasmato girimānandassa dasa saññā sutvā so ābādho ṭhānaso paṭippassambhi. Vuṭṭhahi cāyasmā girimānando tamhā ābādhā.
```

**Tiếng Việt (diễn ý):**

Tưởng vô thường: vị tỳ-khưu đến nơi vắng, quán xét: “Sắc vô thường, thọ vô thường, tưởng vô thường, hành vô thường, thức vô thường” — sống quán vô thường nơi năm thủ uẩn. Khi nghe mười tưởng, bệnh của Tôn giả Girimānanda lắng dịu ngay; Tôn giả khỏi bệnh.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc1#1 — Tisaraṇa / Tam Bảo và Quy y

- Trích dẫn: `Khp 1` — Khuddakapāṭha 1 · Saraṇattaya (CST)
- File CST + đoạn: `s0501m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Buddhaṃ saraṇaṃ gacchāmi; Dhammaṃ saraṇaṃ gacchāmi; Saṅghaṃ saraṇaṃ gacchāmi. … Tatiyampi buddhaṃ saraṇaṃ gacchāmi; Tatiyampi dhammaṃ saraṇaṃ gacchāmi; Tatiyampi saṅghaṃ saraṇaṃ gacchāmi.
```

**Tiếng Việt (diễn ý):**

Quy y Tam Bảo: “Con xin nương tựa Đức Phật, con xin nương tựa Giáo Pháp, con xin nương tựa Tăng già.” Lời quy y được đọc ba lần — lần thứ nhất, lần thứ hai, lần thứ ba.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc1#2 — Tisaraṇa / Tam Bảo và Quy y

- Trích dẫn: `SN 11.3` — Saṃyutta Nikāya 11.3 · Dhajaggasutta
- File CST + đoạn: `s0301m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Itipi so bhagavā arahaṃ sammāsambuddho vijjācaraṇasampanno sugato lokavidū anuttaro purisadammasārathi satthā devamanussānaṃ buddho bhagavā’ti. Mamañhi vo, bhikkhave, anussarataṃ yaṃ bhavissati bhayaṃ vā chambhitattaṃ vā lomahaṃso vā, so pahīyissati.
```

**Tiếng Việt (diễn ý):**

Khi sợ hãi khởi lên, hãy tưởng nhớ Đức Phật: Ngài là bậc A-la-hán, Chánh Đẳng Giác, Minh Hạnh Túc, Thiện Thệ, Thế Gian Giải, Vô Thượng Sĩ Điều Ngự Trượng Phu, Thiên Nhân Sư, Phật, Thế Tôn. Nhớ đến Ngài thì sợ hãi, run rẩy, rợn tóc gáy sẽ tiêu tan.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc1#3 — Tisaraṇa / Tam Bảo và Quy y

- Trích dẫn: `SN 11.3` — Saṃyutta Nikāya 11.3 · Dhajaggasutta
- File CST + đoạn: `s0301m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Svākkhāto bhagavatā dhammo sandiṭṭhiko akāliko ehipassiko opaneyyiko paccattaṃ veditabbo viññūhī’ti. … suppaṭipanno bhagavato sāvakasaṅgho ujuppaṭipanno bhagavato sāvakasaṅgho ñāyappaṭipanno bhagavato sāvakasaṅgho sāmīcippaṭipanno bhagavato sāvakasaṅgho, yadidaṃ cattāri purisayugāni aṭṭha purisapuggalā esa bhagavato sāvakasaṅgho, āhuneyyo pāhuneyyo dakkhiṇeyyo añjalikaraṇīyo anuttaraṃ puññakkhettaṃ lokassā’ti.
```

**Tiếng Việt (diễn ý):**

Tưởng nhớ Pháp: Pháp do Thế Tôn khéo giảng, thấy ngay hiện tại, không đợi thời gian, đến để mà thấy, dẫn dắt hướng thượng, người trí tự mình chứng biết. Tưởng nhớ Tăng: chúng đệ tử Thế Tôn sống chân chánh, ngay thẳng, đúng đường, đúng mực — bốn đôi, tám bậc — đáng được cúng dường, đáng được tiếp đón, đáng được bố thí, đáng được chắp tay, là ruộng phước vô thượng của thế gian.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc2#1 — Pañcasīla / Ngũ Giới

- Trích dẫn: `AN 8.39` — Aṅguttara Nikāya 8.39 · Abhisandasutta
- File CST + đoạn: `s0404m1 · 5/5 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ariyasāvako pāṇātipātaṃ pahāya pāṇātipātā paṭivirato hoti. … ariyasāvako adinnādānaṃ pahāya adinnādānā paṭivirato hoti…pe… kāmesumicchācāraṃ pahāya kāmesumicchācārā paṭivirato hoti…pe… musāvādaṃ pahāya musāvādā paṭivirato hoti…pe… surāmerayamajjapamādaṭṭhānaṃ pahāya surāmerayamajjapamādaṭṭhānā paṭivirato hoti.
```

**Tiếng Việt (diễn ý):**

Năm giới của người cư sĩ: không sát sinh, không lấy của không cho, không tà dâm, không nói dối, và không dùng rượu cùng các chất say gây buông lung.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc2#2 — Pañcasīla / Ngũ Giới

- Trích dẫn: `AN 8.39` — Aṅguttara Nikāya 8.39 · Abhisandasutta
- File CST + đoạn: `s0404m1 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Pāṇātipātā paṭivirato, bhikkhave, ariyasāvako aparimāṇānaṃ sattānaṃ abhayaṃ deti, averaṃ deti, abyābajjhaṃ deti. Aparimāṇānaṃ sattānaṃ abhayaṃ datvā averaṃ datvā abyābajjhaṃ datvā aparimāṇassa abhayassa averassa abyābajjhassa bhāgī hoti.
```

**Tiếng Việt (diễn ý):**

Người giữ giới không sát sinh là đang trao cho vô lượng chúng sinh món quà không sợ hãi, không oán thù, không bị hại — và chính người ấy cũng được hưởng phần không sợ hãi, không oán thù, không bị hại vô lượng ấy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc2#3 — Pañcasīla / Ngũ Giới

- Trích dẫn: `AN 8.39` — Aṅguttara Nikāya 8.39 · Abhisandasutta
- File CST + đoạn: `s0404m1 · 1/1 đoạn`
- Trạng thái QA: `approved` (Thầy (PO) duyệt trực tiếp 2026-12-11 · nguyên văn bản dịch HT. Thích Minh Châu (D39))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Pañcimāni, bhikkhave, dānāni mahādānāni aggaññāni rattaññāni vaṃsaññāni porāṇāni asaṃkiṇṇāni asaṃkiṇṇapubbāni, na saṃkiyanti na saṃkiyissanti, appaṭikuṭṭhāni samaṇehi brāhmaṇehi viññūhi.
```

**Tiếng Việt (diễn ý):**

Này các tỳ-khưu, có năm bố thí này, là đại bố thí, được biết là tối sơ, được biết là lâu ngày, được biết là truyền thống cổ xưa, trước không tạp loạn, hiện tại không tạp loạn, tương lai không tạp loạn, không bị những sa-môn, những bà-la-môn có trí khinh thường.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc3#1 — Aṭṭhaṅga uposatha / Bát Quan Trai Giới

- Trích dẫn: `AN 8.41` — Aṅguttara Nikāya 8.41 · Saṅkhittūposathasutta
- File CST + đoạn: `s0404m1 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Aṭṭhaṅgasamannāgato, bhikkhave, uposatho upavuttho mahapphalo hoti mahānisaṃso mahājutiko mahāvipphāro …
```

**Tiếng Việt (diễn ý):**

Ngày trai giới (uposatha) đủ tám chi thì có quả lớn, lợi ích lớn, rực rỡ lớn, lan tỏa lớn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc3#2 — Aṭṭhaṅga uposatha / Bát Quan Trai Giới

- Trích dẫn: `AN 8.41` — Aṅguttara Nikāya 8.41 · Saṅkhittūposathasutta
- File CST + đoạn: `s0404m1 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yāvajīvaṃ arahanto pāṇātipātaṃ pahāya pāṇātipātā paṭiviratā nihitadaṇḍā nihitasatthā lajjī dayāpannā, sabbapāṇabhūtahitānukampino viharanti. Ahaṃ pajja imañca rattiṃ imañca divasaṃ pāṇātipātaṃ pahāya pāṇātipātā paṭivirato nihitadaṇḍo nihitasattho lajjī dayāpanno, sabbapāṇabhūtahitānukampī viharāmi. Imināpaṅgena arahataṃ anukaromi, uposatho ca me upavuttho bhavissatī’ti.
```

**Tiếng Việt (diễn ý):**

Người giữ trai giới suy xét: “Suốt đời, các bậc A-la-hán từ bỏ sát sinh, buông gậy, bỏ dao, biết hổ thẹn, đầy lòng thương, sống vì lợi ích của mọi loài. Hôm nay, trọn đêm và ngày này, ta cũng sống như vậy; với chi này ta noi theo các bậc A-la-hán.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc3#3 — Aṭṭhaṅga uposatha / Bát Quan Trai Giới

- Trích dẫn: `AN 8.41` — Aṅguttara Nikāya 8.41 · Saṅkhittūposathasutta
- File CST + đoạn: `s0404m1 · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yāvajīvaṃ arahanto ekabhattikā rattūparatā viratā vikālabhojanā. … Yāvajīvaṃ arahanto naccagītavāditavisūkadassanamālāgandhavilepanadhāraṇamaṇḍanavibhūsanaṭṭhānaṃ pahāya naccagītavāditavisūkadassanamālāgandhavilepanadhāraṇamaṇḍanavibhūsanaṭṭhānā paṭiviratā. … Yāvajīvaṃ arahanto uccāsayanamahāsayanaṃ pahāya uccāsayanamahāsayanā paṭiviratā nīcaseyyaṃ kappenti – mañcake vā tiṇasanthārake vā.
```

**Tiếng Việt (diễn ý):**

Ba chi cuối: ăn một bữa, không ăn ban đêm và sai giờ; tránh ca, múa, nhạc, xem trình diễn, đeo vòng hoa, dùng hương thơm và phấn sáp; tránh giường cao, giường lớn, chỉ nằm chỗ thấp như giường nhỏ hay thảm cỏ — như các bậc A-la-hán suốt đời vẫn sống.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc4#1 — Cattāri ariyasaccāni / Tứ Diệu Đế

- Trích dẫn: `SN 56.21` — Saṃyutta Nikāya 56.21 · Koṭigāmasutta
- File CST + đoạn: `s0305m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Catunnaṃ, bhikkhave, ariyasaccānaṃ ananubodhā appaṭivedhā evamidaṃ dīghamaddhānaṃ sandhāvitaṃ saṃsaritaṃ mamañceva tumhākañca … ucchinnā bhavataṇhā, khīṇā bhavanetti; natthidāni punabbhavo.
```

**Tiếng Việt (diễn ý):**

Đức Phật dạy: vì không giác ngộ, không thấu suốt Bốn Thánh đế mà Ta và các thầy đã phải trôi lăn, luân hồi suốt một thời gian dài. Nay Bốn Thánh đế đã được giác ngộ, thấu suốt: khát ái hướng đến hữu đã bị cắt đứt, không còn tái sinh nữa.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc4#2 — Cattāri ariyasaccāni / Tứ Diệu Đế

- Trích dẫn: `SN 56.11` — Saṃyutta Nikāya 56.11 · Dhammacakkappavattanasutta
- File CST + đoạn: `s0305m · 5/5 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Taṃ kho panidaṃ dukkhaṃ ariyasaccaṃ pariññeyya’nti … Taṃ kho panidaṃ dukkhasamudayaṃ ariyasaccaṃ pahātabba’nti … Taṃ kho panidaṃ dukkhanirodhaṃ ariyasaccaṃ sacchikātabba’nti … Taṃ kho panidaṃ dukkhanirodhagāminī paṭipadā ariyasaccaṃ bhāvetabba’nti … imesu catūsu ariyasaccesu evaṃ tiparivaṭṭaṃ dvādasākāraṃ.
```

**Tiếng Việt (diễn ý):**

Mỗi Thánh đế có một việc cần làm: Khổ cần được hiểu trọn vẹn, Tập (nguyên nhân của khổ) cần được đoạn trừ, Diệt (sự chấm dứt khổ) cần được chứng ngộ, Đạo (con đường đưa đến diệt khổ) cần được tu tập. Biết rõ cả ba vòng, mười hai phương diện này, Đức Phật mới tuyên bố đã giác ngộ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc4#3 — Cattāri ariyasaccāni / Tứ Diệu Đế

- Trích dẫn: `SN 56.31` — Saṃyutta Nikāya 56.31 · Sīsapāvanasutta
- File CST + đoạn: `s0305m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Evameva kho, bhikkhave, etadeva bahutaraṃ yaṃ vo mayā abhiññāya anakkhātaṃ. … Kiñca, bhikkhave, mayā akkhātaṃ? ‘Idaṃ dukkha’nti, bhikkhave, mayā akkhātaṃ, ‘ayaṃ dukkhasamudayo’ti mayā akkhātaṃ, ‘ayaṃ dukkhanirodho’ti mayā akkhātaṃ, ‘ayaṃ dukkhanirodhagāminī paṭipadā’ti mayā akkhātaṃ.
```

**Tiếng Việt (diễn ý):**

Những điều Ta đã trực tiếp biết mà chưa tuyên thuyết còn nhiều hơn những điều Ta đã tuyên thuyết. Điều Ta đã tuyên thuyết là: “Đây là khổ; đây là tập khởi của khổ; đây là diệt khổ; đây là con đường đưa đến diệt khổ.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc5#1 — Ariya aṭṭhaṅgika magga / Bát Chánh Đạo

- Trích dẫn: `SN 45.8` — Saṃyutta Nikāya 45.8 · Vibhaṅgasutta
- File CST + đoạn: `s0305m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yaṃ kho, bhikkhave, dukkhe ñāṇaṃ, dukkhasamudaye ñāṇaṃ, dukkhanirodhe ñāṇaṃ, dukkhanirodhagāminiyā paṭipadāya ñāṇaṃ – ayaṃ vuccati, bhikkhave, sammādiṭṭhi. … Yo kho, bhikkhave, nekkhammasaṅkappo, abyāpādasaṅkappo, avihiṃsāsaṅkappo – ayaṃ vuccati, bhikkhave, sammāsaṅkappo.
```

**Tiếng Việt (diễn ý):**

Nhóm tuệ. Chánh kiến là hiểu biết về khổ, về nguyên nhân của khổ, về sự diệt khổ và về con đường đưa đến diệt khổ. Chánh tư duy là suy nghĩ hướng đến xuất ly, không sân hận, không làm hại.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc5#2 — Ariya aṭṭhaṅgika magga / Bát Chánh Đạo

- Trích dẫn: `SN 45.8` — Saṃyutta Nikāya 45.8 · Vibhaṅgasutta
- File CST + đoạn: `s0305m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yā kho, bhikkhave, musāvādā veramaṇī, pisuṇāya vācāya veramaṇī, pharusāya vācāya veramaṇī, samphappalāpā veramaṇī – ayaṃ vuccati, bhikkhave, sammāvācā. … Yā kho, bhikkhave, pāṇātipātā veramaṇī, adinnādānā veramaṇī, abrahmacariyā veramaṇī – ayaṃ vuccati, bhikkhave, sammākammanto. … Idha, bhikkhave, ariyasāvako micchāājīvaṃ pahāya sammāājīvena jīvitaṃ kappeti – ayaṃ vuccati, bhikkhave, sammāājīvo.
```

**Tiếng Việt (diễn ý):**

Nhóm giới. Chánh ngữ là tránh nói dối, nói chia rẽ, nói thô ác và nói vô ích. Chánh nghiệp là tránh sát sinh, lấy của không cho và tà hạnh. Chánh mạng là bỏ cách sống sai trái, nuôi mạng bằng nghề chân chánh.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc5#3 — Ariya aṭṭhaṅgika magga / Bát Chánh Đạo

- Trích dẫn: `SN 45.8` — Saṃyutta Nikāya 45.8 · Vibhaṅgasutta
- File CST + đoạn: `s0305m · 4/4 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Idha, bhikkhave, bhikkhu anuppannānaṃ pāpakānaṃ akusalānaṃ dhammānaṃ anuppādāya chandaṃ janeti vāyamati vīriyaṃ ārabhati cittaṃ paggaṇhāti padahati … Idha, bhikkhave, bhikkhu kāye kāyānupassī viharati ātāpī sampajāno satimā, vineyya loke abhijjhādomanassaṃ … Idha, bhikkhave, bhikkhu vivicceva kāmehi vivicca akusalehi dhammehi savitakkaṃ savicāraṃ vivekajaṃ pītisukhaṃ paṭhamaṃ jhānaṃ upasampajja viharati … catutthaṃ jhānaṃ upasampajja viharati – ayaṃ vuccati, bhikkhave, sammāsamādhi.
```

**Tiếng Việt (diễn ý):**

Nhóm định. Chánh tinh tấn là nỗ lực ngăn điều ác chưa sinh, bỏ điều ác đã sinh, làm sinh điều thiện chưa có, giữ và tăng trưởng điều thiện đã có. Chánh niệm là sống quán thân, thọ, tâm, pháp với tỉnh giác. Chánh định là bốn tầng thiền.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc6#1 — Tilakkhaṇa / Ba Đặc Tính

- Trích dẫn: `AN 3.136` — Aṅguttara Nikāya 3.136 · Uppādāsutta
- File CST + đoạn: `s0402m2 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Uppādā vā, bhikkhave, tathāgatānaṃ anuppādā vā tathāgatānaṃ, ṭhitāva sā dhātu dhammaṭṭhitatā dhammaniyāmatā. Sabbe saṅkhārā aniccā. Taṃ tathāgato abhisambujjhati abhisameti. Abhisambujjhitvā abhisametvā ācikkhati deseti paññāpeti paṭṭhapeti vivarati vibhajati uttānīkaroti – ‘sabbe saṅkhārā aniccā’ti.
```

**Tiếng Việt (diễn ý):**

Dù các Như Lai có xuất hiện hay không, quy luật ấy vẫn đứng vững: tất cả các hành là vô thường. Như Lai giác ngộ điều ấy, rồi giảng dạy, phân tích, làm cho rõ ràng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc6#2 — Tilakkhaṇa / Ba Đặc Tính

- Trích dẫn: `AN 3.136` — Aṅguttara Nikāya 3.136 · Uppādāsutta
- File CST + đoạn: `s0402m2 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Sabbe saṅkhārā dukkhā. Taṃ tathāgato abhisambujjhati abhisameti. Abhisambujjhitvā abhisametvā ācikkhati deseti paññāpeti paṭṭhapeti vivarati vibhajati uttānīkaroti – ‘sabbe saṅkhārā dukkhā’ti.
```

**Tiếng Việt (diễn ý):**

Tất cả các hành là khổ. Như Lai tự mình giác ngộ, chứng đạt điều ấy, rồi chỉ ra, giảng dạy, xác lập, khai triển, phân tích và làm sáng tỏ: “Tất cả các hành là khổ.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc6#3 — Tilakkhaṇa / Ba Đặc Tính

- Trích dẫn: `AN 3.136` — Aṅguttara Nikāya 3.136 · Uppādāsutta
- File CST + đoạn: `s0402m2 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Sabbe dhammā anattā. Taṃ tathāgato abhisambujjhati abhisameti. Abhisambujjhitvā abhisametvā ācikkhati deseti paññāpeti paṭṭhapeti vivarati vibhajati uttānīkaroti – ‘sabbe dhammā anattā’ti.
```

**Tiếng Việt (diễn ý):**

Tất cả các pháp là vô ngã. Như Lai tự mình giác ngộ, chứng đạt điều ấy, rồi chỉ ra, giảng dạy, xác lập, khai triển, phân tích và làm sáng tỏ: “Tất cả các pháp là vô ngã.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc7#1 — Pañcakkhandhā / Ngũ Uẩn

- Trích dẫn: `SN 22.48` — Saṃyutta Nikāya 22.48 · Khandhasutta
- File CST + đoạn: `s0303m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katame ca, bhikkhave, pañcakkhandhā? Yaṃ kiñci, bhikkhave, rūpaṃ atītānāgatapaccuppannaṃ ajjhattaṃ vā bahiddhā vā oḷārikaṃ vā sukhumaṃ vā hīnaṃ vā paṇītaṃ vā yaṃ dūre santike vā, ayaṃ vuccati rūpakkhandho. … Ime vuccanti, bhikkhave, pañcakkhandhā.
```

**Tiếng Việt (diễn ý):**

Năm uẩn là sắc, thọ, tưởng, hành, thức. Bất cứ sắc nào — quá khứ, vị lai hay hiện tại, trong hay ngoài, thô hay tế, thấp kém hay cao quý, xa hay gần — đều gọi là sắc uẩn. Thọ, tưởng, hành, thức cũng vậy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc7#2 — Pañcakkhandhā / Ngũ Uẩn

- Trích dẫn: `SN 22.48` — Saṃyutta Nikāya 22.48 · Khandhasutta
- File CST + đoạn: `s0303m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katame ca, bhikkhave, pañcupādānakkhandhā? Yaṃ kiñci, bhikkhave, rūpaṃ atītānāgatapaccuppannaṃ…pe… yaṃ dūre santike vā sāsavaṃ upādāniyaṃ, ayaṃ vuccati rūpupādānakkhandho. … Ime vuccanti, bhikkhave, pañcupādānakkhandhā.
```

**Tiếng Việt (diễn ý):**

Khi các uẩn ấy còn đi cùng lậu hoặc và còn là đối tượng của chấp thủ, chúng được gọi là năm thủ uẩn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc7#3 — Pañcakkhandhā / Ngũ Uẩn

- Trích dẫn: `SN 22.95` — Saṃyutta Nikāya 22.95 · Pheṇapiṇḍūpamasutta
- File CST + đoạn: `s0303m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Pheṇapiṇḍūpamaṃ rūpaṃ, vedanā bubbuḷūpamā; Marīcikūpamā saññā, saṅkhārā kadalūpamā; Māyūpamañca viññāṇaṃ, desitādiccabandhunā. … Yathā yathā nijjhāyati, yoniso upaparikkhati; Rittakaṃ tucchakaṃ hoti, yo naṃ passati yoniso.
```

**Tiếng Việt (diễn ý):**

Sắc như đống bọt, thọ như bong bóng nước, tưởng như ảo ảnh nắng, hành như thân cây chuối (bóc mãi không có lõi), thức như trò ảo thuật. Ai quán sát kỹ theo lẽ chánh thì thấy chúng trống rỗng, không có thực chất.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc8#1 — Paṭiccasamuppāda / Thập Nhị Nhân Duyên

- Trích dẫn: `SN 12.21` — Saṃyutta Nikāya 12.21 · Dasabalasutta
- File CST + đoạn: `s0302m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Imasmiṃ sati idaṃ hoti, imassuppādā idaṃ uppajjati. Imasmiṃ asati idaṃ na hoti, imassa nirodhā idaṃ nirujjhati.
```

**Tiếng Việt (diễn ý):**

Nguyên lý duyên khởi: cái này có thì cái kia có; cái này sinh thì cái kia sinh. Cái này không có thì cái kia không có; cái này diệt thì cái kia diệt.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc8#2 — Paṭiccasamuppāda / Thập Nhị Nhân Duyên

- Trích dẫn: `SN 12.1` — Saṃyutta Nikāya 12.1 · Paṭiccasamuppādasutta
- File CST + đoạn: `s0302m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Avijjāpaccayā, bhikkhave, saṅkhārā; saṅkhārapaccayā viññāṇaṃ; viññāṇapaccayā nāmarūpaṃ; nāmarūpapaccayā saḷāyatanaṃ; saḷāyatanapaccayā phasso; phassapaccayā vedanā; vedanāpaccayā taṇhā; taṇhāpaccayā upādānaṃ; upādānapaccayā bhavo; bhavapaccayā jāti; jātipaccayā jarāmaraṇaṃ sokaparidevadukkhadomanassupāyāsā sambhavanti. Evametassa kevalassa dukkhakkhandhassa samudayo hoti.
```

**Tiếng Việt (diễn ý):**

Chiều sinh khởi: vô minh duyên hành, hành duyên thức, thức duyên danh sắc, danh sắc duyên sáu xứ, sáu xứ duyên xúc, xúc duyên thọ. Thọ duyên ái, ái duyên thủ, thủ duyên hữu, hữu duyên sinh, sinh duyên già chết, sầu, bi, khổ, ưu, não. Như vậy là sự tập khởi của toàn bộ khối khổ này.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc8#3 — Paṭiccasamuppāda / Thập Nhị Nhân Duyên

- Trích dẫn: `SN 12.1` — Saṃyutta Nikāya 12.1 · Paṭiccasamuppādasutta
- File CST + đoạn: `s0302m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Avijjāya tveva asesavirāganirodhā saṅkhāranirodho; saṅkhāranirodhā viññāṇanirodho; … jātinirodhā jarāmaraṇaṃ sokaparidevadukkhadomanassupāyāsā nirujjhanti. Evametassa kevalassa dukkhakkhandhassa nirodho hoti.
```

**Tiếng Việt (diễn ý):**

Chiều đoạn diệt: vô minh diệt tận thì hành diệt, hành diệt thì thức diệt, … sinh diệt thì già chết, sầu, bi, khổ, ưu, não diệt. Như vậy là sự đoạn diệt của toàn bộ khối khổ này.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc9#1 — Kamma / Nghiệp

- Trích dẫn: `AN 6.63` — Aṅguttara Nikāya 6.63 · Nibbedhikasutta
- File CST + đoạn: `s0403m2 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Cetanāhaṃ, bhikkhave, kammaṃ vadāmi. Cetayitvā kammaṃ karoti – kāyena vācāya manasā.
```

**Tiếng Việt (diễn ý):**

Đức Phật dạy: “Này các tỳ-khưu, Ta nói tư (cetanā) chính là nghiệp. Có chủ ý rồi, người ta mới tạo nghiệp bằng thân, bằng lời và bằng ý.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc9#2 — Kamma / Nghiệp

- Trích dẫn: `AN 5.57` — Aṅguttara Nikāya 5.57 · Abhiṇhapaccavekkhitabbaṭhānasutta
- File CST + đoạn: `s0403m1 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Tassa taṃ ṭhānaṃ abhiṇhaṃ paccavekkhato sabbaso vā duccaritaṃ pahīyati tanu vā pana hoti. Idaṃ kho, bhikkhave, atthavasaṃ paṭicca ‘kammassakomhi, kammadāyādo kammayoni kammabandhu kammapaṭisaraṇo, yaṃ kammaṃ karissāmi – kalyāṇaṃ vā pāpakaṃ vā – tassa dāyādo bhavissāmī’ti abhiṇhaṃ paccavekkhitabbaṃ itthiyā vā purisena vā gahaṭṭhena vā pabbajitena vā.
```

**Tiếng Việt (diễn ý):**

Dù là nữ hay nam, tại gia hay xuất gia, nên thường xuyên quán xét: “Ta là chủ của nghiệp, thừa tự nghiệp; nghiệp là thai tạng, là quyến thuộc, là chỗ nương tựa của ta. Nghiệp nào ta làm, thiện hay ác, ta sẽ thừa hưởng nghiệp ấy.” Quán như vậy thì ác hạnh được đoạn trừ hoặc giảm bớt.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc9#3 — Kamma / Nghiệp

- Trích dẫn: `MN 135` — Majjhima Nikāya 135 · Cūḷakammavibhaṅgasutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Kammassakā, māṇava, sattā kammadāyādā kammayonī kammabandhū kammappaṭisaraṇā. Kammaṃ satte vibhajati yadidaṃ – hīnappaṇītatāyāti.
```

**Tiếng Việt (diễn ý):**

Chàng trai Subha hỏi vì sao người đời có kẻ thấp hèn, người cao sang. Đức Phật đáp: chúng sinh là chủ của nghiệp, thừa tự nghiệp; chính nghiệp phân chia chúng sinh thành thấp hèn hay cao sang.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc10#1 — Sīla – samādhi – paññā / Tam Học: Giới – Định – Tuệ

- Trích dẫn: `AN 3.89` — Aṅguttara Nikāya 3.89 · Paṭhamasikkhattayasutta
- File CST + đoạn: `s0402m2 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Tisso imā, bhikkhave, sikkhā. Katamā tisso? Adhisīlasikkhā, adhicittasikkhā, adhipaññāsikkhā.
```

**Tiếng Việt (diễn ý):**

Có ba học pháp: học về giới cao thượng (tăng thượng giới), học về tâm cao thượng (tăng thượng tâm), và học về tuệ cao thượng (tăng thượng tuệ).

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc10#2 — Sīla – samādhi – paññā / Tam Học: Giới – Định – Tuệ

- Trích dẫn: `AN 3.89` — Aṅguttara Nikāya 3.89 · Paṭhamasikkhattayasutta
- File CST + đoạn: `s0402m2 · 6/6 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katamā ca, bhikkhave, adhisīlasikkhā? Idha, bhikkhave, bhikkhu sīlavā hoti…pe… samādāya sikkhati sikkhāpadesu. … Katamā ca, bhikkhave, adhicittasikkhā? Idha, bhikkhave, bhikkhu vivicceva kāmehi…pe… catutthaṃ jhānaṃ upasampajja viharati. … Katamā ca, bhikkhave, adhipaññāsikkhā? Idha, bhikkhave, bhikkhu ‘idaṃ dukkha’nti yathābhūtaṃ pajānāti…pe… ‘ayaṃ dukkhanirodhagāminī paṭipadā’ti yathābhūtaṃ pajānāti.
```

**Tiếng Việt (diễn ý):**

Học giới: vị tỳ-khưu giữ giới, nghiêm trì các học giới. Học tâm: ly dục, ly pháp bất thiện, lần lượt chứng đến thiền thứ tư. Học tuệ: biết như thật “đây là khổ” … “đây là con đường đưa đến diệt khổ”.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc10#3 — Sīla – samādhi – paññā / Tam Học: Giới – Định – Tuệ

- Trích dẫn: `DN 16` — Dīgha Nikāya 16 · Mahāparinibbānasutta
- File CST + đoạn: `s0102m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Iti sīlaṃ iti samādhi iti paññā. Sīlaparibhāvito samādhi mahapphalo hoti mahānisaṃso. Samādhiparibhāvitā paññā mahapphalā hoti mahānisaṃsā. Paññāparibhāvitaṃ cittaṃ sammadeva āsavehi vimuccati, seyyathidaṃ – kāmāsavā, bhavāsavā, avijjāsavā.
```

**Tiếng Việt (diễn ý):**

Lời dạy Đức Phật nhắc nhiều lần trong những ngày cuối: Đây là giới, đây là định, đây là tuệ. Định được giới tu dưỡng thì có quả lớn; tuệ được định tu dưỡng thì có quả lớn; tâm được tuệ tu dưỡng thì giải thoát hoàn toàn khỏi các lậu hoặc — dục lậu, hữu lậu, vô minh lậu.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc11#1 — Brahmavihāra / Tứ Vô Lượng Tâm

- Trích dẫn: `AN 3.65` — Aṅguttara Nikāya 3.65 · Kesamuttisutta
- File CST + đoạn: `s0402m2 · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Mettāsahagatena cetasā ekaṃ disaṃ pharitvā viharati, tathā dutiyaṃ, tathā tatiyaṃ, tathā catutthaṃ, iti uddhamadho tiriyaṃ sabbadhi sabbattatāya sabbāvantaṃ lokaṃ mettāsahagatena cetasā vipulena mahaggatena appamāṇena averena abyāpajjhena pharitvā viharati. Karuṇāsahagatena cetasā…pe… muditāsahagatena cetasā…pe… upekkhāsahagatena cetasā.
```

**Tiếng Việt (diễn ý):**

Vị Thánh đệ tử sống với tâm từ trải khắp một phương, rồi phương thứ hai, thứ ba, thứ tư; trên, dưới, bề ngang, khắp nơi, khắp cả thế gian — với tâm rộng lớn, vô lượng, không oán, không hại. Cũng vậy với tâm bi, tâm hỷ và tâm xả.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc11#2 — Brahmavihāra / Tứ Vô Lượng Tâm

- Trích dẫn: `AN 11.15` — Aṅguttara Nikāya 11.15 · Mettāsutta
- File CST + đoạn: `s0404m4 · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katame ekādasa? Sukhaṃ supati, sukhaṃ paṭibujjhati, na pāpakaṃ supinaṃ passati, manussānaṃ piyo hoti, amanussānaṃ piyo hoti, devatā rakkhanti, nāssa aggi vā visaṃ vā satthaṃ vā kamati, tuvaṭaṃ cittaṃ samādhiyati, mukhavaṇṇo vippasīdati, asammūḷho kālaṃ karoti, uttari appaṭivijjhanto brahmalokūpago hoti.
```

**Tiếng Việt (diễn ý):**

Tâm từ tu tập thuần thục có mười một lợi ích: ngủ an, thức an, không ác mộng, được người và phi nhân yêu mến, được chư thiên hộ trì, không bị lửa, thuốc độc hay vũ khí làm hại, tâm mau định, sắc mặt tươi sáng, lâm chung không mê loạn, và nếu chưa chứng cao hơn thì sinh cõi Phạm thiên.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc11#3 — Brahmavihāra / Tứ Vô Lượng Tâm

- Trích dẫn: `AN 3.65` — Aṅguttara Nikāya 3.65 · Kesamuttisutta
- File CST + đoạn: `s0402m2 · 1/1 đoạn`
- Trạng thái QA: `self_checked`
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Sa kho so, kālāmā, ariyasāvako evaṃ averacitto evaṃ abyāpajjhacitto evaṃ asaṃkiliṭṭhacitto evaṃ visuddhacitto. Tassa diṭṭheva dhamme cattāro assāsā adhigatā honti. ‘Sace kho pana atthi paro loko, atthi sukatadukkaṭānaṃ kammānaṃ phalaṃ vipāko, athāhaṃ kāyassa bhedā paraṃ maraṇā sugatiṃ saggaṃ lokaṃ upapajjissāmī’ti, ayamassa paṭhamo assāso adhigato hoti. ‘Sace kho pana natthi paro loko, natthi sukatadukkaṭānaṃ kammānaṃ phalaṃ vipāko, athāhaṃ diṭṭheva dhamme averaṃ abyāpajjhaṃ anīghaṃ sukhiṃ attānaṃ pariharāmī’ti, ayamassa dutiyo assāso adhigato hoti. ‘Sace kho pana karoto karīyati pāpaṃ, na kho panāhaṃ kassaci pāpaṃ cetemi. Akarontaṃ kho pana maṃ pāpakammaṃ kuto dukkhaṃ phusissatī’ti, ayamassa tatiyo assāso adhigato hoti. ‘Sace kho pana karoto na karīyati pāpaṃ, athāhaṃ ubhayeneva visuddhaṃ attānaṃ samanupassāmī’ti, ayamassa catuttho assāso adhigato hoti.
```

**Tiếng Việt (diễn ý):**

Thánh đệ tử ấy, này các Kālāma, với tâm không oán như vậy, không sân như vậy, không uế nhiễm như vậy, thanh tịnh như vậy, ngay trong hiện tại, người ấy đạt được bốn sự an ổn: “Nếu có đời sau, nếu có kết quả dị thục các nghiệp thiện ác, sau khi thân hoại mạng chung, ta sẽ sanh lên cõi thiện, cõi trời”; đây là an ổn thứ nhất vị ấy có được. “Nếu không có đời sau, nếu không có kết quả dị thục các nghiệp thiện ác, thời ở đây, trong hiện tại, ta tự sống với tâm không oán, không sân, không phiền não, được an lạc”; đây là an ổn thứ hai vị ấy có được. “Nếu người làm ác phải gặp điều ác, mà ta không nghĩ điều ác cho ai cả, thì khổ đau từ đâu chạm đến ta, người không làm ác?”; đây là an ổn thứ ba vị ấy có được. “Nếu người làm ác không phải gặp điều ác, thời ở cả hai phương diện, ta quán thấy ta thanh tịnh”; đây là an ổn thứ tư vị ấy có được.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc12#1 — Pañca nīvaraṇāni / Năm Triền Cái

- Trích dẫn: `SN 46.55` — Saṃyutta Nikāya 46.55 · Saṅgāravasutta
- File CST + đoạn: `s0305m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yasmiṃ kho, brāhmaṇa, samaye kāmarāgapariyuṭṭhitena cetasā viharati kāmarāgaparetena, uppannassa ca kāmarāgassa nissaraṇaṃ yathābhūtaṃ nappajānāti, attatthampi tasmiṃ samaye yathābhūtaṃ na jānāti na passati, paratthampi tasmiṃ samaye yathābhūtaṃ na jānāti na passati, ubhayatthampi tasmiṃ samaye yathābhūtaṃ na jānāti na passati; dīgharattaṃ sajjhāyakatāpi mantā nappaṭibhanti, pageva asajjhāyakatā. …pe…
```

**Tiếng Việt (diễn ý):**

Khi tâm bị tham dục lấn át mà không biết như thật lối thoát khỏi tham dục, người ta không thấy rõ điều lợi cho mình, cho người hay cho cả hai; ngay cả bài tụng đã học thuộc từ lâu cũng không hiện ra.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc12#2 — Pañca nīvaraṇāni / Năm Triền Cái

- Trích dẫn: `SN 46.55` — Saṃyutta Nikāya 46.55 · Saṅgāravasutta
- File CST + đoạn: `s0305m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, brāhmaṇa, udapatto saṃsaṭṭho lākhāya vā haliddiyā vā nīliyā vā mañjiṭṭhāya vā. Tattha cakkhumā puriso sakaṃ mukhanimittaṃ paccavekkhamāno yathābhūtaṃ na jāneyya na passeyya. … Seyyathāpi, brāhmaṇa, udapatto agginā santatto pakkuthito usmudakajāto. Tattha cakkhumā puriso sakaṃ mukhanimittaṃ paccavekkhamāno yathābhūtaṃ na jāneyya na passeyya.
```

**Tiếng Việt (diễn ý):**

Ví như soi mặt trong bát nước: tâm tham dục giống nước pha thuốc nhuộm đỏ, vàng, xanh; tâm sân hận giống nước bị lửa đun sôi sục. Người có mắt nhìn vào cũng không thấy đúng gương mặt mình.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc12#3 — Pañca nīvaraṇāni / Năm Triền Cái

- Trích dẫn: `SN 46.55` — Saṃyutta Nikāya 46.55 · Saṅgāravasutta
- File CST + đoạn: `s0305m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, brāhmaṇa, udapatto sevālapaṇakapariyonaddho. Tattha cakkhumā puriso sakaṃ mukhanimittaṃ paccavekkhamāno yathābhūtaṃ na jāneyya na passeyya. … udapatto vāterito calito bhanto ūmijāto. … udapatto āvilo luḷito kalalībhūto andhakāre nikkhitto.
```

**Tiếng Việt (diễn ý):**

Tâm hôn trầm thụy miên giống bát nước phủ đầy rêu; tâm trạo hối giống nước bị gió khuấy động, gợn sóng; tâm hoài nghi giống nước đục ngầu, bùn lầy, đặt trong bóng tối. Trong những bát nước ấy, không ai thấy rõ gương mặt mình.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc13#1 — Satta bojjhaṅgā / Thất Giác Chi

- Trích dẫn: `SN 46.5` — Saṃyutta Nikāya 46.5 · Bhikkhusutta
- File CST + đoạn: `s0305m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Bodhāya saṃvattantīti kho, bhikkhu, tasmā ‘bojjhaṅgā’ti vuccanti. Idha, bhikkhu, satisambojjhaṅgaṃ bhāveti vivekanissitaṃ virāganissitaṃ nirodhanissitaṃ vossaggapariṇāmiṃ…pe… upekkhāsambojjhaṅgaṃ bhāveti vivekanissitaṃ virāganissitaṃ nirodhanissitaṃ vossaggapariṇāmiṃ.
```

**Tiếng Việt (diễn ý):**

Một vị tỳ-khưu hỏi: vì sao gọi là “giác chi”? Đức Phật đáp: vì chúng đưa đến giác ngộ. Bảy giác chi là niệm, trạch pháp, tinh tấn, hỷ, khinh an, định và xả — tu tập nương vào viễn ly, ly tham, đoạn diệt, hướng đến buông bỏ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc13#2 — Satta bojjhaṅgā / Thất Giác Chi

- Trích dẫn: `SN 46.14` — Saṃyutta Nikāya 46.14 · Paṭhamagilānasutta
- File CST + đoạn: `s0305m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Sattime, kassapa, bojjhaṅgā mayā sammadakkhātā bhāvitā bahulīkatā abhiññāya sambodhāya nibbānāya saṃvattanti. Katame satta? … Vuṭṭhahi cāyasmā mahākassapo tamhā ābādhā. Tathāpahīno cāyasmato mahākassapassa so ābādho ahosīti.
```

**Tiếng Việt (diễn ý):**

Đức Phật dạy Tôn giả Mahākassapa: “Bảy giác chi này được Ta khéo giảng; khi được tu tập và làm cho sung mãn, chúng đưa đến thắng trí, giác ngộ, Niết-bàn.” Tôn giả Mahākassapa khỏi bệnh; căn bệnh ấy lắng hẳn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc13#3 — Satta bojjhaṅgā / Thất Giác Chi

- Trích dẫn: `MN 118` — Majjhima Nikāya 118 · Ānāpānassatisutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ānāpānassati, bhikkhave, bhāvitā bahulīkatā cattāro satipaṭṭhāne paripūreti. Cattāro satipaṭṭhānā bhāvitā bahulīkatā satta bojjhaṅge paripūrenti. Satta bojjhaṅgā bhāvitā bahulīkatā vijjāvimuttiṃ paripūrenti.
```

**Tiếng Việt (diễn ý):**

Niệm hơi thở vào ra được tu tập thì làm viên mãn bốn niệm xứ; bốn niệm xứ được tu tập thì làm viên mãn bảy giác chi; bảy giác chi được tu tập thì làm viên mãn minh và giải thoát.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc14#1 — Dasa pāramī / Mười Ba-la-mật

- Trích dẫn: `Bv 2` — Buddhavaṃsa 2, kệ 116, 161, 165 (CST) · Sumedhapatthanākathā
- File CST + đoạn: `s0511m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Vicinanto tadā dakkhiṃ, paṭhamaṃ dānapāramiṃ; Pubbakehi mahesīhi, anuciṇṇaṃ mahāpathaṃ. … Vicinanto tadā dakkhiṃ, dasamaṃ upekkhāpāramiṃ; Pubbakehi mahesīhi, āsevitanisevitaṃ. … Ettakāyeva te loke, ye dhammā bodhipācanā; Tatuddhaṃ natthi aññatra, daḷhaṃ tattha patiṭṭhaha.
```

**Tiếng Việt (diễn ý):**

Ẩn sĩ Sumedha tìm xét những pháp làm nên một vị Phật và thấy lần lượt mười pháp: bố thí, trì giới, xuất ly, trí tuệ, tinh tấn, nhẫn nại, chân thật, quyết định, tâm từ và tâm xả. Chỉ chừng ấy pháp làm chín muồi giác ngộ, ngoài những pháp ấy không có pháp nào khác; hãy vững trú nơi đó.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc14#2 — Dasa pāramī / Mười Ba-la-mật

- Trích dẫn: `Bv 2` — Buddhavaṃsa 2, kệ 118–119 (CST) · Sumedhapatthanākathā
- File CST + đoạn: `s0511m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yathāpi kumbho sampuṇṇo, yassa kassaci adho kato; Vamate vudakaṃ nissesaṃ, na tattha parirakkhati. Tatheva yācake disvā, hīnamukkaṭṭhamajjhime; Dadāhi dānaṃ nissesaṃ, kumbho viya adho kato.
```

**Tiếng Việt (diễn ý):**

Ba-la-mật bố thí: như chiếc bình đầy nước bị úp xuống, nước chảy ra hết không giữ lại chút nào; cũng vậy, thấy người cầu xin — dù thấp, cao hay bậc trung — hãy cho trọn vẹn như chiếc bình úp.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dc14#3 — Dasa pāramī / Mười Ba-la-mật

- Trích dẫn: `Bv 2` — Buddhavaṃsa 2, kệ 163–164 (CST) · Sumedhapatthanākathā
- File CST + đoạn: `s0511m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yathāpi pathavī nāma, nikkhittaṃ asuciṃ suciṃ; Upekkhati ubhopete, kopānunayavajjitā. Tatheva tvaṃ sukhadukkhe, tulābhūto sadā bhava; Upekkhāpāramitaṃ gantvā, sambodhiṃ pāpuṇissasi.
```

**Tiếng Việt (diễn ý):**

Ba-la-mật xả: như mặt đất nhận cả vật sạch lẫn vật dơ mà vẫn bình thản, không giận, không thương; cũng vậy, trước vui và khổ hãy luôn như cán cân thăng bằng — đi trọn ba-la-mật xả thì sẽ đạt giác ngộ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn2#1 — Sabbāsava Sutta / Kinh Tất Cả Lậu Hoặc

- Trích dẫn: `MN 2` — Majjhima Nikāya 2 · Sabbāsavasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Jānato ahaṃ, bhikkhave, passato āsavānaṃ khayaṃ vadāmi, no ajānato no apassato. Kiñca, bhikkhave, jānato kiñca passato āsavānaṃ khayaṃ vadāmi? Yoniso ca manasikāraṃ ayoniso ca manasikāraṃ. Ayoniso, bhikkhave, manasikaroto anuppannā ceva āsavā uppajjanti, uppannā ca āsavā pavaḍḍhanti; yoniso ca kho, bhikkhave, manasikaroto anuppannā ceva āsavā na uppajjanti, uppannā ca āsavā pahīyanti.
```

**Tiếng Việt (diễn ý):**

Đức Phật dạy: Ta nói sự đoạn tận các lậu hoặc là cho người biết và thấy, không phải cho người không biết, không thấy. Biết và thấy điều gì? Tác ý như lý và tác ý không như lý: tác ý không như lý thì lậu hoặc chưa sinh sẽ sinh, đã sinh thì tăng trưởng; tác ý như lý thì lậu hoặc chưa sinh không sinh, đã sinh thì được đoạn trừ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn2#2 — Sabbāsava Sutta / Kinh Tất Cả Lậu Hoặc

- Trích dẫn: `MN 2` — Majjhima Nikāya 2 · Sabbāsavasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `self_checked`
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Atthi, bhikkhave, āsavā dassanā pahātabbā, atthi āsavā saṃvarā pahātabbā, atthi āsavā paṭisevanā pahātabbā, atthi āsavā adhivāsanā pahātabbā, atthi āsavā parivajjanā pahātabbā, atthi āsavā vinodanā pahātabbā, atthi āsavā bhāvanā pahātabbā.
```

**Tiếng Việt (diễn ý):**

Có bảy cách đoạn trừ lậu hoặc: có lậu hoặc đoạn trừ nhờ thấy, nhờ phòng hộ, nhờ thọ dụng, nhờ kham nhẫn, nhờ tránh xa, nhờ trừ diệt và nhờ tu tập.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn2#3 — Sabbāsava Sutta / Kinh Tất Cả Lậu Hoặc

- Trích dẫn: `MN 2` — Majjhima Nikāya 2 · Sabbāsavasutta
- File CST + đoạn: `s0201m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Paṭisaṅkhā yoniso cīvaraṃ paṭisevati – ‘yāvadeva sītassa paṭighātāya, uṇhassa paṭighātāya, ḍaṃsamakasavātātapasarīṃsapasamphassānaṃ paṭighātāya, yāvadeva hirikopīnappaṭicchādanatthaṃ’. … Paṭisaṅkhā yoniso piṇḍapātaṃ paṭisevati – ‘neva davāya, na madāya, na maṇḍanāya, na vibhūsanāya, yāvadeva imassa kāyassa ṭhitiyā yāpanāya, vihiṃsūparatiyā, brahmacariyānuggahāya…’
```

**Tiếng Việt (diễn ý):**

Đoạn trừ nhờ thọ dụng: vị tỳ-khưu suy xét kỹ rồi mới dùng y phục — chỉ để ngăn lạnh, ngăn nóng, ngăn ruồi muỗi, gió nắng, rắn rết, và che thân cho khỏi hổ thẹn; suy xét kỹ rồi mới dùng đồ ăn — không để vui đùa, không để say mê, không để làm đẹp, chỉ để thân này được duy trì, chấm dứt khổ sở và hỗ trợ đời sống phạm hạnh.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn7#1 — Vatthūpama Sutta / Kinh Ví Dụ Tấm Vải

- Trích dẫn: `MN 7` — Majjhima Nikāya 7 · Vatthasutta
- File CST + đoạn: `s0201m · 2/2 đoạn`
- Trạng thái QA: `self_checked`
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, bhikkhave, vatthaṃ saṃkiliṭṭhaṃ malaggahitaṃ; tamenaṃ rajako yasmiṃ yasmiṃ raṅgajāte upasaṃhareyya – yadi nīlakāya yadi pītakāya yadi lohitakāya yadi mañjiṭṭhakāya durattavaṇṇamevassa aparisuddhavaṇṇamevassa. Taṃ kissa hetu? Aparisuddhattā, bhikkhave, vatthassa. Evameva kho, bhikkhave, citte saṃkiliṭṭhe, duggati pāṭikaṅkhā. … Evameva kho, bhikkhave, citte asaṃkiliṭṭhe, sugati pāṭikaṅkhā.
```

**Tiếng Việt (diễn ý):**

Tấm vải dơ bẩn, dù thợ nhuộm nhúng vào màu xanh, vàng, đỏ hay hồng, màu vẫn xấu, không trong — vì vải không sạch. Cũng vậy, khi tâm bị ô nhiễm, cõi ác có thể chờ đợi; khi tâm không ô nhiễm, cõi thiện có thể chờ đợi.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn7#2 — Vatthūpama Sutta / Kinh Ví Dụ Tấm Vải

- Trích dẫn: `MN 7` — Majjhima Nikāya 7 · Vatthasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Abhijjhāvisamalobho cittassa upakkileso, byāpādo cittassa upakkileso, kodho cittassa upakkileso, upanāho cittassa upakkileso, makkho cittassa upakkileso, paḷāso cittassa upakkileso, issā cittassa upakkileso, macchariyaṃ cittassa upakkileso, māyā cittassa upakkileso, sāṭheyyaṃ cittassa upakkileso, thambho cittassa upakkileso, sārambho cittassa upakkileso, māno cittassa upakkileso, atimāno cittassa upakkileso, mado cittassa upakkileso, pamādo cittassa upakkileso.
```

**Tiếng Việt (diễn ý):**

Mười sáu cấu uế của tâm: tham lam bất chính, sân hận, phẫn nộ, oán hận, giả dối che giấu, ganh đua, tật đố, xan tham, man trá, lừa gạt, ngoan cố, cạnh tranh, mạn, quá mạn, kiêu, phóng dật.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn7#3 — Vatthūpama Sutta / Kinh Ví Dụ Tấm Vải

- Trích dẫn: `MN 7` — Majjhima Nikāya 7 · Vatthasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Idheva sināhi brāhmaṇa, sabbabhūtesu karohi khemataṃ. Sace musā na bhaṇasi, sace pāṇaṃ na hiṃsasi; Sace adinnaṃ nādiyasi, saddahāno amaccharī; Kiṃ kāhasi gayaṃ gantvā, udapānopi te gayā”ti.
```

**Tiếng Việt (diễn ý):**

Đức Phật dạy: hãy tắm ngay tại đây — hãy đem an ổn đến cho mọi loài. Nếu không nói dối, không hại sinh mạng, không lấy của không cho, có niềm tin và không keo kiệt, thì đi đến Gayā làm gì? Giếng nước nhà ngươi cũng là Gayā.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn9#1 — Sammādiṭṭhi Sutta / Kinh Chánh Tri Kiến

- Trích dẫn: `MN 9` — Majjhima Nikāya 9 · Sammādiṭṭhisutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yato kho, āvuso, ariyasāvako akusalañca pajānāti, akusalamūlañca pajānāti, kusalañca pajānāti, kusalamūlañca pajānāti – ettāvatāpi kho, āvuso, ariyasāvako sammādiṭṭhi hoti, ujugatāssa diṭṭhi, dhamme aveccappasādena samannāgato, āgato imaṃ saddhammaṃ.
```

**Tiếng Việt (diễn ý):**

Tôn giả Sāriputta giảng: khi vị Thánh đệ tử biết rõ bất thiện và gốc rễ của bất thiện, biết rõ thiện và gốc rễ của thiện — đến mức ấy là có chánh kiến, tri kiến ngay thẳng, có niềm tin bất động nơi Pháp, đã đến với diệu pháp này.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn9#2 — Sammādiṭṭhi Sutta / Kinh Chánh Tri Kiến

- Trích dẫn: `MN 9` — Majjhima Nikāya 9 · Sammādiṭṭhisutta
- File CST + đoạn: `s0201m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katamañcāvuso, akusalamūlaṃ? Lobho akusalamūlaṃ, doso akusalamūlaṃ, moho akusalamūlaṃ – idaṃ vuccatāvuso, akusalamūlaṃ. … Katamañcāvuso, kusalamūlaṃ? Alobho kusalamūlaṃ, adoso kusalamūlaṃ, amoho kusalamūlaṃ – idaṃ vuccatāvuso, kusalamūlaṃ.
```

**Tiếng Việt (diễn ý):**

Gốc rễ của bất thiện là tham, sân, si. Gốc rễ của thiện là không tham, không sân, không si.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn9#3 — Sammādiṭṭhi Sutta / Kinh Chánh Tri Kiến

- Trích dẫn: `MN 9` — Majjhima Nikāya 9 · Sammādiṭṭhisutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Cattārome, āvuso, āhārā bhūtānaṃ vā sattānaṃ ṭhitiyā, sambhavesīnaṃ vā anuggahāya. Katame cattāro? Kabaḷīkāro āhāro oḷāriko vā sukhumo vā, phasso dutiyo, manosañcetanā tatiyā, viññāṇaṃ catutthaṃ. Taṇhāsamudayā āhārasamudayo, taṇhānirodhā āhāranirodho, ayameva ariyo aṭṭhaṅgiko maggo āhāranirodhagāminī paṭipadā.
```

**Tiếng Việt (diễn ý):**

Có bốn loại thức ăn giúp duy trì các chúng sinh đã sinh và nâng đỡ các chúng sinh đang tìm chỗ sinh: đoàn thực (thức ăn vật chất) thô hay tế, xúc thực, tư niệm thực (ý chí) và thức thực. Thức ăn sinh khởi do ái sinh khởi, diệt do ái diệt; con đường đưa đến sự diệt của thức ăn là Bát Thánh Đạo.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn10#1 — Satipaṭṭhāna Sutta / Kinh Niệm Xứ

- Trích dẫn: `MN 10` — Majjhima Nikāya 10 · Satipaṭṭhānasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ekāyano ayaṃ, bhikkhave, maggo sattānaṃ visuddhiyā, sokaparidevānaṃ samatikkamāya, dukkhadomanassānaṃ atthaṅgamāya, ñāyassa adhigamāya, nibbānassa sacchikiriyāya, yadidaṃ cattāro satipaṭṭhānā.
```

**Tiếng Việt (diễn ý):**

Này các tỳ-khưu, đây là con đường độc nhất đưa đến sự thanh tịnh cho chúng sinh, vượt qua sầu bi, diệt trừ khổ ưu, thành tựu chánh đạo, chứng ngộ Niết-bàn — đó là bốn niệm xứ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn10#2 — Satipaṭṭhāna Sutta / Kinh Niệm Xứ

- Trích dẫn: `MN 10` — Majjhima Nikāya 10 · Satipaṭṭhānasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katame cattāro? Idha, bhikkhave, bhikkhu kāye kāyānupassī viharati ātāpī sampajāno satimā, vineyya loke abhijjhādomanassaṃ; vedanāsu vedanānupassī viharati ātāpī sampajāno satimā, vineyya loke abhijjhādomanassaṃ; citte cittānupassī viharati ātāpī sampajāno satimā, vineyya loke abhijjhādomanassaṃ; dhammesu dhammānupassī viharati ātāpī sampajāno satimā, vineyya loke abhijjhādomanassaṃ.
```

**Tiếng Việt (diễn ý):**

Bốn niệm xứ: vị tỳ-khưu sống quán thân trên thân, quán thọ trên các thọ, quán tâm trên tâm, quán pháp trên các pháp — nhiệt tâm, tỉnh giác, chánh niệm, chế ngự tham ưu ở đời.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn10#3 — Satipaṭṭhāna Sutta / Kinh Niệm Xứ

- Trích dẫn: `MN 10` — Majjhima Nikāya 10 · Satipaṭṭhānasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Gacchanto vā ‘gacchāmī’ti pajānāti, ṭhito vā ‘ṭhitomhī’ti pajānāti, nisinno vā ‘nisinnomhī’ti pajānāti, sayāno vā ‘sayānomhī’ti pajānāti. Yathā yathā vā panassa kāyo paṇihito hoti tathā tathā naṃ pajānāti.
```

**Tiếng Việt (diễn ý):**

Khi đi, biết rõ “tôi đang đi”; khi đứng, biết rõ “tôi đang đứng”; khi ngồi, biết rõ “tôi đang ngồi”; khi nằm, biết rõ “tôi đang nằm”. Thân ở tư thế nào thì biết rõ thân ở tư thế ấy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn18#1 — Madhupiṇḍika Sutta / Kinh Mật Hoàn

- Trích dẫn: `MN 18` — Majjhima Nikāya 18 · Madhupiṇḍikasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yathāvādī kho, āvuso, sadevake loke samārake sabrahmake sassamaṇabrāhmaṇiyā pajāya sadevamanussāya na kenaci loke viggayha tiṭṭhati, yathā ca pana kāmehi visaṃyuttaṃ viharantaṃ taṃ brāhmaṇaṃ akathaṃkathiṃ chinnakukkuccaṃ bhavābhave vītataṇhaṃ saññā nānusenti – evaṃvādī kho ahaṃ, āvuso, evamakkhāyī.
```

**Tiếng Việt (diễn ý):**

Daṇḍapāṇi hỏi Đức Phật chủ trương gì. Ngài đáp: chủ trương của Ta là không tranh cãi với bất cứ ai ở đời — dù là chư thiên, Ma vương, Phạm thiên, sa-môn, bà-la-môn hay người đời — và các tưởng không còn ám ảnh vị bà-la-môn đã lìa dục, hết nghi, dứt hối hận, không còn khát ái đối với hữu và phi hữu.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn18#2 — Madhupiṇḍika Sutta / Kinh Mật Hoàn

- Trích dẫn: `MN 18` — Majjhima Nikāya 18 · Madhupiṇḍikasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Cakkhuñcāvuso, paṭicca rūpe ca uppajjati cakkhuviññāṇaṃ, tiṇṇaṃ saṅgati phasso, phassapaccayā vedanā, yaṃ vedeti taṃ sañjānāti, yaṃ sañjānāti taṃ vitakketi, yaṃ vitakketi taṃ papañceti, yaṃ papañceti tatonidānaṃ purisaṃ papañcasaññāsaṅkhā samudācaranti atītānāgatapaccuppannesu cakkhuviññeyyesu rūpesu.
```

**Tiếng Việt (diễn ý):**

Tôn giả Mahākaccāna giảng: do mắt và sắc mà nhãn thức sinh; ba cái gặp nhau là xúc; do xúc có thọ; điều gì cảm thọ thì tưởng tri; điều gì tưởng tri thì suy tầm; điều gì suy tầm thì hý luận; từ hý luận, các tưởng và danh mục hý luận chi phối con người đối với các sắc quá khứ, vị lai, hiện tại.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn18#3 — Madhupiṇḍika Sutta / Kinh Mật Hoàn

- Trích dẫn: `MN 18` — Majjhima Nikāya 18 · Madhupiṇḍikasutta
- File CST + đoạn: `s0201m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, bhante, puriso jighacchādubbalyapareto madhupiṇḍikaṃ adhigaccheyya, so yato yato sāyeyya, labhetheva sādurasaṃ asecanakaṃ. Evameva kho, bhante, cetaso bhikkhu dabbajātiko, yato yato imassa dhammapariyāyassa paññāya atthaṃ upaparikkheyya, labhetheva attamanataṃ, labhetheva cetaso pasādaṃ. … “Tasmātiha tvaṃ, ānanda, imaṃ dhammapariyāyaṃ madhupiṇḍikapariyāyo tveva naṃ dhārehī”ti.
```

**Tiếng Việt (diễn ý):**

Tôn giả Ānanda ví: như người đói lả gặp được viên bánh mật, ăn chỗ nào cũng thấy ngọt ngon; cũng vậy, vị tỳ-khưu, ở chỗ nào khảo sát nghĩa của bài pháp này bằng trí tuệ, chỗ ấy cũng được hoan hỷ, tâm tịnh tín. Đức Phật dạy: hãy gọi bài pháp này là “Pháp môn Viên bánh mật”.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn21#1 — Kakacūpama Sutta / Kinh Ví Dụ Cái Cưa

- Trích dẫn: `MN 21` — Majjhima Nikāya 21 · Kakacūpamasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ubhatodaṇḍakena cepi, bhikkhave, kakacena corā ocarakā aṅgamaṅgāni okanteyyuṃ, tatrāpi yo mano padūseyya, na me so tena sāsanakaro.
```

**Tiếng Việt (diễn ý):**

Dù bọn cướp hèn hạ dùng cưa hai đầu cưa từng chi phần thân thể, ai khởi tâm sân hận với chúng thì người ấy không làm theo lời dạy của Ta.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn21#2 — Kakacūpama Sutta / Kinh Ví Dụ Cái Cưa

- Trích dẫn: `MN 21` — Majjhima Nikāya 21 · Kakacūpamasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Pañcime, bhikkhave, vacanapathā yehi vo pare vadamānā vadeyyuṃ – kālena vā akālena vā; bhūtena vā abhūtena vā; saṇhena vā pharusena vā; atthasaṃhitena vā anatthasaṃhitena vā; mettacittā vā dosantarā vā.
```

**Tiếng Việt (diễn ý):**

Người khác có thể nói với ta theo năm cách: đúng lúc hay không đúng lúc; đúng sự thật hay không đúng sự thật; dịu dàng hay thô ác; có lợi ích hay không lợi ích; với tâm từ hay với tâm sân.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn21#3 — Kakacūpama Sutta / Kinh Ví Dụ Cái Cưa

- Trích dẫn: `MN 21` — Majjhima Nikāya 21 · Kakacūpamasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Tatrāpi vo, bhikkhave, evaṃ sikkhitabbaṃ – ‘na ceva no cittaṃ vipariṇataṃ bhavissati, na ca pāpikaṃ vācaṃ nicchāressāma, hitānukampī ca viharissāma mettacittā, na dosantarā. Tañca puggalaṃ mettāsahagatena cetasā pharitvā viharissāma, tadārammaṇañca sabbāvantaṃ lokaṃ mettāsahagatena cittena vipulena mahaggatena appamāṇena averena abyābajjhena pharitvā viharissāmā’ti.
```

**Tiếng Việt (diễn ý):**

Ngay trong trường hợp ấy, này các tỳ-khưu, hãy học tập như sau: “Tâm ta sẽ không bị sân hận làm biến đổi; ta sẽ không thốt lời ác, sẽ sống thương xót vì lợi ích, với tâm từ, không sân hận. Ta sẽ trải tâm từ đến người ấy, rồi từ đó đến khắp thế gian, với tâm rộng lớn, cao thượng, vô lượng, không oán, không hại.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn22#1 — Alagaddūpama Sutta / Kinh Ví Dụ Con Rắn

- Trích dẫn: `MN 22` — Majjhima Nikāya 22 · Alagaddūpamasutta
- File CST + đoạn: `s0201m · 4/4 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, bhikkhave, puriso alagaddatthiko alagaddagavesī alagaddapariyesanaṃ caramāno. So passeyya mahantaṃ alagaddaṃ. Tamenaṃ bhoge vā naṅguṭṭhe vā gaṇheyya. Tassa so alagaddo paṭiparivattitvā hatthe vā bāhāya vā aññatarasmiṃ vā aṅgapaccaṅge ḍaṃseyya. So tatonidānaṃ maraṇaṃ vā nigaccheyya maraṇamattaṃ vā dukkhaṃ. Taṃ kissa hetu? Duggahitattā, bhikkhave, alagaddassa. … Evameva kho, bhikkhave, idhekacce moghapurisā dhammaṃ pariyāpuṇanti – suttaṃ … vedallaṃ. Te taṃ dhammaṃ pariyāpuṇitvā tesaṃ dhammānaṃ paññāya atthaṃ na upaparikkhanti. Tesaṃ te dhammā paññāya atthaṃ anupaparikkhataṃ na nijjhānaṃ khamanti. Te upārambhānisaṃsā ceva dhammaṃ pariyāpuṇanti itivādappamokkhānisaṃsā ca. … Tesaṃ te dhammā duggahitā dīgharattaṃ ahitāya dukkhāya saṃvattanti.
```

**Tiếng Việt (diễn ý):**

Người đi bắt rắn nước mà nắm vào thân hay đuôi rắn, rắn quay lại cắn, có thể chết hay đau gần chết — vì nắm sai cách. Cũng vậy, có người học Pháp nhưng không dùng trí tuệ quán xét ý nghĩa, học để chỉ trích người khác, để tranh luận; Pháp nắm sai như vậy đem lại tổn hại lâu dài.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn22#2 — Alagaddūpama Sutta / Kinh Ví Dụ Con Rắn

- Trích dẫn: `MN 22` — Majjhima Nikāya 22 · Alagaddūpamasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Evameva kho, bhikkhave, kullūpamo mayā dhammo desito nittharaṇatthāya, no gahaṇatthāya. Kullūpamaṃ vo, bhikkhave, dhammaṃ desitaṃ, ājānantehi dhammāpi vo pahātabbā pageva adhammā.
```

**Tiếng Việt (diễn ý):**

Ví dụ chiếc bè: Ta dạy Pháp như chiếc bè, để vượt qua, không phải để nắm giữ. Hiểu được ví dụ chiếc bè, các thầy phải buông bỏ cả các pháp, huống nữa là phi pháp.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn22#3 — Alagaddūpama Sutta / Kinh Ví Dụ Con Rắn

- Trích dẫn: `MN 22` — Majjhima Nikāya 22 · Alagaddūpamasutta
- File CST + đoạn: `s0201m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Tasmātiha, bhikkhave, yaṃ na tumhākaṃ taṃ pajahatha; taṃ vo pahīnaṃ dīgharattaṃ hitāya sukhāya bhavissati. Kiñca, bhikkhave, na tumhākaṃ? Rūpaṃ, bhikkhave, na tumhākaṃ, taṃ pajahatha; … Viññāṇaṃ, bhikkhave, na tumhākaṃ, taṃ pajahatha; taṃ vo pahīnaṃ dīgharattaṃ hitāya sukhāya bhavissati.
```

**Tiếng Việt (diễn ý):**

Cái gì không phải của các thầy, hãy từ bỏ; từ bỏ thì được lợi ích, an lạc lâu dài. Cái gì không phải của các thầy? Sắc không phải của các thầy, hãy từ bỏ. Thọ, tưởng, hành, thức không phải của các thầy, hãy từ bỏ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn26#1 — Ariyapariyesanā Sutta (Pāsarāsi) / Kinh Thánh Cầu

- Trích dẫn: `MN 26` — Majjhima Nikāya 26 · Pāsarāsisutta (Ariyapariyesanā)
- File CST + đoạn: `s0201m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Dvemā, bhikkhave, pariyesanā – ariyā ca pariyesanā, anariyā ca pariyesanā. … Katamā ca, bhikkhave, anariyā pariyesanā? Idha, bhikkhave, ekacco attanā jātidhammo samāno jātidhammaṃyeva pariyesati, attanā jarādhammo samāno jarādhammaṃyeva pariyesati, attanā byādhidhammo samāno byādhidhammaṃyeva pariyesati, attanā maraṇadhammo samāno maraṇadhammaṃyeva pariyesati … Katamā ca, bhikkhave, ariyā pariyesanā? Idha, bhikkhave, ekacco attanā jātidhammo samāno jātidhamme ādīnavaṃ viditvā ajātaṃ anuttaraṃ yogakkhemaṃ nibbānaṃ pariyesati, attanā jarādhammo samāno jarādhamme ādīnavaṃ viditvā ajaraṃ anuttaraṃ yogakkhemaṃ nibbānaṃ pariyesati, attanā byādhidhammo samāno byādhidhamme ādīnavaṃ viditvā abyādhiṃ anuttaraṃ yogakkhemaṃ nibbānaṃ pariyesati, attanā maraṇadhammo samāno maraṇadhamme ādīnavaṃ viditvā amataṃ anuttaraṃ yogakkhemaṃ nibbānaṃ pariyesati …
```

**Tiếng Việt (diễn ý):**

Có hai sự tìm cầu: tìm cầu cao thượng và tìm cầu không cao thượng. Không cao thượng: tự mình bị sinh, già, bệnh, chết chi phối lại đi tìm cầu những gì cũng bị sinh, già, bệnh, chết chi phối. Cao thượng: thấy rõ nguy hiểm ấy rồi tìm cầu Niết-bàn — vô sinh, vô lão, vô bệnh, bất tử, an ổn tối thượng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn26#2 — Ariyapariyesanā Sutta (Pāsarāsi) / Kinh Thánh Cầu

- Trích dẫn: `MN 26` — Majjhima Nikāya 26 · Pāsarāsisutta (Ariyapariyesanā)
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Adhigato kho myāyaṃ dhammo gambhīro duddaso duranubodho santo paṇīto atakkāvacaro nipuṇo paṇḍitavedanīyo. Ālayarāmā kho panāyaṃ pajā ālayaratā ālayasammuditā.
```

**Tiếng Việt (diễn ý):**

Sau khi giác ngộ, Đức Phật suy nghĩ: Pháp Ta chứng được thật sâu xa, khó thấy, khó hiểu, tịch tịnh, cao thượng, vượt ngoài lý luận, vi diệu, chỉ người trí mới hiểu được; còn chúng sinh thì ưa thích chỗ bám víu, đắm say chỗ bám víu, hoan hỷ trong chỗ bám víu.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn26#3 — Ariyapariyesanā Sutta (Pāsarāsi) / Kinh Thánh Cầu

- Trích dẫn: `MN 26` — Majjhima Nikāya 26 · Pāsarāsisutta (Ariyapariyesanā)
- File CST + đoạn: `s0201m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
‘Desetu, bhante, bhagavā dhammaṃ, desetu sugato dhammaṃ. Santi sattā apparajakkhajātikā, assavanatā dhammassa parihāyanti. Bhavissanti dhammassa aññātāro’ti. … ‘Apārutā tesaṃ amatassa dvārā, Ye sotavanto pamuñcantu saddhaṃ; Vihiṃsasaññī paguṇaṃ na bhāsiṃ, Dhammaṃ paṇītaṃ manujesu brahme’ti.
```

**Tiếng Việt (diễn ý):**

Phạm thiên Sahampati thỉnh cầu: “Xin Thế Tôn thuyết Pháp, xin Thiện Thệ thuyết Pháp. Có những chúng sinh ít bụi trong mắt; nếu không được nghe Pháp, họ sẽ thối thất; sẽ có người hiểu được Pháp.” Đức Phật đáp: “Cửa bất tử đã mở cho những ai có tai; hãy khởi lòng tin. Nghĩ rằng việc thuyết Pháp sẽ gây phiền toái, Ta đã không nói Pháp vi diệu này giữa loài người, này Phạm thiên.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn28#1 — Mahāhatthipadopama Sutta / Đại Kinh Ví Dụ Dấu Chân Voi

- Trích dẫn: `MN 28` — Majjhima Nikāya 28 · Mahāhatthipadopamasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, āvuso, yāni kānici jaṅgalānaṃ pāṇānaṃ padajātāni sabbāni tāni hatthipade samodhānaṃ gacchanti, hatthipadaṃ tesaṃ aggamakkhāyati yadidaṃ mahantattena; evameva kho, āvuso, ye keci kusalā dhammā sabbete catūsu ariyasaccesu saṅgahaṃ gacchanti.
```

**Tiếng Việt (diễn ý):**

Tôn giả Sāriputta giảng: dấu chân của mọi loài thú đi trên đất đều nằm gọn trong dấu chân voi, vì dấu chân voi lớn nhất. Cũng vậy, tất cả các thiện pháp đều được gồm trong Bốn Thánh đế.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn28#2 — Mahāhatthipadopama Sutta / Đại Kinh Ví Dụ Dấu Chân Voi

- Trích dẫn: `MN 28` — Majjhima Nikāya 28 · Mahāhatthipadopamasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yā ceva kho pana ajjhattikā pathavīdhātu, yā ca bāhirā pathavīdhātu, pathavīdhāturevesā. ‘Taṃ netaṃ mama, nesohamasmi, na meso attā’ti – evametaṃ yathābhūtaṃ sammappaññāya daṭṭhabbaṃ. Evametaṃ yathābhūtaṃ sammappaññāya disvā pathavīdhātuyā nibbindati, pathavīdhātuyā cittaṃ virājeti.
```

**Tiếng Việt (diễn ý):**

Địa đại bên trong thân và địa đại bên ngoài đều chỉ là địa đại. Cần thấy như thật bằng chánh trí: ‘Cái này không phải của tôi, cái này không phải là tôi, cái này không phải tự ngã của tôi.’ Thấy vậy thì nhàm chán địa đại, tâm lìa tham đối với địa đại.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn28#3 — Mahāhatthipadopama Sutta / Đại Kinh Ví Dụ Dấu Chân Voi

- Trích dẫn: `MN 28` — Majjhima Nikāya 28 · Mahāhatthipadopamasutta
- File CST + đoạn: `s0201m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Vuttaṃ kho panetaṃ bhagavatā – ‘yo paṭiccasamuppādaṃ passati so dhammaṃ passati; yo dhammaṃ passati so paṭiccasamuppādaṃ passatī’ti. Paṭiccasamuppannā kho panime yadidaṃ pañcupādānakkhandhā.
```

**Tiếng Việt (diễn ý):**

Tôn giả Sāriputta dẫn lời Thế Tôn: ‘Ai thấy duyên khởi là thấy Pháp; ai thấy Pháp là thấy duyên khởi.’ Năm thủ uẩn này là do duyên mà sinh.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn61#1 — Ambalaṭṭhikarāhulovāda Sutta / Kinh Giáo Giới La-hầu-la ở Rừng Am-bà-la

- Trích dẫn: `MN 61` — Majjhima Nikāya 61 · Ambalaṭṭhikarāhulovādasutta
- File CST + đoạn: `s0202m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Passasi no tvaṃ, rāhula, imaṃ parittaṃ udakāvasesaṃ udakādhāne ṭhapita”nti? “Evaṃ, bhante”. “Evaṃ parittakaṃ kho, rāhula, tesaṃ sāmaññaṃ yesaṃ natthi sampajānamusāvāde lajjā”ti. … “Evaṃ chaḍḍitaṃ kho, rāhula, tesaṃ sāmaññaṃ yesaṃ natthi sampajānamusāvāde lajjā”ti.
```

**Tiếng Việt (diễn ý):**

Đức Phật chỉ chút nước còn lại trong chậu và dạy La-hầu-la: đời sống sa-môn của người cố ý nói dối mà không biết hổ thẹn cũng ít ỏi như vậy. Rồi Ngài đổ nước đi: đời sa-môn của người ấy cũng bị đổ bỏ như vậy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn61#2 — Ambalaṭṭhikarāhulovāda Sutta / Kinh Giáo Giới La-hầu-la ở Rừng Am-bà-la

- Trích dẫn: `MN 61` — Majjhima Nikāya 61 · Ambalaṭṭhikarāhulovādasutta
- File CST + đoạn: `s0202m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Evameva kho, rāhula, yassa kassaci sampajānamusāvāde natthi lajjā, nāhaṃ tassa kiñci pāpaṃ akaraṇīyanti vadāmi. Tasmātiha te, rāhula, ‘hassāpi na musā bhaṇissāmī’ti – evañhi te, rāhula, sikkhitabbaṃ.
```

**Tiếng Việt (diễn ý):**

Ai cố ý nói dối mà không biết hổ thẹn, Ta nói không có việc ác nào người ấy không làm. Vì vậy, này La-hầu-la, hãy tập như sau: “Dù nói đùa, ta cũng không nói dối.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn61#3 — Ambalaṭṭhikarāhulovāda Sutta / Kinh Giáo Giới La-hầu-la ở Rừng Am-bà-la

- Trích dẫn: `MN 61` — Majjhima Nikāya 61 · Ambalaṭṭhikarāhulovādasutta
- File CST + đoạn: `s0202m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Taṃ kiṃ maññasi, rāhula, kimatthiyo ādāso”ti? “Paccavekkhaṇattho, bhante”ti. “Evameva kho, rāhula, paccavekkhitvā paccavekkhitvā kāyena kammaṃ kattabbaṃ, paccavekkhitvā paccavekkhitvā vācāya kammaṃ kattabbaṃ, paccavekkhitvā paccavekkhitvā manasā kammaṃ kattabbaṃ. … ‘yaṃ nu kho ahaṃ idaṃ kāyena kammaṃ kattukāmo idaṃ me kāyakammaṃ attabyābādhāyapi saṃvatteyya, parabyābādhāyapi saṃvatteyya, ubhayabyābādhāyapi saṃvatteyya – akusalaṃ idaṃ kāyakammaṃ dukkhudrayaṃ dukkhavipāka’nti?
```

**Tiếng Việt (diễn ý):**

Gương soi dùng để làm gì? — Để soi lại. Cũng vậy, hãy soi xét đi soi xét lại rồi mới làm việc bằng thân, bằng lời, bằng ý: việc này có làm hại mình, hại người, hại cả hai không?

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn63#1 — Cūḷamālukya Sutta / Tiểu Kinh Mālunkyāputta

- Trích dẫn: `MN 63` — Majjhima Nikāya 63 · Cūḷamālukyasutta
- File CST + đoạn: `s0202m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, mālukyaputta, puriso sallena viddho assa savisena gāḷhapalepanena. Tassa mittāmaccā ñātisālohitā bhisakkaṃ sallakattaṃ upaṭṭhapeyyuṃ. So evaṃ vadeyya – ‘na tāvāhaṃ imaṃ sallaṃ āharissāmi yāva na taṃ purisaṃ jānāmi yenamhi viddho, khattiyo vā brāhmaṇo vā vesso vā suddo vā’ti; … abyākatameva taṃ, mālukyaputta, tathāgatena assa, atha so puggalo kālaṅkareyya.
```

**Tiếng Việt (diễn ý):**

Ví dụ mũi tên tẩm độc: người bị trúng tên, bà con mời thầy thuốc đến, nhưng người ấy nói: “Tôi chưa cho rút tên ra khi chưa biết ai bắn — giai cấp gì, tên họ gì, cao hay thấp, da màu gì, ở làng nào…” Người ấy sẽ chết trước khi biết được những điều đó.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn63#2 — Cūḷamālukya Sutta / Tiểu Kinh Mālunkyāputta

- Trích dẫn: `MN 63` — Majjhima Nikāya 63 · Cūḷamālukyasutta
- File CST + đoạn: `s0202m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Kasmā cetaṃ, mālukyaputta, mayā abyākataṃ? Na hetaṃ, mālukyaputta, atthasaṃhitaṃ na ādibrahmacariyakaṃ na nibbidāya na virāgāya na nirodhāya na upasamāya na abhiññāya na sambodhāya na nibbānāya saṃvattati. Tasmā taṃ mayā abyākataṃ.
```

**Tiếng Việt (diễn ý):**

Vì sao Ta không trả lời những câu hỏi như thế giới thường còn hay vô thường? Vì chúng không đem lại lợi ích, không phải căn bản của phạm hạnh, không đưa đến nhàm chán, ly tham, đoạn diệt, an tịnh, thắng trí, giác ngộ, Niết-bàn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn63#3 — Cūḷamālukya Sutta / Tiểu Kinh Mālunkyāputta

- Trích dẫn: `MN 63` — Majjhima Nikāya 63 · Cūḷamālukyasutta
- File CST + đoạn: `s0202m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Tasmātiha, mālukyaputta, abyākatañca me abyākatato dhāretha; byākatañca me byākatato dhāretha. … Kiñca, mālukyaputta, mayā byākataṃ? ‘Idaṃ dukkha’nti, mālukyaputta, mayā byākataṃ; ‘ayaṃ dukkhasamudayo’ti – mayā byākataṃ; ‘ayaṃ dukkhanirodho’ti – mayā byākataṃ; ‘ayaṃ dukkhanirodhagāminī paṭipadā’ti – mayā byākataṃ.
```

**Tiếng Việt (diễn ý):**

Vậy hãy ghi nhớ điều Ta không giải đáp là điều không giải đáp, điều Ta đã giải đáp là điều đã giải đáp. Điều Ta đã giải đáp là: đây là khổ, đây là nguyên nhân của khổ, đây là sự diệt khổ, đây là con đường đưa đến diệt khổ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn86#1 — Aṅgulimāla Sutta / Kinh Aṅgulimāla

- Trích dẫn: `MN 86` — Majjhima Nikāya 86 · Aṅgulimālasutta
- File CST + đoạn: `s0202m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Ṭhito ahaṃ aṅgulimāla sabbadā, Sabbesu bhūtesu nidhāya daṇḍaṃ; Tuvañca pāṇesu asaññatosi, Tasmā ṭhitohaṃ tuvamaṭṭhitosī”ti.
```

**Tiếng Việt (diễn ý):**

Aṅgulimāla đuổi theo mà không kịp, gọi Đức Phật dừng lại. Ngài đáp: “Này Aṅgulimāla, Ta luôn dừng lại, đã buông bỏ gậy gộc với mọi loài; còn ngươi không tự chế với chúng sinh — vì vậy Ta đã dừng, ngươi chưa dừng.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn86#2 — Aṅgulimāla Sutta / Kinh Aṅgulimāla

- Trích dẫn: `MN 86` — Majjhima Nikāya 86 · Aṅgulimālasutta
- File CST + đoạn: `s0202m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Yatohaṃ, bhagini, ariyāya jātiyā jāto, nābhijānāmi sañcicca pāṇaṃ jīvitā voropetā, tena saccena sotthi te hotu, sotthi gabbhassā”ti. … Atha khvāssā itthiyā sotthi ahosi, sotthi gabbhassa.
```

**Tiếng Việt (diễn ý):**

Tôn giả Aṅgulimāla nói lời chân thật với người phụ nữ khó sinh: “Thưa chị, từ khi tôi sinh vào dòng Thánh, tôi không nhớ đã cố ý giết hại sinh mạng nào. Do lời chân thật này, mong chị được an lành, thai nhi được an lành.” Người mẹ và đứa bé đều được an lành.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn86#3 — Aṅgulimāla Sutta / Kinh Aṅgulimāla

- Trích dẫn: `MN 86` — Majjhima Nikāya 86 · Aṅgulimālasutta
- File CST + đoạn: `s0202m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
‘Yo pubbeva pamajjitvā, pacchā so nappamajjati; Somaṃ lokaṃ pabhāseti, abbhā muttova candimā. Yassa pāpaṃ kataṃ kammaṃ, kusalena pidhīyati; Somaṃ lokaṃ pabhāseti, abbhā muttova candimā’.
```

**Tiếng Việt (diễn ý):**

Lời cảm hứng của Tôn giả Aṅgulimāla: Ai trước kia buông lung, sau không buông lung nữa, người ấy soi sáng thế gian như trăng thoát khỏi mây. Ai có nghiệp ác đã làm, nay được thiện nghiệp che lấp, người ấy soi sáng thế gian như trăng thoát khỏi mây.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn118#1 — Ānāpānassati Sutta / Kinh Nhập Tức Xuất Tức Niệm

- Trích dẫn: `MN 118` — Majjhima Nikāya 118 · Ānāpānassatisutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Idha, bhikkhave, bhikkhu araññagato vā rukkhamūlagato vā suññāgāragato vā nisīdati pallaṅkaṃ ābhujitvā ujuṃ kāyaṃ paṇidhāya parimukhaṃ satiṃ upaṭṭhapetvā. So satova assasati satova passasati.
```

**Tiếng Việt (diễn ý):**

Vị tỳ-khưu đi vào rừng, đến gốc cây hay chỗ vắng, ngồi kiết-già, giữ thân thẳng, an trú chánh niệm trước mặt. Chánh niệm, vị ấy thở vào; chánh niệm, vị ấy thở ra.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn118#2 — Ānāpānassati Sutta / Kinh Nhập Tức Xuất Tức Niệm

- Trích dẫn: `MN 118` — Majjhima Nikāya 118 · Ānāpānassatisutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Dīghaṃ vā assasanto ‘dīghaṃ assasāmī’ti pajānāti, dīghaṃ vā passasanto ‘dīghaṃ passasāmī’ti pajānāti; rassaṃ vā assasanto ‘rassaṃ assasāmī’ti pajānāti, rassaṃ vā passasanto ‘rassaṃ passasāmī’ti pajānāti; ‘sabbakāyapaṭisaṃvedī assasissāmī’ti sikkhati, ‘sabbakāyapaṭisaṃvedī passasissāmī’ti sikkhati; ‘passambhayaṃ kāyasaṅkhāraṃ assasissāmī’ti sikkhati, ‘passambhayaṃ kāyasaṅkhāraṃ passasissāmī’ti sikkhati.
```

**Tiếng Việt (diễn ý):**

Thở vào dài, biết rõ “tôi thở vào dài”; thở ra dài, biết rõ “tôi thở ra dài”; thở vào ngắn, thở ra ngắn cũng biết rõ như vậy. Vị ấy tập: “Cảm giác toàn thân, tôi thở vào, thở ra”; “An tịnh thân hành, tôi thở vào, thở ra.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn118#3 — Ānāpānassati Sutta / Kinh Nhập Tức Xuất Tức Niệm

- Trích dẫn: `MN 118` — Majjhima Nikāya 118 · Ānāpānassatisutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
‘Aniccānupassī assasissāmī’ti sikkhati, ‘aniccānupassī passasissāmī’ti sikkhati; ‘virāgānupassī assasissāmī’ti sikkhati, ‘virāgānupassī passasissāmī’ti sikkhati; ‘nirodhānupassī assasissāmī’ti sikkhati, ‘nirodhānupassī passasissāmī’ti sikkhati; ‘paṭinissaggānupassī assasissāmī’ti sikkhati, ‘paṭinissaggānupassī passasissāmī’ti sikkhati. Evaṃ bhāvitā kho, bhikkhave, ānāpānassati evaṃ bahulīkatā mahapphalā hoti mahānisaṃsā.
```

**Tiếng Việt (diễn ý):**

Bốn bước sau cùng: vị ấy tập thở vào, thở ra quán vô thường; quán ly tham; quán đoạn diệt; quán từ bỏ. Tu tập như vậy, niệm hơi thở vào ra có quả lớn, lợi ích lớn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn131#1 — Bhaddekaratta Sutta / Kinh Nhất Dạ Hiền Giả

- Trích dẫn: `MN 131` — Majjhima Nikāya 131 · Bhaddekarattasutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Atītaṃ nānvāgameyya, nappaṭikaṅkhe anāgataṃ; Yadatītaṃ pahīnaṃ taṃ, appattañca anāgataṃ.
```

**Tiếng Việt (diễn ý):**

Không truy tìm quá khứ, không ước vọng tương lai. Quá khứ đã qua rồi, tương lai thì chưa đến.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn131#2 — Bhaddekaratta Sutta / Kinh Nhất Dạ Hiền Giả

- Trích dẫn: `MN 131` — Majjhima Nikāya 131 · Bhaddekarattasutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Paccuppannañca yo dhammaṃ, tattha tattha vipassati; Asaṃhīraṃ asaṃkuppaṃ, taṃ vidvā manubrūhaye.
```

**Tiếng Việt (diễn ý):**

Chỉ có pháp hiện tại, ngay tại chỗ này, quán chiếu cho tỏ tường — không lay động, không dao động; biết vậy, người trí hãy tu tập.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn131#3 — Bhaddekaratta Sutta / Kinh Nhất Dạ Hiền Giả

- Trích dẫn: `MN 131` — Majjhima Nikāya 131 · Bhaddekarattasutta
- File CST + đoạn: `s0203m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
‘Ajjeva kiccamātappaṃ, ko jaññā maraṇaṃ suve; Na hi no saṅgaraṃ tena, mahāsenena maccunā. Evaṃ vihāriṃ ātāpiṃ, ahorattamatanditaṃ; Taṃ ve bhaddekarattoti, santo ācikkhate muni’.
```

**Tiếng Việt (diễn ý):**

Hôm nay phải nhiệt tâm, ai biết được ngày mai có chết hay không? Không ai có thể mặc cả với đại quân của thần chết. Ai sống nhiệt tâm như vậy, ngày đêm không mỏi mệt, bậc an tịnh gọi người ấy là “Nhất dạ hiền giả” — người có một đêm hiền thiện.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn135#1 — Cūḷakammavibhaṅga Sutta / Tiểu Kinh Nghiệp Phân Biệt

- Trích dẫn: `MN 135` — Majjhima Nikāya 135 · Cūḷakammavibhaṅgasutta
- File CST + đoạn: `s0203m · 4/4 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Idha, māṇava, ekacco itthī vā puriso vā pāṇātipātī hoti luddo lohitapāṇi hatapahate niviṭṭho adayāpanno pāṇabhūtesu. … sace manussattaṃ āgacchati yattha yattha paccājāyati appāyuko hoti. … pāṇātipātaṃ pahāya pāṇātipātā paṭivirato hoti nihitadaṇḍo nihitasattho, lajjī dayāpanno sabbapāṇabhūtahitānukampī viharati. … sace manussattaṃ āgacchati yattha yattha paccājāyati dīghāyuko hoti.
```

**Tiếng Việt (diễn ý):**

Người sát sinh, tàn bạo, tay vấy máu, không thương xót chúng sinh — nếu tái sinh làm người thì đoản mệnh. Người từ bỏ sát sinh, buông gậy bỏ dao, biết hổ thẹn, thương xót mọi loài — nếu tái sinh làm người thì sống lâu.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn135#2 — Cūḷakammavibhaṅga Sutta / Tiểu Kinh Nghiệp Phân Biệt

- Trích dẫn: `MN 135` — Majjhima Nikāya 135 · Cūḷakammavibhaṅgasutta
- File CST + đoạn: `s0203m · 4/4 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Idha, māṇava, ekacco itthī vā puriso vā kodhano hoti upāyāsabahulo. Appampi vutto samāno abhisajjati kuppati byāpajjati patiṭṭhīyati kopañca dosañca appaccayañca pātukaroti. … sace manussattaṃ āgacchati yattha yattha paccājāyati dubbaṇṇo hoti. … Idha pana, māṇava, ekacco itthī vā puriso vā akkodhano hoti anupāyāsabahulo; bahumpi vutto samāno nābhisajjati na kuppati na byāpajjati na patiṭṭhīyati na kopañca dosañca appaccayañca pātukaroti. … sace manussattaṃ āgacchati yattha yattha paccājāyati pāsādiko hoti.
```

**Tiếng Việt (diễn ý):**

Người hay giận, nhiều phiền não, bị nói chút ít đã bực tức, nổi nóng, sinh oán — nếu tái sinh làm người thì xấu xí. Người không giận, bị nói nhiều cũng không bực tức — nếu tái sinh làm người thì đẹp đẽ, dễ nhìn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### mn135#3 — Cūḷakammavibhaṅga Sutta / Tiểu Kinh Nghiệp Phân Biệt

- Trích dẫn: `MN 135` — Majjhima Nikāya 135 · Cūḷakammavibhaṅgasutta
- File CST + đoạn: `s0203m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ekacco itthī vā puriso vā samaṇaṃ vā brāhmaṇaṃ vā upasaṅkamitvā paripucchitā hoti – ‘kiṃ, bhante, kusalaṃ, kiṃ akusalaṃ; kiṃ sāvajjaṃ, kiṃ anavajjaṃ; kiṃ sevitabbaṃ, kiṃ na sevitabbaṃ; kiṃ me karīyamānaṃ dīgharattaṃ ahitāya dukkhāya hoti, kiṃ vā pana me karīyamānaṃ dīgharattaṃ hitāya sukhāya hotī’ti? … sace manussattaṃ āgacchati yattha yattha paccājāyati mahāpañño hoti.
```

**Tiếng Việt (diễn ý):**

Người đến gặp sa-môn, bà-la-môn mà hỏi: “Thưa ngài, thế nào là thiện, thế nào là bất thiện? Điều gì có tội, điều gì không có tội? Điều gì nên thực hành, điều gì không nên thực hành? Làm gì sẽ đem lại bất hạnh, đau khổ lâu dài, hay lợi ích, an lạc lâu dài?” — nếu tái sinh làm người thì có đại trí tuệ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn1#1 — Brahmajāla Sutta / Kinh Phạm Võng

- Trích dẫn: `DN 1` — Dīgha Nikāya 1 · Brahmajālasutta
- File CST + đoạn: `s0101m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Mamaṃ vā, bhikkhave, pare avaṇṇaṃ bhāseyyuṃ, dhammassa vā avaṇṇaṃ bhāseyyuṃ, saṅghassa vā avaṇṇaṃ bhāseyyuṃ, tatra tumhehi na āghāto na appaccayo na cetaso anabhiraddhi karaṇīyā. … tatra tumhehi abhūtaṃ abhūtato nibbeṭhetabbaṃ – ‘itipetaṃ abhūtaṃ, itipetaṃ atacchaṃ, natthi cetaṃ amhesu, na ca panetaṃ amhesu saṃvijjatī’ti.
```

**Tiếng Việt (diễn ý):**

Nếu người khác chê bai Ta, chê bai Pháp hay chê bai Tăng, các thầy chớ vì thế mà oán hận, bất mãn hay phiền lòng. Hãy bình tĩnh nói rõ điều gì không đúng sự thật là không đúng: “Điều này không thật, không đúng, không có nơi chúng tôi.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn1#2 — Brahmajāla Sutta / Kinh Phạm Võng

- Trích dẫn: `DN 1` — Dīgha Nikāya 1 · Brahmajālasutta
- File CST + đoạn: `s0101m · 3/3 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Appamattakaṃ kho panetaṃ, bhikkhave, oramattakaṃ sīlamattakaṃ, yena puthujjano tathāgatassa vaṇṇaṃ vadamāno vadeyya. … ‘Pāṇātipātaṃ pahāya pāṇātipātā paṭivirato samaṇo gotamo nihitadaṇḍo, nihitasattho, lajjī, dayāpanno, sabbapāṇabhūtahitānukampī viharatī’ti … Atthi, bhikkhave, aññeva dhammā gambhīrā duddasā duranubodhā santā paṇītā atakkāvacarā nipuṇā paṇḍitavedanīyā, ye tathāgato sayaṃ abhiññā sacchikatvā pavedeti, yehi tathāgatassa yathābhuccaṃ vaṇṇaṃ sammā vadamānā vadeyyuṃ.
```

**Tiếng Việt (diễn ý):**

Người phàm khi khen ngợi Như Lai thường chỉ khen phần giới hạnh nhỏ nhặt — như “Sa-môn Gotama từ bỏ sát sinh, buông gậy bỏ dao, biết hổ thẹn, thương xót mọi loài”. Nhưng còn có những pháp khác sâu xa, khó thấy, khó hiểu, tịch tịnh, vi diệu, vượt ngoài suy luận, chỉ người trí mới hiểu; chính nhờ những pháp ấy mới khen đúng về Như Lai.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn1#3 — Brahmajāla Sutta / Kinh Phạm Võng

- Trích dẫn: `DN 1` — Dīgha Nikāya 1 · Brahmajālasutta
- File CST + đoạn: `s0101m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, bhikkhave, dakkho kevaṭṭo vā kevaṭṭantevāsī vā sukhumacchikena jālena parittaṃ udakadahaṃ otthareyya. Tassa evamassa – ‘ye kho keci imasmiṃ udakadahe oḷārikā pāṇā, sabbe te antojālīkatā. Ettha sitāva ummujjamānā ummujjanti; ettha pariyāpannā antojālīkatāva ummujjamānā ummujjantī’ti; … evameva kho, bhikkhave, ye hi keci samaṇā vā brāhmaṇā vā pubbantakappikā vā aparantakappikā vā pubbantāparantakappikā vā pubbantāparantānudiṭṭhino pubbantāparantaṃ ārabbha anekavihitāni adhimuttipadāni abhivadanti, sabbe te imeheva dvāsaṭṭhiyā vatthūhi antojālīkatā.
```

**Tiếng Việt (diễn ý):**

Như người đánh cá lành nghề quăng tấm lưới mắt nhỏ xuống một hồ nước nhỏ, mọi sinh vật lớn trong hồ đều nằm trong lưới, trồi lên cũng trồi trong lưới. Cũng vậy, mọi sa-môn, bà-la-môn bàn về quá khứ, tương lai đều bị gom trong lưới sáu mươi hai luận chấp này.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn2#1 — Sāmaññaphala Sutta / Kinh Sa-môn Quả

- Trích dẫn: `DN 2` — Dīgha Nikāya 2 · Sāmaññaphalasutta
- File CST + đoạn: `s0101m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, mahārāja, pakkhī sakuṇo yena yeneva ḍeti, sapattabhārova ḍeti. Evameva kho, mahārāja, bhikkhu santuṭṭho hoti kāyaparihārikena cīvarena kucchiparihārikena piṇḍapātena. So yena yeneva pakkamati, samādāyeva pakkamati. Evaṃ kho, mahārāja, bhikkhu santuṭṭho hoti.
```

**Tiếng Việt (diễn ý):**

Như con chim bay đến đâu cũng chỉ mang theo đôi cánh, vị tỳ-khưu biết đủ với tấm y che thân, với đồ ăn nuôi bụng; đi đến đâu cũng mang theo đủ những thứ ấy. Như vậy là biết đủ.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn2#2 — Sāmaññaphala Sutta / Kinh Sa-môn Quả

- Trích dẫn: `DN 2` — Dīgha Nikāya 2 · Sāmaññaphalasutta
- File CST + đoạn: `s0101m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Evameva kho, mahārāja, bhikkhu yathā iṇaṃ yathā rogaṃ yathā bandhanāgāraṃ yathā dāsabyaṃ yathā kantāraddhānamaggaṃ, evaṃ ime pañca nīvaraṇe appahīne attani samanupassati. … Seyyathāpi, mahārāja, yathā āṇaṇyaṃ yathā ārogyaṃ yathā bandhanāmokkhaṃ yathā bhujissaṃ yathā khemantabhūmiṃ; evameva kho, mahārāja, bhikkhu ime pañca nīvaraṇe pahīne attani samanupassati.
```

**Tiếng Việt (diễn ý):**

Khi năm triền cái chưa được đoạn trừ, vị tỳ-khưu thấy chúng như món nợ, như bệnh tật, như ngục tù, như thân nô lệ, như con đường băng qua sa mạc. Khi đã đoạn trừ, vị ấy thấy như hết nợ, như khỏi bệnh, như ra khỏi ngục, như được tự do, như đến vùng đất an ổn.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn2#3 — Sāmaññaphala Sutta / Kinh Sa-môn Quả

- Trích dẫn: `DN 2` — Dīgha Nikāya 2 · Sāmaññaphalasutta
- File CST + đoạn: `s0101m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
‘Yato ca kho tvaṃ, mahārāja, accayaṃ accayato disvā yathādhammaṃ paṭikarosi, taṃ te mayaṃ paṭiggaṇhāma. … Vuddhihesā, mahārāja, ariyassa vinaye, yo accayaṃ accayato disvā yathādhammaṃ paṭikaroti, āyatiṃ saṃvaraṃ āpajjatī’ti.
```

**Tiếng Việt (diễn ý):**

Vì ngài thấy lỗi là lỗi và sám hối đúng pháp, Ta chấp nhận. Trong giới luật của bậc Thánh, đây là sự tăng trưởng: ai thấy lỗi là lỗi, sửa chữa đúng pháp và giữ gìn về sau.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn11#1 — Kevaddha Sutta / Kinh Kiên Cố

- Trích dẫn: `DN 11` — Dīgha Nikāya 11 · Kevaṭṭasutta
- File CST + đoạn: `s0101m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Tīṇi kho imāni, kevaṭṭa, pāṭihāriyāni mayā sayaṃ abhiññā sacchikatvā paveditāni. Katamāni tīṇi? Iddhipāṭihāriyaṃ, ādesanāpāṭihāriyaṃ, anusāsanīpāṭihāriyaṃ.
```

**Tiếng Việt (diễn ý):**

Có ba loại thần biến mà Ta đã tự mình chứng biết và tuyên thuyết: thần thông biến hóa, tha tâm (biết tâm người khác) và giáo hóa.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn11#2 — Kevaddha Sutta / Kinh Kiên Cố

- Trích dẫn: `DN 11` — Dīgha Nikāya 11 · Kevaṭṭasutta
- File CST + đoạn: `s0101m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Imaṃ kho ahaṃ, kevaṭṭa, iddhipāṭihāriye ādīnavaṃ sampassamāno iddhipāṭihāriyena aṭṭīyāmi harāyāmi jigucchāmi … Katamañca, kevaṭṭa, anusāsanīpāṭihāriyaṃ? Idha, kevaṭṭa, bhikkhu evamanusāsati – ‘evaṃ vitakketha, mā evaṃ vitakkayittha, evaṃ manasikarotha, mā evaṃ manasākattha, idaṃ pajahatha, idaṃ upasampajja viharathā’ti. Idaṃ vuccati, kevaṭṭa, anusāsanīpāṭihāriyaṃ.
```

**Tiếng Việt (diễn ý):**

Thấy nguy hiểm trong thần thông biến hóa, Ta kinh sợ, hổ thẹn, ghê tởm nó. Thế nào là thần biến giáo hóa? Ở đây, vị tỳ-khưu giáo hóa rằng: ‘Hãy suy nghĩ như thế này, đừng như thế kia; hãy tác ý như thế này, đừng như thế kia; hãy từ bỏ điều này, hãy thành tựu và an trú điều kia.’

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn11#3 — Kevaddha Sutta / Kinh Kiên Cố

- Trích dẫn: `DN 11` — Dīgha Nikāya 11 · Kevaṭṭasutta
- File CST + đoạn: `s0101m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
‘Viññāṇaṃ anidassanaṃ, anantaṃ sabbatopabhaṃ; Ettha āpo ca pathavī, tejo vāyo na gādhati. Ettha dīghañca rassañca, aṇuṃ thūlaṃ subhāsubhaṃ; Ettha nāmañca rūpañca, asesaṃ uparujjhati; Viññāṇassa nirodhena, etthetaṃ uparujjhatī’ti.
```

**Tiếng Việt (diễn ý):**

Thức không hiện tướng, vô biên, sáng chói khắp nơi — ở đó đất, nước, lửa, gió không có chỗ đứng; ở đó dài và ngắn, nhỏ và lớn, đẹp và xấu, danh và sắc đều diệt tận không dư sót. Do thức diệt, tất cả ấy đều diệt.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn13#1 — Tevijja Sutta / Kinh Tam Minh

- Trích dẫn: `DN 13` — Dīgha Nikāya 13 · Tevijjasutta
- File CST + đoạn: `s0101m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, vāseṭṭha, andhaveṇi paramparasaṃsattā purimopi na passati, majjhimopi na passati, pacchimopi na passati. Evameva kho, vāseṭṭha, andhaveṇūpamaṃ maññe tevijjānaṃ brāhmaṇānaṃ bhāsitaṃ, purimopi na passati, majjhimopi na passati, pacchimopi na passati. Tesamidaṃ tevijjānaṃ brāhmaṇānaṃ bhāsitaṃ hassakaññeva sampajjati, nāmakaññeva sampajjati, rittakaññeva sampajjati, tucchakaññeva sampajjati.
```

**Tiếng Việt (diễn ý):**

Như một hàng người mù nắm nối nhau: người đầu không thấy, người giữa không thấy, người cuối cũng không thấy. Lời của các bà-la-môn tinh thông ba Veda (về con đường đến Phạm thiên mà chưa ai từng thấy Phạm thiên) cũng vậy — chỉ là lời đáng cười, chỉ là danh từ, trống rỗng, vô nghĩa.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn13#2 — Tevijja Sutta / Kinh Tam Minh

- Trích dẫn: `DN 13` — Dīgha Nikāya 13 · Tevijjasutta
- File CST + đoạn: `s0101m · 6/6 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Seyyathāpi, vāseṭṭha, ayaṃ aciravatī nadī pūrā udakassa samatittikā kākapeyyā. Atha puriso āgaccheyya pāratthiko pāragavesī pāragāmī pāraṃ taritukāmo. So orime tīre ṭhito pārimaṃ tīraṃ avheyya – “ehi pārāpāraṃ, ehi pārāpāra”nti. … “Taṃ kiṃ maññasi, vāseṭṭha, api nu tassa purisassa avhāyanahetu vā āyācanahetu vā patthanahetu vā abhinandanahetu vā aciravatiyā nadiyā pārimaṃ tīraṃ orimaṃ tīraṃ āgaccheyyā”ti? “No hidaṃ, bho gotama”. … Evameva kho, vāseṭṭha, tevijjā brāhmaṇā ye dhammā brāhmaṇakārakā te dhamme pahāya vattamānā … ‘indamavhayāma … brahmamavhayāma’ … netaṃ ṭhānaṃ vijjati.
```

**Tiếng Việt (diễn ý):**

Như sông Aciravatī nước đầy tràn bờ, có người muốn sang bờ bên kia lại đứng bờ bên này gọi: “Bờ kia ơi, hãy sang đây!” Dù kêu gọi, cầu xin, mong mỏi đến đâu, bờ kia cũng không sang bờ này được. Cũng vậy, bỏ các pháp làm nên bà-la-môn mà chỉ cầu khấn chư thần thì không thể đến được Phạm thiên.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn13#3 — Tevijja Sutta / Kinh Tam Minh

- Trích dẫn: `DN 13` — Dīgha Nikāya 13 · Tevijjasutta
- File CST + đoạn: `s0101m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
So mettāsahagatena cetasā ekaṃ disaṃ pharitvā viharati. Tathā dutiyaṃ. Tathā tatiyaṃ. Tathā catutthaṃ. Iti uddhamadho tiriyaṃ sabbadhi sabbattatāya sabbāvantaṃ lokaṃ mettāsahagatena cetasā vipulena mahaggatena appamāṇena averena abyāpajjena pharitvā viharati. … Seyyathāpi, vāseṭṭha, balavā saṅkhadhamo appakasireneva catuddisā viññāpeyya; evameva kho, vāseṭṭha, evaṃ bhāvitāya mettāya cetovimuttiyā yaṃ pamāṇakataṃ kammaṃ na taṃ tatrāvasissati, na taṃ tatrāvatiṭṭhati. Ayampi kho, vāseṭṭha, brahmānaṃ sahabyatāya maggo.
```

**Tiếng Việt (diễn ý):**

Vị tỳ-khưu an trú, trải tâm từ đến một phương, rồi phương thứ hai, thứ ba, thứ tư; trên, dưới, ngang, khắp nơi, khắp thế gian — với tâm từ rộng lớn, vô lượng, không oán, không hại. Như người thổi tù và mạnh vang khắp bốn phương, cũng vậy, khi tâm từ được tu tập như thế, nghiệp hữu hạn đã làm không còn đứng lại. Đây là con đường đưa đến cộng trú với Phạm thiên.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn15#1 — Mahānidāna Sutta / Kinh Đại Duyên

- Trích dẫn: `DN 15` — Dīgha Nikāya 15 · Mahānidānasutta
- File CST + đoạn: `s0102m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Mā hevaṃ, ānanda, avaca, mā hevaṃ, ānanda, avaca. Gambhīro cāyaṃ, ānanda, paṭiccasamuppādo gambhīrāvabhāso ca. Etassa, ānanda, dhammassa ananubodhā appaṭivedhā evamayaṃ pajā tantākulakajātā kulagaṇṭhikajātā muñjapabbajabhūtā apāyaṃ duggatiṃ vinipātaṃ saṃsāraṃ nātivattati.
```

**Tiếng Việt (diễn ý):**

Đức Phật dạy: chớ nói vậy, Ānanda! Duyên khởi này sâu xa và hiện ra sâu xa. Vì không hiểu, không thấu suốt pháp này mà chúng sinh rối như cuộn chỉ, vướng như búi chỉ, lẫn như cỏ muñja và lau sậy, không vượt khỏi khổ cảnh và vòng luân hồi.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn15#2 — Mahānidāna Sutta / Kinh Đại Duyên

- Trích dẫn: `DN 15` — Dīgha Nikāya 15 · Mahānidānasutta
- File CST + đoạn: `s0102m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Taṇhaṃ paṭicca pariyesanā, pariyesanaṃ paṭicca lābho, lābhaṃ paṭicca vinicchayo, vinicchayaṃ paṭicca chandarāgo, chandarāgaṃ paṭicca ajjhosānaṃ, ajjhosānaṃ paṭicca pariggaho, pariggahaṃ paṭicca macchariyaṃ, macchariyaṃ paṭicca ārakkho. Ārakkhādhikaraṇaṃ daṇḍādānasatthādānakalahaviggahavivādatuvaṃtuvaṃpesuññamusāvādā aneke pāpakā akusalā dhammā sambhavanti.
```

**Tiếng Việt (diễn ý):**

Do ái mà có tìm cầu; do tìm cầu mà có được; do được mà có so đo; do so đo mà có tham muốn; do tham muốn mà có đắm trước; do đắm trước mà có chiếm hữu; do chiếm hữu mà có keo kiệt; do keo kiệt mà có canh giữ. Vì canh giữ mà sinh ra cầm gậy, cầm dao, cãi vã, tranh chấp, lời qua tiếng lại, nói hai lưỡi, nói dối và nhiều pháp ác bất thiện.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn15#3 — Mahānidāna Sutta / Kinh Đại Duyên

- Trích dẫn: `DN 15` — Dīgha Nikāya 15 · Mahānidānasutta
- File CST + đoạn: `s0102m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Ettāvatā kho, ānanda, jāyetha vā jīyetha vā mīyetha vā cavetha vā upapajjetha vā. Ettāvatā adhivacanapatho, ettāvatā niruttipatho, ettāvatā paññattipatho, ettāvatā paññāvacaraṃ, ettāvatā vaṭṭaṃ vattati itthattaṃ paññāpanāya yadidaṃ nāmarūpaṃ saha viññāṇena aññamaññapaccayatā pavattati.
```

**Tiếng Việt (diễn ý):**

Chỉ trong phạm vi này mới có sinh, già, chết, mất đi và tái sinh; chỉ trong phạm vi này mới có đường của danh xưng, ngôn từ, khái niệm, và lĩnh vực của trí tuệ; vòng luân chuyển xoay vần để chỉ bày trạng thái hiện hữu này — đó là danh sắc cùng với thức làm duyên cho nhau.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn16#1 — Mahāparinibbāna Sutta / Kinh Đại Bát-niết-bàn

- Trích dẫn: `DN 16` — Dīgha Nikāya 16 · Mahāparinibbānasutta
- File CST + đoạn: `s0102m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Tasmātihānanda, attadīpā viharatha attasaraṇā anaññasaraṇā, dhammadīpā dhammasaraṇā anaññasaraṇā. … Kathañcānanda, bhikkhu attadīpo viharati attasaraṇo anaññasaraṇo, dhammadīpo dhammasaraṇo anaññasaraṇo? Idhānanda, bhikkhu kāye kāyānupassī viharati atāpī sampajāno satimā, vineyya loke abhijjhādomanassaṃ.
```

**Tiếng Việt (diễn ý):**

Này Ānanda, hãy tự mình là hòn đảo, tự mình là nơi nương tựa, không nương tựa ai khác; lấy Pháp làm hòn đảo, lấy Pháp làm nơi nương tựa, không nương tựa gì khác. Thế nào? Vị tỳ-khưu sống quán thân trên thân, nhiệt tâm, tỉnh giác, chánh niệm, chế ngự tham ưu ở đời.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn16#2 — Mahāparinibbāna Sutta / Kinh Đại Bát-niết-bàn

- Trích dẫn: `DN 16` — Dīgha Nikāya 16 · Mahāparinibbānasutta
- File CST + đoạn: `s0102m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yo vo, ānanda, mayā dhammo ca vinayo ca desito paññatto, so vo mamaccayena satthā.
```

**Tiếng Việt (diễn ý):**

Này Ānanda, Pháp và Luật mà Ta đã giảng dạy và chế định cho các thầy, sau khi Ta diệt độ, đó sẽ là Thầy của các thầy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn16#3 — Mahāparinibbāna Sutta / Kinh Đại Bát-niết-bàn

- Trích dẫn: `DN 16` — Dīgha Nikāya 16 · Mahāparinibbānasutta
- File CST + đoạn: `s0102m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Handa dāni, bhikkhave, āmantayāmi vo, vayadhammā saṅkhārā appamādena sampādethā”ti. Ayaṃ tathāgatassa pacchimā vācā.
```

**Tiếng Việt (diễn ý):**

Lời cuối cùng của Như Lai: “Này các tỳ-khưu, giờ Ta khuyên các thầy: các pháp hữu vi có tánh hoại diệt; hãy thành tựu bằng sự không phóng dật.”

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn22#1 — Mahāsatipaṭṭhāna Sutta / Kinh Đại Niệm Xứ

- Trích dẫn: `DN 22` — Dīgha Nikāya 22 · Mahāsatipaṭṭhānasutta
- File CST + đoạn: `s0102m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Puna caparaṃ, bhikkhave, bhikkhu abhikkante paṭikkante sampajānakārī hoti, ālokite vilokite sampajānakārī hoti, samiñjite pasārite sampajānakārī hoti, saṅghāṭipattacīvaradhāraṇe sampajānakārī hoti, asite pīte khāyite sāyite sampajānakārī hoti, uccārapassāvakamme sampajānakārī hoti, gate ṭhite nisinne sutte jāgarite bhāsite tuṇhībhāve sampajānakārī hoti.
```

**Tiếng Việt (diễn ý):**

Vị tỳ-khưu tỉnh giác khi đi tới, đi lui; khi nhìn thẳng, nhìn quanh; khi co tay, duỗi tay; khi mang y bát; khi ăn, uống, nhai, nếm; khi đại tiện, tiểu tiện; khi đi, đứng, ngồi, ngủ, thức, nói và im lặng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn22#2 — Mahāsatipaṭṭhāna Sutta / Kinh Đại Niệm Xứ

- Trích dẫn: `DN 22` — Dīgha Nikāya 22 · Mahāsatipaṭṭhānasutta
- File CST + đoạn: `s0102m · 6/6 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Kiñca loke piyarūpaṃ sātarūpaṃ? Cakkhu loke piyarūpaṃ sātarūpaṃ, etthesā taṇhā uppajjamānā uppajjati, ettha nivisamānā nivisati. Sotaṃ loke…pe… ghānaṃ loke… jivhā loke… kāyo loke… mano loke piyarūpaṃ sātarūpaṃ, etthesā taṇhā uppajjamānā uppajjati, ettha nivisamānā nivisati. Rūpā loke …pe… dhammavicāro loke piyarūpaṃ sātarūpaṃ, etthesā taṇhā uppajjamānā uppajjati, ettha nivisamānā nivisati.
```

**Tiếng Việt (diễn ý):**

Cái gì ở đời là khả ái, khả lạc? Mắt ở đời là khả ái, khả lạc — chính ở đó ái khởi lên, ở đó ái bám trụ. Tai, mũi, lưỡi, thân, ý ở đời cũng vậy; rồi đến sắc, thanh, hương, vị, xúc, pháp ở đời… cho đến tầm và tứ, cũng như vậy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn22#3 — Mahāsatipaṭṭhāna Sutta / Kinh Đại Niệm Xứ

- Trích dẫn: `DN 22` — Dīgha Nikāya 22 · Mahāsatipaṭṭhānasutta
- File CST + đoạn: `s0102m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Yo hi koci, bhikkhave, ime cattāro satipaṭṭhāne evaṃ bhāveyya sattavassāni, tassa dvinnaṃ phalānaṃ aññataraṃ phalaṃ pāṭikaṅkhaṃ diṭṭheva dhamme aññā; sati vā upādisese anāgāmitā. … Yo hi koci, bhikkhave, ime cattāro satipaṭṭhāne evaṃ bhāveyya sattāhaṃ, tassa dvinnaṃ phalānaṃ aññataraṃ phalaṃ pāṭikaṅkhaṃ diṭṭheva dhamme aññā; sati vā upādisese anāgāmitāti.
```

**Tiếng Việt (diễn ý):**

Ai tu tập bốn niệm xứ như vậy trong bảy năm có thể chờ đợi một trong hai quả: chứng trí ngay trong hiện tại, hoặc nếu còn phần dư của chấp thủ thì chứng quả Bất lai. Chẳng cần đến bảy năm — người tu tập như vậy dù chỉ bảy ngày cũng có thể chờ đợi một trong hai quả ấy.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn26#1 — Cakkavattisīhanāda Sutta / Kinh Chuyển Luân Thánh Vương Sư Tử Hống

- Trích dẫn: `DN 26` — Dīgha Nikāya 26 · Cakkavattisutta
- File CST + đoạn: `s0103m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Gocare, bhikkhave, caratha sake pettike visaye. Gocare, bhikkhave, carataṃ sake pettike visaye na lacchati māro otāraṃ, na lacchati māro ārammaṇaṃ. Kusalānaṃ, bhikkhave, dhammānaṃ samādānahetu evamidaṃ puññaṃ pavaḍḍhati.
```

**Tiếng Việt (diễn ý):**

Này các tỳ-khưu, hãy đi trong hành xứ của mình, trong địa phận của cha ông mình (bốn niệm xứ). Ai đi trong hành xứ của mình thì Ma vương không có cơ hội, không tìm được chỗ bám. Nhờ thực hành các thiện pháp mà phước đức tăng trưởng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn26#2 — Cakkavattisīhanāda Sutta / Kinh Chuyển Luân Thánh Vương Sư Tử Hống

- Trích dẫn: `DN 26` — Dīgha Nikāya 26 · Cakkavattisutta
- File CST + đoạn: `s0103m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Iti kho, bhikkhave, adhanānaṃ dhane ananuppadiyamāne dāliddiyaṃ vepullamagamāsi, dāliddiye vepullaṃ gate adinnādānaṃ vepullamagamāsi, adinnādāne vepullaṃ gate satthaṃ vepullamagamāsi, satthe vepullaṃ gate pāṇātipāto vepullamagamāsi, pāṇātipāte vepullaṃ gate tesaṃ sattānaṃ āyupi parihāyi, vaṇṇopi parihāyi.
```

**Tiếng Việt (diễn ý):**

Vì người nghèo không được giúp đỡ tài sản nên nghèo đói lan rộng; nghèo đói lan rộng thì trộm cắp lan rộng; trộm cắp lan rộng thì vũ khí lan rộng; vũ khí lan rộng thì sát hại lan rộng; và tuổi thọ, nhan sắc của loài người suy giảm.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn26#3 — Cakkavattisīhanāda Sutta / Kinh Chuyển Luân Thánh Vương Sư Tử Hống

- Trích dẫn: `DN 26` — Dīgha Nikāya 26 · Cakkavattisutta
- File CST + đoạn: `s0103m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Dhammaṃyeva nissāya dhammaṃ sakkaronto dhammaṃ garuṃ karonto dhammaṃ mānento dhammaṃ pūjento dhammaṃ apacāyamāno dhammaddhajo dhammaketu dhammādhipateyyo dhammikaṃ rakkhāvaraṇaguttiṃ saṃvidahassu antojanasmiṃ balakāyasmiṃ khattiyesu anuyantesu brāhmaṇagahapatikesu negamajānapadesu samaṇabrāhmaṇesu migapakkhīsu. Mā ca te, tāta, vijite adhammakāro pavattittha. Ye ca te, tāta, vijite adhanā assu, tesañca dhanamanuppadeyyāsi.
```

**Tiếng Việt (diễn ý):**

Bổn phận của vị vua chuyển luân: nương tựa vào Pháp, tôn trọng, kính lễ Pháp, lấy Pháp làm cờ hiệu, làm chủ đạo; bảo vệ đúng pháp cho người trong nội cung, quân đội, hàng vương tôn chư hầu, bà-la-môn và gia chủ, dân thị thành và thôn quê, sa-môn, bà-la-môn, cho đến muông thú, chim chóc. Đừng để điều phi pháp xảy ra trong nước; ai nghèo khó thì hãy giúp họ có tài sản.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn27#1 — Aggañña Sutta / Kinh Khởi Thế Nhân Bổn

- Trích dẫn: `DN 27` — Dīgha Nikāya 27 · Aggaññasutta
- File CST + đoạn: `s0103m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Imesañhi, vāseṭṭha, catunnaṃ vaṇṇānaṃ yo hoti bhikkhu arahaṃ khīṇāsavo vusitavā katakaraṇīyo ohitabhāro anuppattasadattho parikkhīṇabhavasaṃyojano sammadaññāvimutto, so nesaṃ aggamakkhāyati dhammeneva, no adhammena. Dhammo hi, vāseṭṭha, seṭṭho janetasmiṃ, diṭṭhe ceva dhamme abhisamparāyañca.
```

**Tiếng Việt (diễn ý):**

Trong bốn giai cấp, vị tỳ-khưu A-la-hán — lậu hoặc đã tận, phạm hạnh đã thành, việc cần làm đã làm, gánh nặng đã đặt xuống, mục đích đã đạt, hữu kiết sử đã đoạn tận, giải thoát nhờ chánh trí — được gọi là tối thượng, là do Pháp chứ không phải phi pháp. Vì Pháp là tối thượng ở đời này và đời sau.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn27#2 — Aggañña Sutta / Kinh Khởi Thế Nhân Bổn

- Trích dẫn: `DN 27` — Dīgha Nikāya 27 · Aggaññasutta
- File CST + đoạn: `s0103m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Dissanti kho pana, vāseṭṭha, brāhmaṇānaṃ brāhmaṇiyo utuniyopi gabbhiniyopi vijāyamānāpi pāyamānāpi. Te ca brāhmaṇā yonijāva samānā evamāhaṃsu – ‘brāhmaṇova seṭṭho vaṇṇo, hīnā aññe vaṇṇā; brāhmaṇova sukko vaṇṇo, kaṇhā aññe vaṇṇā; brāhmaṇāva sujjhanti, no abrāhmaṇā; brāhmaṇāva brahmuno puttā orasā mukhato jātā brahmajā brahmanimmitā brahmadāyādā’ti. Te brahmānañceva abbhācikkhanti, musā ca bhāsanti, bahuñca apuññaṃ pasavanti.
```

**Tiếng Việt (diễn ý):**

Ai cũng thấy các nữ bà-la-môn có kinh nguyệt, mang thai, sinh nở, cho con bú. Thế mà các bà-la-môn, dù sinh ra từ thai mẹ như mọi người, lại nói: “Chỉ bà-la-môn là giai cấp cao nhất, các giai cấp khác thấp kém; chỉ bà-la-môn là giai cấp trắng, các giai cấp khác là đen; chỉ bà-la-môn mới thanh tịnh, người không phải bà-la-môn thì không; chỉ bà-la-môn là con Phạm thiên, sinh từ miệng Phạm thiên, thừa tự Phạm thiên.” Nói vậy là xuyên tạc Phạm thiên, nói dối và tạo nhiều điều bất thiện.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn27#3 — Aggañña Sutta / Kinh Khởi Thế Nhân Bổn

- Trích dẫn: `DN 27` — Dīgha Nikāya 27 · Aggaññasutta
- File CST + đoạn: `s0103m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
‘Khattiyo seṭṭho janetasmiṃ, ye gottapaṭisārino; Vijjācaraṇasampanno, so seṭṭho devamānuse’ti. … Sā kho panesā, vāseṭṭha, brahmunā sanaṅkumārena gāthā sugītā, no duggītā. Subhāsitā, no dubbhāsitā. Atthasaṃhitā, no anatthasaṃhitā. Anumatā mayā.
```

**Tiếng Việt (diễn ý):**

Phạm thiên Sanaṅkumāra nói kệ: “Sát-đế-lỵ là cao quý giữa những người trọng dòng họ; nhưng người đầy đủ trí tuệ và đức hạnh mới là cao quý nhất giữa chư thiên và loài người.” Đức Phật xác nhận: bài kệ ấy khéo nói, có ý nghĩa, Ta cũng tán đồng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn31#1 — Sigālovāda Sutta / Kinh Giáo Thọ Thi-ca-la-việt

- Trích dẫn: `DN 31` — Dīgha Nikāya 31 · Siṅgālasutta
- File CST + đoạn: `s0103m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
“Katamassa cattāro kammakilesā pahīnā honti? Pāṇātipāto kho, gahapatiputta, kammakileso, adinnādānaṃ kammakileso, kāmesumicchācāro kammakileso, musāvādo kammakileso. Imassa cattāro kammakilesā pahīnā hontī”ti.
```

**Tiếng Việt (diễn ý):**

Bốn nghiệp phiền não mà người đệ tử bậc Thánh đã từ bỏ: sát sinh, lấy của không cho, tà dâm và nói dối.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn31#2 — Sigālovāda Sutta / Kinh Giáo Thọ Thi-ca-la-việt

- Trích dẫn: `DN 31` — Dīgha Nikāya 31 · Siṅgālasutta
- File CST + đoạn: `s0103m · 1/1 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Katamāni cha bhogānaṃ apāyamukhāni na sevati? Surāmerayamajjappamādaṭṭhānānuyogo kho, gahapatiputta, bhogānaṃ apāyamukhaṃ, vikālavisikhācariyānuyogo bhogānaṃ apāyamukhaṃ, samajjābhicaraṇaṃ bhogānaṃ apāyamukhaṃ, jūtappamādaṭṭhānānuyogo bhogānaṃ apāyamukhaṃ, pāpamittānuyogo bhogānaṃ apāyamukhaṃ, ālasyānuyogo bhogānaṃ apāyamukhaṃ.
```

**Tiếng Việt (diễn ý):**

Sáu nguyên nhân làm tiêu hao tài sản: say sưa rượu chè; đi chơi đường phố phi thời; la cà hội hè đình đám; mê cờ bạc; giao du bạn ác; và lười biếng.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

### dn31#3 — Sigālovāda Sutta / Kinh Giáo Thọ Thi-ca-la-việt

- Trích dẫn: `DN 31` — Dīgha Nikāya 31 · Siṅgālasutta
- File CST + đoạn: `s0103m · 2/2 đoạn`
- Trạng thái QA: `peer_reviewed` (Hội đồng AI Arena (2 mô hình))
- Kết quả máy kiểm: KHỚP

**Pali (nguyên văn, không đổi một chữ):**

```
Puratthimā disā mātāpitaro veditabbā, dakkhiṇā disā ācariyā veditabbā, pacchimā disā puttadārā veditabbā, uttarā disā mittāmaccā veditabbā, heṭṭhimā disā dāsakammakarā veditabbā, uparimā disā samaṇabrāhmaṇā veditabbā. … Pañcahi kho, gahapatiputta, ṭhānehi puttena puratthimā disā mātāpitaro paccupaṭṭhātabbā – bhato ne bharissāmi, kiccaṃ nesaṃ karissāmi, kulavaṃsaṃ ṭhapessāmi, dāyajjaṃ paṭipajjāmi, atha vā pana petānaṃ kālaṅkatānaṃ dakkhiṇaṃ anuppadassāmīti.
```

**Tiếng Việt (diễn ý):**

Sáu phương cần được hiểu: phương đông là cha mẹ, phương nam là thầy, phương tây là vợ con, phương bắc là bạn bè, phương dưới là người giúp việc, phương trên là sa-môn, bà-la-môn. Người con phụng dưỡng cha mẹ với năm điều: nuôi dưỡng lại, làm việc thay, giữ gìn gia phong, đảm nhận phần thừa tự, và hồi hướng phước khi cha mẹ qua đời.

Học giả Pali: ☐ đúng ☐ cần sửa — ghi chú: ________________________

## Trang ký cuối

### Học giả Pali

| | |
|---|---|
| Họ và tên |  |
| Chữ ký |  |
| Ngày ký |  |
| Ghi chú (nếu có) |  |

### Product Owner (Pabhassara Citto)

| | |
|---|---|
| Họ và tên | Pabhassara Citto |
| Chữ ký |  |
| Ngày ký |  |
| Ghi chú (nếu có) |  |

## Cách xuất lại

```bash
python3 tool/xuat_verified.py                 # xuất MD + PDF
python3 tool/xuat_verified.py --khong-pdf     # chỉ MD
python3 tool/test_xuat_verified.py            # test offline
```
