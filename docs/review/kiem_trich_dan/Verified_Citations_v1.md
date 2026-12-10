# Verified_Citations_v1 — Máy kiểm trích dẫn Pali (154 level)

> **Bản máy kiểm, chưa có chữ ký học giả.**

> Chạy ngày 2026-12-10: `python3 tool/kiem_trich_dan.py` · test: `python3 tool/test_kiem_trich_dan.py`

> Nguồn: `VipassanaTech/tipitaka-xml` — `romn/<mã>.mul.xml`, tải **từng file** qua `gh api` (không clone), cache ở `~/.cache/microgems_tipitaka/` (không commit XML).

> Quy cách: `fact_pali` tách đoạn tại `…` và `…pe…`; chuẩn hoá NFC + chữ thường + bỏ dấu câu/ngoặc + gộp khoảng trắng; mỗi đoạn phải tìm thấy **đúng thứ tự** trong file CST. Loại khỏi văn bản đối chiếu: chú thích `<note>` và thiết bị đánh số CST (`<p rend="hangnum">`, `<hi rend="paranum">`) — fact trích văn chính, không trích chú thích và số tham khảo; dấu ngắt `- ` bị bỏ kèm khoảng trắng (ngắt bản in).


## Tóm tắt

| Kết quả | Số dòng |
|---|---|
| KHỚP | 146 |
| MỘT PHẦN | 4 |
| KHÔNG KHỚP | 4 |
| KHÔNG MỞ ĐƯỢC NGUỒN | 0 |
| **Tổng** | **154** |

Kiểm thêm định dạng trích dẫn (D36 §2): **131** dòng đúng · **23** dòng lệch (xem mục đề xuất HUB).


## Bảng chi tiết

| bit#level | citation | file CST + đoạn | kết quả | ghi chú |
|---|---|---|---|---|
| an10.60#1 | AN 10.60 | s0404m3 · 1/1 đoạn | KHỚP |  |
| an10.60#2 | AN 10.60 | s0404m3 · 1/1 đoạn | KHỚP |  |
| an10.60#3 | AN 10.60 | s0404m3 · 2/2 đoạn | KHỚP |  |
| an3.65#1 | AN 3.65 | s0402m2 · 1/1 đoạn | KHỚP |  |
| an3.65#2 | AN 3.65 | s0402m2 · 1/1 đoạn | KHỚP |  |
| an3.65#3 | AN 3.65 | s0402m2 · 2/2 đoạn | KHỚP |  |
| dc1#1 | Khp 1 | s0501m · 2/2 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| dc1#2 | SN 11.3 | s0301m · 1/1 đoạn | KHỚP |  |
| dc1#3 | SN 11.3 | s0301m · 2/2 đoạn | KHỚP |  |
| dc10#1 | AN 3.89 | s0402m2 · 1/1 đoạn | KHỚP |  |
| dc10#2 | AN 3.89 | s0402m2 · 6/6 đoạn | KHỚP |  |
| dc10#3 | DN 16 | s0102m · 1/1 đoạn | KHỚP |  |
| dc11#1 | AN 3.65 | s0402m2 · 3/3 đoạn | KHỚP |  |
| dc11#2 | AN 11.15 | s0404m4 · 1/1 đoạn | KHỚP |  |
| dc11#3 | AN 3.65 | s0402m2 · 3/3 đoạn | KHỚP |  |
| dc12#1 | SN 46.55 | s0305m · 1/1 đoạn | KHỚP |  |
| dc12#2 | SN 46.55 | s0305m · 2/2 đoạn | KHỚP |  |
| dc12#3 | SN 46.55 | s0305m · 3/3 đoạn | KHỚP |  |
| dc13#1 | SN 46.5 | s0305m · 2/2 đoạn | KHỚP |  |
| dc13#2 | SN 46.14 | s0305m · 2/2 đoạn | KHỚP |  |
| dc13#3 | MN 118 | s0203m · 1/1 đoạn | KHỚP |  |
| dc14#1 | Bv 2 | s0511m · 3/3 đoạn | KHỚP |  |
| dc14#2 | Bv 2 | s0511m · 1/1 đoạn | KHỚP |  |
| dc14#3 | Bv 2 | s0511m · 1/1 đoạn | KHỚP |  |
| dc2#1 | AN 8.39 | s0404m1 · 5/5 đoạn | KHỚP |  |
| dc2#2 | AN 8.39 | s0404m1 · 1/1 đoạn | KHỚP |  |
| dc2#3 | AN 8.39 | s0404m1 · 1/1 đoạn | KHỚP |  |
| dc3#1 | AN 8.41 | s0404m1 · 1/1 đoạn | KHỚP |  |
| dc3#2 | AN 8.41 | s0404m1 · 1/1 đoạn | KHỚP |  |
| dc3#3 | AN 8.41 | s0404m1 · 3/3 đoạn | KHỚP |  |
| dc4#1 | SN 56.21 | s0305m · 2/2 đoạn | KHỚP |  |
| dc4#2 | SN 56.11 | s0305m · 5/5 đoạn | KHỚP |  |
| dc4#3 | SN 56.31 | s0305m · 2/2 đoạn | KHỚP |  |
| dc5#1 | SN 45.8 | s0305m · 2/2 đoạn | KHỚP |  |
| dc5#2 | SN 45.8 | s0305m · 3/3 đoạn | KHỚP |  |
| dc5#3 | SN 45.8 | s0305m · 3/4 đoạn | MỘT PHẦN | thiếu đoạn: catutthaṃ jhānaṃ upasampajja viharati ayaṃ vuccati bhikkhave sammāsamā…; lệch sau 72/73: fact '…kkhave sammāsamādhi' / file '…kkhave sammāsamādhī ti aṭṭhamaṃ 9 sūkasuttaṃ sāvat' |
| dc6#1 | AN 3.136 | s0402m2 · 1/1 đoạn | KHỚP |  |
| dc6#2 | AN 3.136 | s0402m2 · 1/1 đoạn | KHỚP |  |
| dc6#3 | AN 3.136 | s0402m2 · 1/1 đoạn | KHỚP |  |
| dc7#1 | SN 22.48 | s0303m · 2/2 đoạn | KHỚP |  |
| dc7#2 | SN 22.48 | s0303m · 3/3 đoạn | KHỚP |  |
| dc7#3 | SN 22.95 | s0303m · 2/2 đoạn | KHỚP |  |
| dc8#1 | SN 12.21 | s0302m · 1/1 đoạn | KHỚP |  |
| dc8#2 | SN 12.1 | s0302m · 1/1 đoạn | KHỚP |  |
| dc8#3 | SN 12.1 | s0302m · 2/2 đoạn | KHỚP |  |
| dc9#1 | AN 6.63 | s0403m2 · 1/1 đoạn | KHỚP |  |
| dc9#2 | AN 5.57 | s0403m1 · 1/1 đoạn | KHỚP |  |
| dc9#3 | MN 135 | s0203m · 1/1 đoạn | KHỚP |  |
| dn1#1 | DN 1 | s0101m · 2/2 đoạn | KHỚP |  |
| dn1#2 | DN 1 | s0101m · 3/3 đoạn | KHỚP |  |
| dn1#3 | DN 1 | s0101m · 2/2 đoạn | KHỚP |  |
| dn11#1 | DN 11 | s0101m · 1/1 đoạn | KHỚP |  |
| dn11#2 | DN 11 | s0101m · 2/2 đoạn | KHỚP |  |
| dn11#3 | DN 11 | s0101m · 1/1 đoạn | KHỚP |  |
| dn13#1 | DN 13 | s0101m · 1/1 đoạn | KHỚP |  |
| dn13#2 | DN 13 | s0101m · 5/6 đoạn | MỘT PHẦN | thiếu đoạn: brahmamavhayāmā ti; lệch sau 14/18: fact '…brahmamavhayāmā ti' / file '…brahmamavhayāma mahiddhimavhayāma yamamavhayām' |
| dn13#3 | DN 13 | s0101m · 2/2 đoạn | KHỚP |  |
| dn15#1 | DN 15 | s0102m · 1/1 đoạn | KHỚP |  |
| dn15#2 | DN 15 | s0102m · 1/1 đoạn | KHỚP |  |
| dn15#3 | DN 15 | s0102m · 1/1 đoạn | KHỚP |  |
| dn16#1 | DN 16 | s0102m · 1/2 đoạn | MỘT PHẦN | thiếu đoạn: kathañcānanda bhikkhu attadīpo viharati attasaraṇo anaññasaraṇo dhamma…; lệch sau 145/199: fact '…ānupassī viharati ātāpī sampajāno satimā vineyya l' / file '…ānupassī viharati atāpī sampajāno satimā vineyya l' |
| dn16#2 | DN 16 | s0102m · 1/1 đoạn | KHỚP |  |
| dn16#3 | DN 16 | s0102m · 1/1 đoạn | KHỚP |  |
| dn2#1 | DN 2 | s0101m · 1/1 đoạn | KHỚP |  |
| dn2#2 | DN 2 | s0101m · 2/2 đoạn | KHỚP |  |
| dn2#3 | DN 2 | s0101m · 2/2 đoạn | KHỚP |  |
| dn22#1 | DN 22 | s0102m · 1/1 đoạn | KHỚP |  |
| dn22#2 | DN 22 | s0102m · 6/6 đoạn | KHỚP |  |
| dn22#3 | DN 22 | s0102m · 2/2 đoạn | KHỚP |  |
| dn26#1 | DN 26 | s0103m · 1/1 đoạn | KHỚP |  |
| dn26#2 | DN 26 | s0103m · 1/1 đoạn | KHỚP |  |
| dn26#3 | DN 26 | s0103m · 1/1 đoạn | KHỚP |  |
| dn27#1 | DN 27 | s0103m · 1/1 đoạn | KHỚP |  |
| dn27#2 | DN 27 | s0103m · 1/1 đoạn | KHỚP |  |
| dn27#3 | DN 27 | s0103m · 2/2 đoạn | KHỚP |  |
| dn31#1 | DN 31 | s0103m · 1/1 đoạn | KHỚP |  |
| dn31#2 | DN 31 | s0103m · 1/1 đoạn | KHỚP |  |
| dn31#3 | DN 31 | s0103m · 2/2 đoạn | KHỚP |  |
| mn10#1 | MN 10 | s0201m · 1/1 đoạn | KHỚP |  |
| mn10#2 | MN 10 | s0201m · 1/1 đoạn | KHỚP |  |
| mn10#3 | MN 10 | s0201m · 1/1 đoạn | KHỚP |  |
| mn118#1 | MN 118 | s0203m · 1/1 đoạn | KHỚP |  |
| mn118#2 | MN 118 | s0203m · 1/1 đoạn | KHỚP |  |
| mn118#3 | MN 118 | s0203m · 1/1 đoạn | KHỚP |  |
| mn131#1 | MN 131 | s0203m · 1/1 đoạn | KHỚP |  |
| mn131#2 | MN 131 | s0203m · 1/1 đoạn | KHỚP |  |
| mn131#3 | MN 131 | s0203m · 0/1 đoạn | KHÔNG KHỚP | không tìm thấy đoạn nào — lệch sau 168/170: fact '…to ācikkhate muni ti' / file '…to ācikkhate muni kathañca bhikkhave atītaṃ anvāga' |
| mn135#1 | MN 135 | s0203m · 4/4 đoạn | KHỚP |  |
| mn135#2 | MN 135 | s0203m · 4/4 đoạn | KHỚP |  |
| mn135#3 | MN 135 | s0203m · 2/2 đoạn | KHỚP |  |
| mn18#1 | MN 18 | s0201m · 1/1 đoạn | KHỚP |  |
| mn18#2 | MN 18 | s0201m · 1/1 đoạn | KHỚP |  |
| mn18#3 | MN 18 | s0201m · 2/2 đoạn | KHỚP |  |
| mn2#1 | MN 2 | s0201m · 1/1 đoạn | KHỚP |  |
| mn2#2 | MN 2 | s0201m · 1/1 đoạn | KHỚP |  |
| mn2#3 | MN 2 | s0201m · 2/2 đoạn | KHỚP |  |
| mn21#1 | MN 21 | s0201m · 1/1 đoạn | KHỚP |  |
| mn21#2 | MN 21 | s0201m · 1/1 đoạn | KHỚP |  |
| mn21#3 | MN 21 | s0201m · 1/1 đoạn | KHỚP |  |
| mn22#1 | MN 22 | s0201m · 4/4 đoạn | KHỚP |  |
| mn22#2 | MN 22 | s0201m · 1/1 đoạn | KHỚP |  |
| mn22#3 | MN 22 | s0201m · 2/2 đoạn | KHỚP |  |
| mn26#1 | MN 26 | s0201m · 3/3 đoạn | KHỚP |  |
| mn26#2 | MN 26 | s0201m · 1/1 đoạn | KHỚP |  |
| mn26#3 | MN 26 | s0201m · 2/2 đoạn | KHỚP |  |
| mn28#1 | MN 28 | s0201m · 1/1 đoạn | KHỚP |  |
| mn28#2 | MN 28 | s0201m · 1/1 đoạn | KHỚP |  |
| mn28#3 | MN 28 | s0201m · 1/1 đoạn | KHỚP |  |
| mn61#1 | MN 61 | s0202m · 2/2 đoạn | KHỚP |  |
| mn61#2 | MN 61 | s0202m · 1/1 đoạn | KHỚP |  |
| mn61#3 | MN 61 | s0202m · 2/2 đoạn | KHỚP |  |
| mn63#1 | MN 63 | s0202m · 1/2 đoạn | MỘT PHẦN | thiếu đoạn: abyākatameva taṃ mālukyaputta tathāgatena assa atha so puggalo kālaṃ k…; lệch sau 67/76: fact '…ha so puggalo kālaṃ kareyya' / file '…ha so puggalo kālaṅkareyya sassato loko ti mālukya' |
| mn63#2 | MN 63 | s0202m · 1/1 đoạn | KHỚP |  |
| mn63#3 | MN 63 | s0202m · 2/2 đoạn | KHỚP |  |
| mn7#1 | MN 7 | s0201m · 2/2 đoạn | KHỚP |  |
| mn7#2 | MN 7 | s0201m · 1/1 đoạn | KHỚP |  |
| mn7#3 | MN 7 | s0201m · 1/1 đoạn | KHỚP |  |
| mn86#1 | MN 86 | s0202m · 1/1 đoạn | KHỚP |  |
| mn86#2 | MN 86 | s0202m · 2/2 đoạn | KHỚP |  |
| mn86#3 | MN 86 | s0202m · 0/1 đoạn | KHÔNG KHỚP | không tìm thấy đoạn nào — lệch sau 177/179: fact '…ā muttova candimā ti' / file '…ā muttova candimā yo have daharo bhikkhu yuñjati b' |
| mn9#1 | MN 9 | s0201m · 1/1 đoạn | KHỚP |  |
| mn9#2 | MN 9 | s0201m · 2/2 đoạn | KHỚP |  |
| mn9#3 | MN 9 | s0201m · 1/1 đoạn | KHỚP |  |
| sn22.59#1 | SN 22.59 | s0303m · 1/1 đoạn | KHỚP |  |
| sn22.59#2 | SN 22.59 | s0303m · 1/1 đoạn | KHỚP |  |
| sn22.59#3 | SN 22.59 | s0303m · 3/3 đoạn | KHỚP |  |
| sn35.28#1 | SN 35.28 | s0304m · 1/1 đoạn | KHỚP |  |
| sn35.28#2 | SN 35.28 | s0304m · 2/2 đoạn | KHỚP |  |
| sn35.28#3 | SN 35.28 | s0304m · 3/3 đoạn | KHỚP |  |
| sn56.11#1 | SN 56.11 | s0305m · 2/2 đoạn | KHỚP |  |
| sn56.11#2 | SN 56.11 | s0305m · 1/1 đoạn | KHỚP |  |
| sn56.11#3 | SN 56.11 | s0305m · 4/4 đoạn | KHỚP |  |
| snp1.1#1 | Sn 1.1 | s0505m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.1#2 | Sn 1.1 | s0505m · 2/2 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.1#3 | Sn 1.1 | s0505m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.6#1 | Sn 1.6 | s0505m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.6#2 | Sn 1.6 | s0505m · 2/2 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.6#3 | Sn 1.6 | s0505m · 2/2 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.8#1 | Sn 1.8 | s0501m · 0/1 đoạn | KHÔNG KHỚP | không tìm thấy đoạn nào — lệch sau 77/210: fact '…ujū ca suhujū ca sūvaco cassa mudu anatimānī santu' / file '…ujū ca suhujū ca suvaco cassa mudu anatimānī santu'; kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.8#2 | Sn 1.8 | s0501m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp1.8#3 | Sn 1.8 | s0501m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp2.1#1 | Sn 2.1 | s0501m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp2.1#2 | Sn 2.1 | s0501m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp2.1#3 | Sn 2.1 | s0501m · 1/1 đoạn | KHỚP | kệ thiếu nhãn `(CST)` trong citation_full (D36 §2) |
| snp2.4#1 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#2 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#3 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#4 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#5 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#6 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#7 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#8 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#9 | Sn 2.4 | s0501m · 1/1 đoạn | KHỚP | mã CST suy ra (source_note không nêu mã); kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |
| snp2.4#10 | Sn 2.4 | s0501m · 0/1 đoạn | KHÔNG KHỚP | mã CST suy ra (source_note không nêu mã); không tìm thấy đoạn nào — lệch sau 271/272: fact '…saṃ maṅgalamuttamaṃ' / file '…saṃ maṅgalamuttama nti maṅgalasuttaṃ niṭṭhitaṃ 6 r'; kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2) |

## Lệch kết quả — cần người mở lại nguồn

8 dòng chưa phải KHỚP:

- **dc5#3** (SN 45.8) → MỘT PHẦN — thiếu đoạn: catutthaṃ jhānaṃ upasampajja viharati ayaṃ vuccati bhikkhave sammāsamā…; lệch sau 72/73: fact '…kkhave sammāsamādhi' / file '…kkhave sammāsamādhī ti aṭṭhamaṃ 9 sūkasuttaṃ sāvat'
- **dn13#2** (DN 13) → MỘT PHẦN — thiếu đoạn: brahmamavhayāmā ti; lệch sau 14/18: fact '…brahmamavhayāmā ti' / file '…brahmamavhayāma mahiddhimavhayāma yamamavhayām'
- **dn16#1** (DN 16) → MỘT PHẦN — thiếu đoạn: kathañcānanda bhikkhu attadīpo viharati attasaraṇo anaññasaraṇo dhamma…; lệch sau 145/199: fact '…ānupassī viharati ātāpī sampajāno satimā vineyya l' / file '…ānupassī viharati atāpī sampajāno satimā vineyya l'
- **mn131#3** (MN 131) → KHÔNG KHỚP — không tìm thấy đoạn nào — lệch sau 168/170: fact '…to ācikkhate muni ti' / file '…to ācikkhate muni kathañca bhikkhave atītaṃ anvāga'
- **mn63#1** (MN 63) → MỘT PHẦN — thiếu đoạn: abyākatameva taṃ mālukyaputta tathāgatena assa atha so puggalo kālaṃ k…; lệch sau 67/76: fact '…ha so puggalo kālaṃ kareyya' / file '…ha so puggalo kālaṅkareyya sassato loko ti mālukya'
- **mn86#3** (MN 86) → KHÔNG KHỚP — không tìm thấy đoạn nào — lệch sau 177/179: fact '…ā muttova candimā ti' / file '…ā muttova candimā yo have daharo bhikkhu yuñjati b'
- **snp1.8#1** (Sn 1.8) → KHÔNG KHỚP — không tìm thấy đoạn nào — lệch sau 77/210: fact '…ujū ca suhujū ca sūvaco cassa mudu anatimānī santu' / file '…ujū ca suhujū ca suvaco cassa mudu anatimānī santu'; kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp2.4#10** (Sn 2.4) → KHÔNG KHỚP — mã CST suy ra (source_note không nêu mã); không tìm thấy đoạn nào — lệch sau 271/272: fact '…saṃ maṅgalamuttamaṃ' / file '…saṃ maṅgalamuttama nti maṅgalasuttaṃ niṭṭhitaṃ 6 r'; kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)

## Lệch định dạng — đề xuất HUB sửa (con không sửa `assets/data/**`)

23 dòng lệch D36 §2:

- **dc1#1** (Khp 1): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.1#1** (Sn 1.1): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.1#2** (Sn 1.1): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.1#3** (Sn 1.1): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.6#1** (Sn 1.6): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.6#2** (Sn 1.6): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.6#3** (Sn 1.6): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.8#1** (Sn 1.8): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.8#2** (Sn 1.8): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp1.8#3** (Sn 1.8): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp2.1#1** (Sn 2.1): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp2.1#2** (Sn 2.1): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp2.1#3** (Sn 2.1): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2)
- **snp2.4#1** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#2** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#3** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#4** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#5** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#6** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#7** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#8** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#9** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)
- **snp2.4#10** (Sn 2.4): kệ thiếu nhãn `(CST)` trong citation_full (D36 §2); citation_full thiếu số kệ theo CST (D36 §2)

Đề xuất: bổ sung nhãn `(CST)` và số kệ vào `citation_full` các dòng kệ (Sn/Bv/Khp…), giữ nguyên `citation`/`ref`.

## Cách chạy lại

```bash
python3 tool/kiem_trich_dan.py         # ghi báo cáo + CSV này
python3 tool/test_kiem_trich_dan.py    # test offline, fixture trong repo
```
