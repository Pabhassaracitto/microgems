# MicroGems — Sổ quyết định v2.1 (Cổng G0)

> **Ngày:** 2026-12-03 · **Thẩm quyền:** Product Owner ủy quyền ra quyết định (tin nhắn ngày 2026-12-03)
> **Kế thừa:** D1–D21 trong [Spec v2.0](./SPEC_v2.0_DEPLOYMENT.md). File này **giải quyết các điểm mở trong** [`AUDIT_v2.0.md`](./AUDIT_v2.0.md) (S1–S5, AC-57, U1, #9) và **chỉnh hướng sản phẩm theo đối tượng thật: cư sĩ và người tu**.
> **Danh mục nội dung MVP:** [`CONTENT_MVP_49.md`](./CONTENT_MVP_49.md)

---

## 0. Nhận định tổng quan

**Spec v2.0 được thiết kế cho trẻ em** (Glenn Doman: thẻ chớp 800ms, xem thụ động, cha mẹ đọc trích dẫn). Nhưng mục tiêu Product Owner nêu ra là **giúp người cư sĩ và người tu học Phật học hiệu quả**. Đây là khoảng cách lớn nhất của dự án, lớn hơn mọi lỗi trích dẫn.

| Điểm | Nhận định |
|---|---|
| Phương pháp | Doman là phương pháp thiết kế cho trẻ nhỏ; bằng chứng khoa học cho hiệu quả ở người lớn rất hạn chế. Với người lớn, hai nguyên lý có bằng chứng mạnh và ổn định nhất trong khoa học nhận thức là **nhớ lại chủ động** (retrieval practice) và **lặp lại ngắt quãng** (spacing / spaced repetition). |
| Niềm tin | Người tu và cư sĩ nghiêm túc cần thấy **nguồn kinh** ngay khi học. Trích dẫn là giá trị cốt lõi chứ không phải chi tiết phụ. |
| Nội dung | "34 Trường Bộ + 15 Trung Bộ" là cách chia theo bộ sưu tập, hợp với thư viện học thuật nhưng **không phải lộ trình học**. Bộ này bỏ sót những bài kinh nền tảng mà người Phật tử nào cũng học đầu tiên (Chuyển Pháp Luân, Vô Ngã Tướng, Từ Bi, Kālāma, Hạnh Phúc) vì chúng nằm ở Tương Ưng, Tăng Chi, Kinh Tập. |
| Nút cổ chai | Học giả Pali (rủi ro 60%). Đòi 49 × 10 = 490 sự thật được duyệt trước launch là điều kiện **tự chặn**: ở chế độ Doman, Level 2 chỉ mở sau 30 lượt xem + cất thẻ + 30 ngày, tức nhiều tháng sau khi bắt đầu dùng. |
| Lợi thế đã có | Engine hiện tại (Hive offline, QA gate, lifecycle, seeded shuffle, 10 level IP) **dùng chung được** cho cả trẻ em lẫn người lớn. Chỉ cần đổi **cách ôn**, không cần đổi kho nội dung hay quy trình QA. |

**Kết luận:** Giữ Spec v2.0 làm nền, điều chỉnh 4 điểm: (1) thêm chế độ học cho người lớn trên cùng kho nội dung, (2) thay danh mục 49 Bits bằng lộ trình học, (3) launch với Level 1–3 thay vì đủ 10 level, (4) đặt chỉ số hiệu năng khả thi.

---

## 1. Các quyết định

### D22 — Một kho nội dung, hai chế độ học 🏗️ (mở lại D21 có kiểm soát)

| | 👶 **Gia đình** (trẻ em) | 🧘 **Hành giả** (cư sĩ & người tu) |
|---|---|---|
| Phương pháp | Doman — giữ nguyên Spec v2.0 | Nhớ lại chủ động + lặp lại ngắt quãng |
| Một lượt học | Thẻ chớp 500–2000ms, 3 buổi/ngày, tối đa 30 thẻ | Thấy tên kinh → tự nhớ ý chính → lật xem sự thật + trích dẫn → tự đánh giá **Quên / Khó / Nhớ / Dễ** |
| Lịch ôn | 30 lượt xem → cất thẻ → mở lại sau 30 ngày | Thuật toán lặp lại ngắt quãng (SM-2 cho MVP; FSRS sau launch). Mục tiêu 10–15 phút/ngày |
| Mở level IP | Theo lifecycle (Spec v2.0) | Khi thẻ đạt "thuần thục" (khoảng ôn ≥ 21 ngày) |
| Trích dẫn | Chỉ ở màn "Nguồn & trích dẫn" của cha mẹ (Spec §1.3) | **Luôn hiển thị** ở mặt sau thẻ |
| Ngôn ngữ | Việt chính, Pali phụ | Việt + Pali song song; tùy chọn **ưu tiên Pali** (cho người tu) |

- **Cư sĩ và người tu dùng chung chế độ Hành giả.** Hồ sơ có trường `learnerType` ∈ {`child`, `layperson`, `monastic`}.
- **Sau MVP:** nội dung Luật Tạng chỉ mở cho hồ sơ `monastic`. Lý do: nhiều truyền thống Theravāda hạn chế việc cư sĩ học chi tiết giới bổn Tỳ-khưu.
- **Bù phạm vi:** bỏ **0.4 Shape Code** (▲ Akusala · ● Sobhaṇa · ■ Abyākata) khỏi MVP. Đây là phân loại của Vi Diệu Pháp, vốn đã nằm ngoài MVP theo chính Spec v2.0.
- **Lý do mở lại D21:** đối tượng sản phẩm do Product Owner xác định khác với đối tượng Spec v2.0 giả định. Nếu giữ nguyên, app sẽ không phục vụ được đối tượng chính. Đây là **thay đổi phạm vi duy nhất**; D21 tiếp tục khóa mọi đề xuất khác.

### D23 — 49 Bits MVP = lộ trình học, không phải theo bộ (giải S1, S2) 🏗️

Giữ **số lượng 49** để không đổi quy mô và lịch. Thay **thành phần**:

| Nhóm | Số Bit | Nội dung |
|---|---|---|
| A — Kinh nền tảng | 10 | Hạnh Phúc (Bit mẫu), Chuyển Pháp Luân, Vô Ngã Tướng, Lửa Cháy, Châu Báu, Từ Bi, Kālāma, Kinh Rắn, Bại Vong, Girimānanda |
| B — Trường Bộ tiêu biểu | 10 | DN 1, 2, 11, 13, 15, 16, 22, 26, 27, 31 (gồm 4 kinh ưu tiên của Spec) |
| C — Trung Bộ tiêu biểu | 15 | MN 2, 7, 9, 10, 18, 21, 22, 26, 28, 61, 63, 86, 118, 131, 135 |
| D — Khái niệm nền | 14 | 5 khái niệm của Spec + Tam Bảo, Ngũ Giới, Bát Quan Trai, Nghiệp, Tam Học, Tứ Vô Lượng Tâm, Năm Triền Cái, Thất Giác Chi, Mười Ba-la-mật |

- **S1 đã giải:** Mangala (Sn 2.4) **nằm trong** MVP, là Bit mẫu của nhóm A.
- **S2 đã giải:** cả 49 Bits đều có batch và timeline (xem [`CONTENT_MVP_49.md`](./CONTENT_MVP_49.md)).
- Bit mẫu hiện có trong repo (Kinh Rắn, Sn 1.1) được giữ lại, thuộc nhóm A.
- 24 kinh Trường Bộ còn lại và phần Trung Bộ khác → **sau launch**, theo từng gói nội dung.

### D24 — Launch với Level 1–3; Level 4–10 cập nhật dần (sửa tiêu chí #2) 🏗️

- Launch: **mỗi Bit có Level 1–3 approved**. Riêng Bit mẫu Mangala có **đủ 10 level** để làm khuôn mẫu cho người viết nội dung.
- Khối lượng duyệt trước launch: 48 × 3 + 10 = **154 sự thật** (thay vì 490), giảm khoảng 3 lần.
- Level 4–10 phát hành qua các bản cập nhật nội dung. Mỗi gói phải ra **trước khi người học có thể chạm tới** level đó.

### D25 — Audio: theo Bit + kệ Level 1 (giải S3) 🧱

| Loại | Số clip | Bắt buộc launch |
|---|---|---|
| Tên Bit — Pali (giọng bản xứ) | 49 | ✅ |
| Tên Bit — Việt | 49 | ✅ |
| Kệ/câu Pali Level 1 | 49 | ✅ |
| Sự thật Level 2–10 (Việt) | — | ❌ Cho phép TTS ở chế độ Hành giả; thu âm sau |
| **Tổng** | **147** | Khớp với ngân sách khoảng 150 clip của Spec |

Chuẩn kỹ thuật giữ nguyên Spec: 44.1kHz, 128kbps, mono, 120–140 wpm, không tụng có giai điệu.

### D26 — QA Gate: chỉ `approved`, kiểm theo từng level (giải AC-57) 🏗️ ✅ **Đã thực hiện**

- Spec v2.0 (mới hơn) thay thế PRD v4.0 ở điểm này: **chỉ `approved` mới tới người học**.
- Gate áp dụng **cho từng level**: Bit đã approved nhưng level chưa approved thì level đó không hiển thị.
- Thẻ ở trạng thái `peerReviewed` chỉ xem được ở chế độ "Người thẩm định" (sau MVP).
- **Bản tạm cho người thẩm định (2026-12-03):** chạy bản debug với `--dart-define=MICROGEMS_CONTENT_PREVIEW=true` → hiện thêm `self_checked`/`peer_reviewed` kèm băng cảnh báo "BẢN XEM TRƯỚC". `draft`/`disputed` luôn bị chặn. Bản **release luôn tắt** (`kReleaseMode`) nên không ảnh hưởng người học thật.

### D27 — Chỉ số hiệu năng khả thi (thay "Cold start < 200ms") 🧱

| Chỉ số | Mục tiêu | Thiết bị |
|---|---|---|
| Cold start → khung hình đầu tiên | ≤ 2,0s (bản release) | Samsung A52, Redmi Note 10 |
| Warm start | ≤ 500ms | như trên |
| Chuyển thẻ | 60FPS, không rớt khung | như trên |
| Độ trễ audio so với thẻ | ≤ 50ms (giữ Spec) | như trên |
| Web — tải lần đầu (không kèm media) | ≤ 5s trên 4G; media tải dần | Chrome Android |

Lý do: mức 200ms cho cold start không khả thi với Flutter. Nếu giữ nguyên, D19 sẽ chặn launch vĩnh viễn vì một chỉ số không đo được một cách có ý nghĩa.

### D28 — MicroView và MicroGems: hai app riêng, chung engine (giải #9) 🏗️

- **Hai app, hai thương hiệu.** MicroView dạy kiến thức đời, MicroGems dạy kiến thức đạo. Không trộn nội dung: người tu cần sự tin cậy rằng **mọi nội dung đều qua học giả duyệt**, và quy trình QA 3 tầng chỉ áp dụng cho MicroGems.
- **Tiêu chí #9 được hiểu lại** thành: *tuân thủ hành vi Lifecycle + Dashboard của MicroView PRD v4.0*, không phải tích hợp code. Phần này đã có trong code (30 lượt xem, cất thẻ, mở lại sau 30 ngày, Dashboard 3 buổi).
- **Sau launch:** tách engine chung (`SeededShuffle`, lifecycle, session engine, SM-2) thành package dùng chung cho cả 2 repo để không phải duy trì 2 bản.

### D29 — Nguồn chuẩn và bản quyền bản dịch 🧱

- Pali theo PTS. Tiếng Việt theo bản dịch HT. Thích Minh Châu (D5). **Tên kinh tiếng Việt chuẩn hóa theo bản này** ở task 0.1.
- Trích dẫn ngắn dạng "MN 10" / "Sn 2.4", kèm ghi chú "Multiple editions vary" khi có tranh chấp (giữ Spec).
- **Bổ sung vào 0.3:** kiểm tra quyền sử dụng **bản dịch tiếng Việt**, không chỉ văn bản PTS. Sự thật nên **diễn ý + trích ngắn**, tránh chép nguyên văn dài cho tới khi có văn bản cho phép.

### D30 — Đo hiệu quả theo từng đối tượng (sửa tiêu chí #8) 🧱

| Nhóm thử | Quy mô | Chỉ số đạt |
|---|---|---|
| Gia đình (giữ Spec) | 5 gia đình | Tỉ lệ hoàn thành buổi ≥ 80% |
| Cư sĩ | 5 người | Sau 4 tuần: tỉ lệ nhớ đúng khi ôn ≥ 80%; ≥ 5 ngày học/tuần |
| Người tu | 5 vị | Như trên + góp ý của vị thầy hướng dẫn về độ chính xác và cách trình bày |

---

### D31 — Mã Bit theo SuttaCentral; quy trình duyệt nội dung bằng bảng tính 🧱 (2026-12-08)

- **Mã Bit (`id`) theo chuẩn SuttaCentral:** `snp` = Sutta Nipāta, `sn` = Saṃyutta, `an` = Aṅguttara, `mn`, `dn`, `khp`. Trước đây `sn1.1`/`sn2.4` dùng cho Sutta Nipāta → trùng nghĩa với Saṃyutta (SN 1.1, SN 2.4 là kinh khác). Đã đổi thành `snp1.1`/`snp2.4`; app tự chuyển tiến độ học sang id mới.
- **Duyệt nội dung (Spec 2.1):** `python3 tool/content_sheet.py export` → bảng CSV (Google Sheets/Excel) → học giả sửa/duyệt → `import` ghi lại JSON. `approved` bắt buộc có `reviewed_by`, `disputed` bắt buộc có `dispute_note`.
- **Cổng nội dung trong CI:** `dart run tool/validate_content.dart` chạy mỗi lần push; nội dung sai schema **chặn build**. App cũng kiểm tra khi nạp và bỏ qua Bit lỗi.
- **`realm` (Spec 1.1) chưa thêm:** Spec v1.7 (nơi định nghĩa giá trị `realm`) không có trong repo; hiện không có màn hình nào dùng. Sẽ thêm khi có định nghĩa, tránh tạo trường trùng nghĩa với `bit_type`/`pitaka`.

### D32 — Vòng đời thẻ (1.2) và Hội đồng AI duyệt nội dung 🧱 (2026-12-08)

**Vòng đời thẻ trong buổi học của bé (Spec 1.2, đã code ở `88e2bdd`):**
- Giai đoạn của thẻ = `số lượt xem ÷ 30` (lấy phần nguyên), tối đa bằng số level **approved liên tục từ L1**. Giai đoạn 0 = thẻ tên, chạy theo tốc độ của hồ sơ (500–2000 ms).
- Thẻ sự thật hiện trong `độ dài audio + 400 ms`. Nếu chưa có audio thì tính 75 ms/ký tự, giới hạn trong khoảng max(tốc độ hồ sơ, 3000) đến 25 000 ms. Chưa có audio thì hiện phụ đề để người lớn đọc to.
- Nhắc "cất thẻ" khi lượt xem ≥ 30 × (số level + 1). Thẻ đã cất không xuất hiện nữa. Mỗi buổi tối đa 5 thẻ sự thật.

**Hội đồng AI duyệt nội dung** (Thầy chọn: "người duyệt có thể là hội đồng AI đến từ Arena AI"):
- Mỗi sự thật (bit_id + level) được **≥ 2 mô hình AI độc lập** trên Arena chấm theo cùng một prompt ([`docs/review/HOI_DONG_AI.md`](review/HOI_DONG_AI.md)). **Mô hình đã soạn bản nháp không được chấm.**
- Mỗi kết luận ghi vào một cột `ai_1` / `ai_2` / `ai_3` của bảng duyệt, bắt đầu bằng **ĐẠT / SỬA / SAI**. `tool/content_sheet.py import` tự tính trạng thái:

| Kết luận của hội đồng | Trạng thái |
|---|---|
| Có ít nhất một SAI | `disputed` (`dispute_note` = lý do) |
| Có SỬA, hoặc chưa đủ 2 kết luận | giữ nguyên, sửa rồi chấm lại |
| ≥ 2 ĐẠT | `peer_reviewed` |
| ≥ 2 ĐẠT **và** PO đánh `x` ở cột `po_xac_nhan` | `approved` |

- `reviewed_by` ghi minh bạch là **"Hội đồng AI Arena (n mô hình) · PO xác nhận"**. Không bao giờ ghi hay trình bày như học giả duyệt.
- Rủi ro đã chấp nhận: AI có thể cùng sai (nhất là số kinh và cách đọc dị bản). Vì vậy tiêu chí launch #5 (`Verified_Citations_v2.pdf` có sign-off) **vẫn giữ nguyên**. Hội đồng AI giúp lọc nhanh, **không thay** người ký xác nhận.

**Mã Bit nhóm D (khái niệm):** dùng `dc1`–`dc14` (dhamma concept), **không** dùng mã SuttaCentral. Lý do: một khái niệm trích từ nhiều kinh, và nhiều kinh trong đó sẽ là Bit riêng ở nhóm B/C (MN 118, MN 135, DN 16…). Dùng mã kinh sẽ trùng id.

### D33 — Web công khai trên GitHub Pages; bỏ Linear 🧱 (2026-12-08)

- **Hosting:** repo đã chuyển sang công khai và bật GitHub Pages (Thầy). Workflow `web-preview.yml` tự xuất bản từ nhánh **`main`** (môi trường `github-pages` chỉ cho phép `main`) khi `flutter analyze` + `flutter test` đều đạt. Địa chỉ: https://pabhassaracitto.github.io/microgems/. Không dùng Netlify/Cloudflare.
- **Nội dung trên web:** bản **xem trước** (profile + `MICROGEMS_CONTENT_PREVIEW=true`) để người thử thấy 24 Bit `self_checked`. Mọi màn hình có **băng cảnh báo cố định** "BẢN THỬ NGHIỆM — nội dung chưa được kiểm duyệt…". Đây không phải bản phát hành: bản release vẫn chỉ hiện `approved` (D26).
- **Kanban:** bỏ Linear (hết gói miễn phí). `Plan.md` là nguồn kế hoạch duy nhất; có thể dùng GitHub Issue để trao đổi từng việc.

### D34 — Sản xuất audio: tiếng Việt bằng giọng AI, Pali bằng giọng người 🧱 (2026-12-08)

- **Tiếng Việt** (tên Bit 49 clip + sự thật Level 1–3, 154 clip): dùng **giọng AI** của Arena. Thầy chọn giọng qua các vòng nghe thử. Lần đầu là `voice-00`; sau đó Thầy nghe thêm các giọng nam kiểu sách nói Phật giáo và **chốt `voice-01` (giọng nam)**. Cả bộ tiếng Việt sẽ được đọc lại bằng giọng này để thống nhất một giọng (theo dõi bằng dòng “Giọng” trong `audio_kit.py status`). Thầy có thể thay bằng giọng từ phần mềm khác (ví dụ giọng Thiền Minh Đức): dùng `xuat-lo`/`nhap-lo`. Tên Bit tiếng Việt vẫn tính vào 147 clip bắt buộc của D25. Sự thật tiếng Việt là phần **thêm**, không chặn launch. D25 đã cho phép đọc máy ở phần này; nhờ có nó, cha mẹ không phải đọc to và người học Hành giả có thể nghe.
- **Tên riêng Pali trong câu tiếng Việt** được đọc theo cách Việt hóa, ghi trong [`docs/audio/phat_am.json`](audio/phat_am.json), ví dụ Ānanda → “A-nan-đa”. Chữ trên thẻ vẫn giữ nguyên Pali.
- **Pali** (tên Bit 49 clip + câu Pali Level 1, 49 clip): giữ **giọng người** như D25, không dùng giọng máy. Thầy quyết định **để sau**. Kịch bản thu âm đã có sẵn: [`docs/audio/THU_AM_PALI.md`](audio/THU_AM_PALI.md).
- **Tên file phẳng** theo dạng `assets/audio/<bit>_name_vi|name_pi|l<N>_vi|l1_pi.mp3`. Lý do: Flutter không đóng gói thư mục con của `assets/audio/`. Quy ước này thay cho dạng `[bit_id]_L[level]_pali.mp3` trong Spec. CI kiểm tra tên file và kiểm tra Bit/level tương ứng có tồn tại.
- **Câu chữ thay đổi:** mỗi clip lưu mã băm của câu chữ lúc thu trong `docs/audio/audio_manifest.json`. Khi Hội đồng sửa câu, `python3 tool/audio_kit.py status` báo clip đó là “cũ”, và chỉ cần đọc lại riêng clip ấy. Audio của level chưa `approved` không tới người học bản phát hành, vì gate D26 chặn ngay ở level.
- **Quy trình:** đọc theo lô, mỗi lô khoảng 1.400 ký tự. Sau đó cắt tự động bằng cách căn từng dấu câu với quãng lặng (`tool/audio_kit.py split`). Câu nào có tốc độ đọc lệch bất thường thì không ghi file. Mỗi clip được chuẩn hóa về 44,1 kHz · mono · MP3 128 kbps (Spec 2.5), âm lượng -16 LUFS.
- **Dung lượng:** đủ 203 clip tiếng Việt ước khoảng 35 MB ở 128 kbps. Con giữ đúng chuẩn Spec. Nếu đo D27 thấy app quá nặng, có thể hạ xuống 64 kbps mono (vẫn đủ cho giọng nói) mà không phải đọc lại.

### D35: Nhiều agent song song; HUB điều phối; hướng mỹ thuật ảnh 🧱 (2026-12-09)

- **Lý do:** Thầy thấy một agent làm một mình hơi chậm, nên mở nhiều phiên agent Arena chạy song song. Mô hình lấy theo In4Up (`AGENT-SYNC.md`, phiếu lane, mẫu PR), rút gọn cho cỡ dự án này.
- **HUB = `arena/6b629a34-microgems`** (từ 2026-12-24; trước đó `arena/fbcf9af0-microgems`, đã gộp nguyên lịch sử bằng fast-forward). HUB là cổng thu nhận yêu cầu của Thầy, viết phiếu việc, land PR, và là nơi **duy nhất** đưa code lên `main` (D33). Agent con làm trên nhánh phiên của mình và mở PR **vào HUB**. Lịch sử giữ thẳng: chỉ rebase, không merge commit.
- **Một nguồn sự thật:** `docs/project/AGENT-SYNC.md` (chỉ HUB sửa) là nơi Thầy đọc tiến độ. Phiếu việc nằm ở `docs/project/lanes/`, kèm câu nhắn mẫu trong `PROMPTS.md`. Danh sách file chỉ HUB được sửa nằm trong `AGENTS.md` §4.
- **Audio tiếng Việt do HUB giữ:** giọng `voice-01` gắn với phiên HUB, agent khác không tạo lại đúng giọng được (D34).
- **Hướng mỹ thuật ảnh Bit (lane L1):** không vẽ Đức Phật dạng người, dùng biểu tượng (lá và cây bồ-đề, bánh xe Pháp, bảo tọa trống, dấu chân, bảo tháp). Không chữ trong ảnh. Cả bộ cùng một phong cách minh họa mềm, nền sáng ấm, một chủ thể rõ, khổ vuông. Ảnh đầu tiên để Thầy chọn phong cách. Lý do: tôn trọng truyền thống, phù hợp cả cư sĩ lẫn người tu, và ảnh AI vẽ người/chữ dễ sai. Thầy có thể đổi.
- **Mã việc và xưng danh** (kế thừa In4Up, `docs/project/MA-VIEC-KHOP-LENH.md`): mỗi việc có mã `<VÙNG>-<SỐ>-<VIỆC>`, giống hệt nhau ở tiêu đề prompt, commit đầu, tiêu đề PR và cột 1 của AGENT-SYNC. Câu đầu tiên của agent con gửi Thầy là "CON NHẬN `<MÃ>` — nhánh `arena/<sha>-microgems`". Agent đăng ký bằng PR nháp trước khi viết code. Thầy chỉ cần nhắn "<MÃ> xong"; HUB tra mã ra PR và nhánh, nghiệm thu, rồi đóng.
- **`main` luôn tuyến tính** (Thầy chốt 2026-12-09): mọi PR chỉ land bằng rebase-merge. Agent chỉ rebase, không merge. Sau mỗi lần phát hành, HUB đồng bộ lại theo `main` (MA-VIEC-KHOP-LENH §6b). CI `linear-history.yml` chặn merge commit mới. 4 merge commit cũ (PR #1–#4) được miễn. Owner cần bật thêm khoá phía GitHub (ruleset "Require linear history", chỉ cho phép Rebase merge), vì token của agent không có quyền administration.
- **Việc mở đầu tiên:** `IMG-001-BIT-49` ảnh 49 Bit · `TEST-001-ANDROID-CI` test usecase/repo + CI build Android · `WEB-001-OFFLINE-SIZE` dung lượng + offline/PWA. Tất cả đều nằm trong Spec (D21).

### D36 — Dị bản, cách đánh số trích dẫn, và câu chú giải (ẩn mặc định) 🧱 (2026-12-10)

Thầy giao con chọn phương án hợp lý nhất cho 3 điểm Hội đồng AI nêu (D32). Thầy yêu cầu
thêm: câu chú giải **mặc định ẩn, bật lên được khi cần**.

**1. Dị bản AN 10.60, tưởng thứ 9: giữ `sabbasaṅkhāresu anicchāsaññā` (CST).**
- Bản Pali gốc của dự án là CST/VRI (D29). Nếu đổi sang dị bản thì câu Pali không còn khớp
  nguồn đã ghi.
- Danh sách mười tưởng đã có *aniccasaññā* ở vị trí số 1. Đọc *anicchā* (không mong cầu) ở
  vị trí số 9 thì không bị lặp, và khớp với tưởng số 8 *anabhirata* (không thích thú) đứng ngay trước.
- Tiếng Việt giữ "tưởng không mong cầu mọi hành". Dị bản PTS *aniccasaññā* ghi vào trường
  chú giải (mục 3) để minh bạch, không đưa vào câu học.

**2. Cách đánh số trích dẫn: một quy tắc cho cả gói.**
- **Kinh văn xuôi (DN, MN, SN, AN):** dùng **số SuttaCentral** (trùng hệ PTS mà bản dịch
  Anh/Việt hiện đại dùng). Mã Bit cũng theo hệ này (D31). Số đoạn CST ghi trong
  `source_note` khi lệch. Ví dụ: ba học là **AN 3.89** (CST đoạn [90]); AN 3.136 = CST [137].
  Hai điểm Hội đồng hỏi (dc10 AN 3.89, dc14 Bv 2) **đã đúng quy tắc, không cần sửa số**.
- **Kệ (Dhp, Sn, Bv, Thag…):** các bản in đánh số kệ khác nhau, và câu Pali của dự án lấy
  từ CST. Vì vậy ghi **số kệ theo CST, có nhãn rõ**, đúng như dữ liệu hiện có: `Buddhavaṃsa 2, kệ 118–119 (CST)`. Không ghi
  số kệ PTS nếu chưa đối chiếu được, vì ghi sai còn tệ hơn để trống.

**3. Câu diễn giải theo Chú giải hoặc truyền thống: giữ, nhưng tách ra và ẩn mặc định.**
- `fact_vi` **chỉ được nói điều có trong đoạn Pali trích**. Phần diễn giải (ví dụ dc6
  "các pháp và các hành", dc13 liên hệ Bojjhaṅga paritta) chuyển sang hai trường mới
  của từng level:
  - `chu_giai_vi`: câu giải thích, viết ngắn;
  - `chu_giai_nguon`: nguồn cụ thể, ví dụ "Chú giải Sāratthappakāsinī (SN 46.14)" hoặc
    "Truyền thống tụng hộ trì (paritta), không có trong kinh". **Không bịa nguồn.**
    Chưa tra được thì ghi "Chú giải, cần dẫn cụ thể" để Hội đồng kiểm.
- **Hiển thị:** công tắc "Hiện chú giải" ở Cài đặt, **mặc định tắt**. Khi bật thì hiện
  dưới câu học ở màn cha mẹ, màn Hành giả (mặt sau thẻ) và màn "Nguồn & trích dẫn". Buổi
  học của bé **không bao giờ** hiện chú giải, vì thẻ Doman phải ngắn.
- Chú giải không có audio và không chặn launch. Hội đồng AI chấm nó như một dòng riêng
  khi duyệt lại.
- **Thực hiện:** dữ liệu do `CONTENT-005-SUA-HOIDONG` làm, app do `APP-002-CHU-GIAI-TOGGLE`
  làm. Hai việc chạy song song được: tên trường đã chốt ở đây, và app hiện tại bỏ qua
  trường lạ trong JSON.

### D37 — Giấy phép: phi thương mại, bắt buộc ghi nguồn 🧱 (2026-12-11)

Thầy chỉ thị: *"Chọn bản nào mà phi thương mại đó. Nên ghi nguồn để đảm bảo gốc gác."*
Căn cứ bản kiểm tra `docs/legal/KIEM_TRA_GIAY_PHEP_v1.md` (CONTENT-010).

- **Mã nguồn:** [PolyForm Noncommercial 1.0.0](https://polyformproject.org/licenses/noncommercial/1.0.0)
  (file `LICENSE`). Lý do chọn thay cho CC BY-NC: đây là giấy phép viết riêng cho phần mềm
  (có cấp quyền sáng chế, điều khoản rõ cho bản sửa đổi), cho phép rõ ràng việc học cá nhân,
  **tu tập tôn giáo** (religious observance) và tổ chức từ thiện, giáo dục, tôn giáo; cấm dùng
  thương mại. Điều khoản *Notices* buộc mọi bản sao giữ các dòng `Required Notice:` → ghi nguồn
  bắt buộc.
- **Nội dung dự án tự làm** (diễn ý tiếng Việt, cấu trúc thẻ, ảnh Bit, audio tiếng Việt, tài
  liệu): [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) (file
  `LICENSE-CONTENT`). **BY** = phải ghi nguồn; **NC** = phi thương mại; **SA** = bản phái sinh
  phải giữ cùng giấy phép, nên không ai đóng gói lại thành sản phẩm bán được. Cùng giấy phép với
  opentipitaka.org.
- **Không thuộc hai giấy phép trên:** văn bản Pali CST (giữ điều kiện của VRI: phi thương mại,
  ghi công VRI; đang xin phép bằng văn bản), số hiệu SuttaCentral (CC0), tên kinh theo bản dịch
  HT. Thích Minh Châu (ghi công, chỉ diễn ý), font Noto (OFL), package (giấy phép riêng). Bản đồ
  đầy đủ ở file `NOTICE`.
- **Ghi nguồn trong app:** mục "Nguồn & giấy phép" ở Cài đặt, ghi công VRI, SuttaCentral,
  HT. Thích Minh Châu, Noto, Arena.ai, và giấy phép của MicroGems (việc `APP-004-NGUON-GIAY-PHEP`).
  Đây là nghĩa vụ ghi công của nguồn đang dùng, không phải tính năng mới, nên không trái D21.
- **Hệ quả:** hai giấy phép này **không** phải "mã nguồn mở" theo định nghĩa OSI (vì cấm thương
  mại); đổi lại khớp tinh thần pháp thí và điều kiện phi thương mại của VRI. Chủ bản quyền ghi
  trong `NOTICE` là "Pabhassaracitto and the MicroGems contributors". Mọi PR từ nay mặc nhiên
  đóng góp theo hai giấy phép này (ghi ở `AGENTS.md`). Đây là bản ghi kỹ thuật, không phải ý
  kiến pháp lý.

### D38 — Sửa cơ học cho khớp CST không làm mất kết quả Hội đồng 🧱 (2026-12-11)

Máy kiểm trích dẫn (`CONTENT-008`) tìm ra lỗi chép Pali một chữ và lệch định dạng `citation_full`
ở cả những dòng đã `peer_reviewed`. Bắt chấm lại cả vòng cho lỗi chính tả là phí và không thêm
an toàn.

- **Sửa cơ học** = (a) sửa `fact_pali` cho trùng **nguyên văn CST** mà không đổi phạm vi đoạn trích,
  (b) thêm nhãn `(CST)` / số kệ vào `citation_full` theo D36 §2. Sửa cơ học **giữ** `qa_status`
  và cột `ai_*`, nhưng phải có nhật ký từng dòng (cũ → mới, đoạn CST), và máy kiểm
  `tool/kiem_trich_dan.py` phải báo KHỚP sau khi sửa. HUB đối chiếu lại khi nghiệm thu.
- Sửa **đổi ý** (đổi phạm vi đoạn Pali, đổi `fact_vi`, đổi chú giải) vẫn theo D32: về
  `self_checked` và chấm lại.
- Dòng đang được Hội đồng chấm thì không sửa giữa chừng; đề xuất chờ hết vòng.

### D39 — Tiếng Việt ưu tiên theo HT. Thích Minh Châu 🧱 (2026-12-11) — *phần “ưu tiên” đã được D40 thay*

Thầy (PO), 2026-12-11: *“nên ưu tiên như ngài HT. Thích Minh Châu. Hoặc tham khảo opentipitaka.org.”*

- Khi diễn ý `fact_vi`, **thuật ngữ và cách hiểu** ưu tiên theo bản dịch HT. Thích Minh Châu.
  Đây là bổ sung cho D29 (D29 vốn đã chọn bản này làm chuẩn tiếng Việt). Đối chiếu tại opentipitaka.org
  hoặc bản in Đại Tạng Kinh Việt Nam.
  - Ví dụ (đã dò nguyên văn): `aggañña` → “được biết là tối sơ”, `assāsa` → “an ổn”, `sugati` → “cõi thiện”.
- Vẫn **diễn ý + trích ngắn** theo D29: dùng thuật ngữ và cấu trúc câu của Ngài, không chép nguyên văn
  đoạn dài cho tới khi có văn bản cho phép (thư xin phép đã soạn ở `CONTENT-013`).
- Hội đồng AI chấm thêm điểm này. Chỗ nào lệch thuật ngữ Minh Châu mà không có lý do thì chấm **SỬA**,
  kèm câu thay thế.
- **Nguồn dò nguyên văn:** kho `suttacentral/sc-data`, thư mục `html_text/vi/pli/sutta/<an|dn|mn|sn|kn>/…`
  (tác giả ghi “Thích Minh Châu”), đọc qua GitHub API:
  `gh api repos/suttacentral/sc-data/contents/html_text/vi/pli/sutta/an/an8/an8.39.html -H "Accept: application/vnd.github.raw"`.
  Trang web tương ứng: `suttacentral.net/<số kinh>/vi/minh_chau`.

**Bổ sung 2026-12-11 (Thầy quyết sau vòng 5):**
- **Cách gọi:** giữ “tỳ-khưu” (*“nghe có vẻ Nguyên Thủy hơn”*). Khi trích bản Ngài, đổi “Tỷ-kheo” → “tỳ-khưu”;
  tên riêng ghi theo Pali có dấu (“Kālāma”, không dùng “Kàlàmà”); “sa-môn, bà-la-môn” viết thường như cả bộ dữ liệu.
- **“Theo bản dịch”:** dc2#3 (AN 8.39) và dc11#3 (AN 3.65) dùng **nguyên văn** bản dịch của Ngài cho đúng đoạn Pali,
  ghi công trong chú giải của thẻ, trong `NOTICE` và màn hình “Nguồn và giấy phép”. Đây là ngoại lệ có ghi nguồn của
  D29 (diễn ý); thư xin phép bản dịch (`docs/legal/thu_xin_phep/BAN_DICH_MINH_CHAU_vi.md`) đã ghi rõ phạm vi trích này.
  Nếu không được phép thì quay về diễn ý.
- **Thầy duyệt thẳng** hai dòng này (`approved`, `reviewed_by` ghi tên PO), không cần thêm vòng Hội đồng: vòng 5
  (#43 THƯ-19, #44 THƯ-20) chỉ vướng việc chưa dò được bản Ngài, nay đã dò được.

### D40 — Pali gốc là chuẩn; bản dịch chỉ để tham khảo nghĩa 🧱 (2026-12-11)

Thầy (PO), 2026-12-11: *“Mình tin tưởng Pali gốc hơn là bản dịch, nên ưu tiên bản gốc và đảm bảo đúng nghĩa truyền đạt.
Bạn có thể tham khảo các nội dung tương đồng được dịch ra Srilanka, Myanmar hay Thái để tham khảo nghĩa, nào sát Pali
thì lấy nó cho VN.”*

**Thay phần “ưu tiên Minh Châu” của D39.** Thứ tự căn cứ khi viết hoặc duyệt `fact_vi`:
1. **Pali gốc CST/VRI** (`VipassanaTech/tipitaka-xml`, D36). Đây là chuẩn cuối cùng về chữ và nghĩa.
2. **Chú giải (Aṭṭhakathā) trong CST** khi chữ Pali có nhiều nghĩa. Ví dụ *attadīpa* là “hòn đảo” (Sv: *mahāsamuddagatadīpaṃ viya*);
   *ñāya* là Thánh đạo tám ngành (Ps).
3. **Bản dịch để tham khảo nghĩa**, cùng một đoạn, đọc qua `suttacentral/sc-data` `html_text/<ngôn ngữ>/pli/sutta/…`:
   - Myanmar `my` (Pitaka Myanmar Translation; theo bản CST);
   - Thái `th` (Siam Rath);
   - Sri Lanka `si` (A.P. de Zoysa);
   - Việt `vi` (HT. Thích Minh Châu).
   Chọn cách hiểu **sát Pali và chú giải nhất**, rồi viết tiếng Việt theo cách hiểu đó.
4. Thuật ngữ tiếng Việt: dùng từ Hán-Việt hoặc thuần Việt **đúng với thuật ngữ Pali**. Ví dụ *cetanā* là “tư”, *manasikāra* là “tác ý”.
   Thuật ngữ của HT. Thích Minh Châu vẫn là lựa chọn ưu tiên **khi nó sát Pali ngang các bản khác**.

Giữ nguyên từ D39: “tỳ-khưu”; tên riêng theo Pali CST có dấu (ví dụ “Kesamutta”, không theo dị bản PTS “Kesaputta”);
“sa-môn, bà-la-môn” viết thường; D29 diễn ý và trích ngắn.

Hai dòng nguyên văn Minh Châu (dc2#3, dc11#3) **được xét lại theo Pali**. Chỗ nào bản dịch lệch nghĩa Pali thì đề xuất sửa,
Thầy duyệt. Đã thấy ở dc11#3: “cõi đời này” cho *saggaṃ lokaṃ*; chú thêm “(do ta làm vô ý hay cố ý)” không có trong Pali hay
chú giải. Xem `docs/review/thuat_ngu/HUB-TONG-HOP-THUAT-NGU.md`.

Hội đồng AI chấm theo thứ tự căn cứ này. Lệch **nghĩa Pali** thì chấm SỬA; khác chữ Minh Châu mà vẫn sát Pali thì **không** chấm SỬA.

**Đã áp (2026-12-12).** Thầy: *“Hãy chỉnh lại theo khuyến nghị. nhưng nhớ có lưu vết để khi cần truy cứu hay thay đổi lại.”*
HUB áp 6 dòng A1–A6 (dn16#3, dn31#1, mn7#1, mn2#2, dc9#1, dc11#3), giữ mọi dòng khác; Pali không đổi; 6 dòng về `self_checked`
(D38), gói v20, mở Hội đồng vòng 6 (THƯ-23/24). Từ đây dc11#3 **không còn nguyên văn** bản Minh Châu: ghi công đổi thành
“dựa theo bản dịch HT. Thích Minh Châu, sửa theo Pali”; ngoại lệ trích nguyên văn của D39 chỉ còn dc2#3 (AN 8.39).
**Vết sửa** (chữ cũ nguyên văn, căn cứ Pali/chú giải/bản dịch, cách hoàn lại từng dòng hoặc cả đợt):
[`docs/review/sua_doi/HUB-SUA-D40.md`](review/sua_doi/HUB-SUA-D40.md).

### D41 — Tên Việt 49 Bit: theo tựa CST, trừ 4 tên người dùng đã quen 🧱 (2026-12-24)

Thầy (PO), duyệt đề xuất THƯ-28 (PR #55): *“giữ kinh Kalama vì để tên kia sợ người dùng không nhận ra. Giữ tên Kinh Niệm Xứ
để khỏi trùng, giữ kinh Thanh Cầu vì người dùng quen thuộc. Để là kinh giáo thọ Thi-ca-la-viet còn lại ưu tiên theo CST.”*

- **Nguyên tắc:** `name_vi` dịch sát **tựa CST** (D40). Ngoại lệ khi tên CST làm người dùng không nhận ra kinh, hoặc làm hai Bit
  trùng tên. Khi đó giữ tên quen thuộc, còn tựa CST vẫn hiện ở `name_pali`.
- **Giữ (ngoại lệ):** an3.65 Kinh Kālāma · mn10 Kinh Niệm Xứ (tránh trùng DN 22 Kinh Đại Niệm Xứ) · mn26 Kinh Thánh Cầu ·
  dn31 Kinh Giáo Thọ Thi-ca-la-việt.
- **Đổi theo CST (13):** snp2.4, sn35.28, snp2.1, snp1.8, dc4, dc5, dc8, mn7, mn61, mn63, dn11, dn26, dn27.
- Đổi tên là đổi chữ hiển thị, không đổi Pali hay nội dung các level, nên **không** đổi `qa_status` (D38). Thu lại 13 clip
  `<bit>_name_vi` (voice-01), gói v22.
- **Vết sửa** (tên cũ → mới, căn cứ, cách hoàn lại): [`docs/review/sua_doi/HUB-SUA-TEN-D41.md`](review/sua_doi/HUB-SUA-TEN-D41.md).

## 2. Launch Criteria v2.1 (thay Phần 5 của Spec v2.0 — vẫn áp dụng D19: thiếu 1 = không launch)

| # | Tiêu chí | Thay đổi so với v2.0 |
|---|---|---|
| 1 | 49 Bits theo danh mục D23 | Thành phần đổi, số lượng giữ |
| 2 | Mỗi Bit có Level 1–3 approved; Mangala đủ 10 | D24 |
| 3 | Audio native: tên Bit Pali + Việt, kệ Pali Level 1 (147 clip) | D25 |
| 4 | 100% nội dung hiển thị có `qa_status = approved` (theo từng level) | D26 — gate kỹ thuật **đã có** |
| 5 | `Verified_Citations_v2.pdf` có sign-off | Giữ |
| 6 | Phiên học ≥ 60FPS khi offline | Giữ |
| 7 | Hiệu năng theo D27 | Thay "< 200ms" |
| 8 | Thử nghiệm người dùng theo D30 | Thêm cư sĩ và người tu |
| 9 | Tuân thủ Lifecycle + Dashboard của MicroView PRD v4.0 | D28 — hiểu lại |

---

## 3. Việc đã làm ngay (trong phạm vi Spec, không thêm tính năng)

| Việc | Spec | Thay đổi |
|---|---|---|
| QA gate chỉ `approved`, theo từng level | §1.4 / D26 | `bit_hive_model.dart`, `bit_entity.dart`, `qa_gate_service.dart`, `bit_repository_impl.dart` + 4 test |
| Gỡ trích dẫn khỏi buổi học của bé | §1.3 | `session_screen.dart` |
| Màn "Nguồn & trích dẫn" chỉ cho cha mẹ (thay trang tạm) | §1.3 | `intelligence_program_screen.dart`, `parent_ip_panel.dart`; nút 📖 trên thẻ mục học |
| Thống kê Dashboard chỉ đếm thẻ approved | §1.4 | `bit_provider.dart` |

## 4. Việc tiếp theo (theo thứ tự đòn bẩy)

1. **D22 — Chế độ Hành giả:** trường `learnerType`, màn ôn tập chủ động, lịch SM-2. Đây là việc có tác động lớn nhất tới đối tượng chính.
2. **1.1:** thêm `realm` và nhóm "Kinh nền tảng" (`foundation_suttas`) vào danh mục; kiểm tra Level 1–3 khi import.
3. **Phase 0 (con người):** tìm học giả Pali, thu âm thử 5 clip, kiểm tra bản quyền **cả PTS lẫn bản dịch Việt**.
