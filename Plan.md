# MicroGems — Kế hoạch dự án chính thức (Project Plan)

> **Sản phẩm:** MicroGems — Học Phật học Theravāda cho **cư sĩ, người tu** và **gia đình có trẻ nhỏ**
> **Nền tảng:** Flutter (Android / iOS / Web / Desktop), offline-first
> **Tài liệu gốc:** PRD v4.0 (AC-xx trong code) + **[Spec v2.0 Deployment Edition](docs/SPEC_v2.0_DEPLOYMENT.md)** (bàn giao vòng 10)
> **Audit Spec ↔ code:** [docs/AUDIT_v2.0.md](docs/AUDIT_v2.0.md) · **Quyết định G0:** [docs/DECISIONS_v2.1.md](docs/DECISIONS_v2.1.md) · **49 Bits:** [docs/CONTENT_MVP_49.md](docs/CONTENT_MVP_49.md)
> **Cập nhật:** 2026-12-08 · Branch: `arena/fbcf9af0-microgems` · Base commit: `b5505a7`
> **Trạng thái tổng thể:** M0 xong; **G0 đã chốt** (D22–D33); chế độ Hành giả (1.6), ContentValidator (1.1), IP Renderer (1.2), pipeline bảng duyệt (2.1) đã có code — CI xanh (analyze 0 lỗi, test pass). Web công khai: GitHub Pages (D33). Bản nháp nội dung: **49/49 Bit** (nhóm A 10 · B 10 · C 15 · D 14 = 154 sự thật), tất cả `self_checked` — **0 approved**, chờ Hội đồng AI + PO duyệt (D32). Launch Criteria v2.1: **0/9** (riêng gate kỹ thuật của tiêu chí #4 đã có).
> **Scope Hardlock (D21):** chỉ mở lại một lần cho D22 (chế độ Hành giả); mọi đề xuất khác vẫn bị khóa tới khi launch.

---

## Mục lục

1. [Tầm nhìn & phạm vi](#1-tầm-nhìn--phạm-vi)
2. [Người dùng & giá trị](#2-người-dùng--giá-trị)
3. [Yêu cầu nghiệp vụ (PRD v4.0 — AC)](#3-yêu-cầu-nghiệp-vụ-prd-v40--ac)
4. [Kiến trúc kỹ thuật](#4-kiến-trúc-kỹ-thuật)
5. [Milestones (theo Spec v2.0)](#5-milestones-theo-spec-v20)
6. [Kanban](#6-kanban)
7. [Launch Criteria & tiến độ](#7-launch-criteria--tiến-độ)
8. [Kế hoạch nội dung & QA](#8-kế-hoạch-nội-dung--qa)
9. [Deploy Web](#9-deploy-web)
10. [Rủi ro & giảm thiểu](#10-rủi-ro--giảm-thiểu)
11. [Định nghĩa hoàn thành (Definition of Done)](#11-định-nghĩa-hoàn-thành-definition-of-done)

---

## 1. Tầm nhìn & phạm vi

**Đối tượng (D22):** 🧘 **Hành giả** — cư sĩ và người tu học Phật học (nhớ lại chủ động + lặp lại ngắt quãng, trích dẫn luôn hiển thị) · 👶 **Gia đình** — trẻ nhỏ học theo Glenn Doman. Hai chế độ dùng **chung một kho nội dung và một quy trình QA**.

MicroGems biến Tam Tạng Theravāda (Kinh — Luật — Luận) thành các **"thẻ học" (Bit)** hiển thị nhanh theo nhịp Doman: mỗi thẻ hiện 500–2000ms, lặp lại 3 buổi/ngày, mỗi buổi tối đa 30 thẻ, thứ tự xáo trộn khác nhau mỗi buổi. Bé ghi nhớ tên bài kinh, khái niệm Pháp học và các sự thật trí tuệ (Intelligence Program) kèm trích dẫn học thuật, trong khi cha mẹ theo dõi tiến độ và quyết định cất thẻ khi bé đã thuộc (sau 30 lần xem).

**Trong phạm vi (MVP → v1.0):**

- **MVP = 49 Bits Kinh Tạng theo lộ trình học** (D23: 10 kinh nền tảng + 10 Trường Bộ + 15 Trung Bộ + 14 khái niệm nền), Level 1–3 approved (D24), audio 147 clip (D25)
- **Hai chế độ học (D22):** Hành giả (cư sĩ/người tu) và Gia đình (trẻ em)
- Hồ sơ bé (đa hồ sơ), tối đa 10 mục học đang hoạt động
- Buổi học Doman: 3 buổi/ngày, shuffle theo seed, cap 30 thẻ, ghi view, hỏi cất thẻ
- Dashboard: tiến độ 3 buổi, thống kê danh mục, cảnh báo retiring >70%
- Intelligence Program: 10 cấp sự thật/bài kinh, chỉ phát hành khi QA approved
- Offline-first bằng Hive; seed dữ liệu từ JSON trong assets
- Audio Việt/Pali + TTS fallback; nhắc lịch học

**Ngoài phạm vi (sau v1.0):**

- Đồng bộ đám mây / tài khoản người dùng
- Luận Tạng (Abhidhamma) và Luật Tạng — **ngoài MVP** theo Spec v2.0 (MVP chỉ Kinh Tạng)
- Chế độ Problem Solving / Abhidhamma nâng cao cho bé lớn (hằng số đã có, chưa làm UI)
- Quản trị nội dung trên web (hiện nội dung đi kèm app dưới dạng JSON)

---

## 2. Người dùng & giá trị

| Người dùng | Nhu cầu | Giá trị MicroGems mang lại |
|---|---|---|
| Bé (2–8 tuổi) | Học nhanh, không nhàm chán | Thẻ chữ lớn tương phản cao, nhịp nhanh, 3 buổi ngắn mỗi ngày |
| Cha mẹ | Biết con học tới đâu, kiểm soát nội dung | Panel thông tin cha mẹ (sự thật + trích dẫn), cảnh báo retiring, quyết định cất thẻ |
| Ban biên tập / QA | Nội dung chính xác theo Tam Tạng | QA Gate AC-57: chỉ phát hành thẻ `approved`/`peerReviewed`, có citation đầy đủ |

---

## 3. Yêu cầu nghiệp vụ (PRD v4.0 — AC)

| Mã | Yêu cầu | Trạng thái |
|---|---|---|
| AC-01 | Chữ tương phản cao, cỡ lớn cho bé | ✅ Đã làm (`BitCardWidget`, theme `displayLarge` 72sp) |
| AC-02 | Local DB offline-first bằng Hive | ✅ Đã làm (4 box: bits, progress, sessions, profiles) |
| AC-09 | Tối đa 30 thẻ / buổi học | ✅ Đã làm (`maxSessionCards`, `StartSessionUseCase`) |
| AC-10 | Thứ tự thẻ khác nhau 100% mỗi buổi (seeded shuffle) | ✅ Đã làm (`SeededShuffle`, seed = ngày + buổi + childId) |
| AC-11 | 3 buổi học / ngày | ✅ Đã làm (`sessionsPerDay`, badge trên Dashboard) |
| AC-14 | Cất thẻ sau 30 lần xem, hỏi cha mẹ trước | ✅ Đã làm (`recordView`, `RetirementPromptOverlay`) |
| AC-21 | Cảnh báo khi >70% thẻ đang retiring | ✅ Đã làm (`hasWarning`, badge cam trên thẻ danh mục) |
| AC-22 | Tối đa 10 mục học đang hoạt động | ✅ Đã làm (`maxActiveCategories`, `canAddCategory`) |
| AC-37 | Preload 5 audio, độ trễ audio ≤ 50ms | ✅ code (2026-12-08): cửa sổ 5 clip (thẻ hiện tại + kế tiếp) nạp sẵn, phát bằng tua về đầu · ⏳ đo độ trễ trên máy thật (3.3) |
| AC-41 | Parser trích dẫn học thuật ("Sn 2.4" → "Sutta Nipāta 2.4") | ⚠️ Khung — `formatCitation()` mới trả `citationFull` |
| AC-51 | Nhắc lịch học 08:30 / 13:00 / 17:30 | ✅ code (2026-12-08): công tắc "Nhắc giờ học" ở Dashboard (mặc định tắt, xin quyền khi bật), lên lịch 7 ngày × 3 mốc, mở app là lên lịch lại · Android/iOS/macOS; web/Windows ẩn · ⏳ thử trên máy thật (3.3) |
| AC-57 | Chỉ phát hành thẻ QA `approved`/`peerReviewed` | ✅ Đã làm (`QAGateService.canRelease`, repo chỉ lấy approved) |
| PRD §4 | Timing Doman: mặc định 800ms, min 500ms, max 2000ms | ✅ Đã làm (`AppConstants`, tốc độ theo hồ sơ bé) |
| PRD §5 | Seed DB từ assets lần đầu chạy | ✅ Đã làm (`AssetBitLoader.seedDatabaseIfEmpty`) |

---

## 4. Kiến trúc kỹ thuật

```
lib/
├── core/
│   ├── constants/app_constants.dart   # Hằng số PRD v4.0 / AC-xx
│   ├── theme/app_theme.dart           # Theme Material 3, chữ lớn tương phản cao
│   └── utils/seeded_shuffle.dart      # Fisher-Yates theo seed (AC-10)
├── domain/
│   ├── entities/                      # BitEntity, ProgressEntity, SessionEntity
│   ├── repositories/                  # BitRepository, SessionRepository (interface)
│   └── usecases/start_session_usecase.dart
├── data/
│   ├── datasources/asset/asset_bit_loader.dart   # Load JSON → Hive
│   ├── datasources/local/hive_init.dart          # 4 box + 9 adapters
│   ├── models/bit_hive_model.dart (+ .g.dart)    # 4 model Hive + 4 enum
│   └── repositories/*_impl.dart
├── presentation/
│   ├── providers/                     # Riverpod: bit, profile, session
│   ├── screens/                       # dashboard, session, intelligence
│   └── widgets/                       # bit_card, parent_ip_panel, retirement_prompt…
└── services/                          # audio, notification, qa_gate
```

**Quyết định kỹ thuật đã chốt:**

- State management: **Riverpod** (`StateNotifier` + `FutureProvider.family`)
- Lưu trữ: **Hive** (offline-first), 4 box, typeId 0–4 cho model và 10–13 cho enum
- Nội dung: JSON trong `assets/data/` (`index.json` → từng file bit), seed vào Hive lần đầu
- Vòng đời thẻ: `newBit → learning (≤25) → retiring (≤30) → archived`, reintroduce sau 30 ngày để mở cấp IP tiếp theo

---

## 5. Milestones (theo Spec v2.0)

> Milestone được ánh xạ 1-1 với Phase của Spec v2.0. Mã việc (0.1, 1.3…) giữ nguyên như Spec để dễ đối chiếu.
> Tuần 1 = tuần Product Owner chốt S1/S2 và đội ngũ đồng thuận D21.

### M0 — Nền móng kỹ thuật ✅ DONE (2026-12-03)

- [x] Hive adapters (`bit_hive_model.g.dart`), assets, session timing thật, test thật, metadata web
- [x] Sửa lỗi "tạo hồ sơ xong đứng im", Dashboard không cập nhật, session state
- [x] `flutter build web --release` chạy thành công trên máy người dùng
- [x] Đưa Spec v2.0 vào repo + Audit Spec ↔ code

### G0 — Cổng quyết định ✅ ĐÃ CHỐT (2026-12-03) → [DECISIONS_v2.1](docs/DECISIONS_v2.1.md)

- [x] **S1** → D23: Mangala nằm trong MVP, là Bit mẫu nhóm A
- [x] **S2** → D23: 49 Bits theo lộ trình học, cả 5 batch đều có lịch ([CONTENT_MVP_49](docs/CONTENT_MVP_49.md))
- [x] **S3** → D25: audio theo Bit + kệ Level 1 = 147 clip
- [x] **AC-57** → D26: chỉ `approved`, kiểm theo từng level (**đã code**)
- [x] **U1** → D27: cold start ≤ 2,0s đến khung hình đầu; warm start ≤ 500ms
- [x] **#9** → D28: 2 app riêng, chung engine; tiêu chí #9 = tuân thủ Lifecycle + Dashboard
- [x] **Đối tượng** → D22: thêm chế độ Hành giả cho cư sĩ/người tu
- [ ] Điền tên Owner cho 7 vai trò (Spec Phần 3) — việc của Product Owner

### M1 — Phase 0: Trước khi code (Tuần 1–2) · Human

- [ ] 0.1 Academic Verification → `Verified_Citations_v1.pdf` (Product Owner + Pali Scholar)
- [ ] 0.2 Native Pali Audio Pilot → 5 file .mp3 approved (Content Lead) — *Thầy quyết để sau (D34); kịch bản sẵn ở `docs/audio/THU_AM_PALI.md`*
- [ ] 0.3 Legal & License Check — PTS + **bản dịch Việt HT. Thích Minh Châu** (D29) + ảnh (Product Owner)
- [x] 0.5 Chuẩn hóa tên Việt của 49 Bits ✅ 2026-12-24 — *theo tựa CST (D40) với 4 ngoại lệ quen thuộc (D41): THƯ-28 (PR #55) đề xuất, Thầy duyệt; 13 tên đổi, gói v22, vết `docs/review/sua_doi/HUB-SUA-TEN-D41.md`*
- ~~0.4 Shape Code Mockup~~ → sau launch (D22: là phân loại Vi Diệu Pháp, ngoài MVP)

**Nghiệm thu:** `Verified_Citations_v1.pdf`, 5 clip pilot, kết luận pháp lý, danh mục 49 Bits đã chuẩn hóa tên.

### M2 — Phase 1: Foundation (Tuần 3–6) · Dev

- [x] 1.1 Schema + kiểm tra khi import ✅ 2026-12-08 — `ContentValidator` (level liên tục, citation, enum, NFC, `approved` phải có `reviewed_by`, cảnh báo < 3 level); app bỏ qua Bit lỗi; id chuẩn SuttaCentral (D31). *Còn `realm`: chờ định nghĩa Spec v1.7 (D31)*
- [x] 1.2 IP Renderer ✅ 2026-12-08 (`88e2bdd`, CI 54 test pass): thẻ bé đi từ thẻ tên → L1 → L2… mỗi 30 lượt xem, chỉ level approved; ảnh toàn màn hình + audio theo level (`AssetCatalog`); phụ đề đọc to khi chưa có audio; nhắc cất thẻ; màn cha mẹ hiện level đang học (D32). *Ảnh/audio thật còn chờ 0.4*
- [x] 1.3 Citation Panel: đã gỡ khỏi buổi học của bé; màn "Nguồn & trích dẫn" chỉ cho cha mẹ (`citation_full` + `reviewed_by` + `qa_status`) ✅ 2026-12-03
- [x] 1.4a QA Gate chỉ `approved` + theo từng level ✅ 2026-12-03
- [x] 1.4b Admin/Reviewer panel đổi `qa_status` ✅ 2026-12-10 — *`APP-001-REVIEW-PANEL` (PR #13) (bảng duyệt chỉ có ở bản xem trước, PO xác nhận rồi xuất danh sách cho `tool/hoi_dong.py po`)* — *(đã có chế độ xem trước cho người duyệt: `--dart-define=MICROGEMS_CONTENT_PREVIEW=true`, chỉ bản debug, hiện `self_checked`/`peer_reviewed`, không bao giờ `draft`/`disputed`)*
- [x] **1.6 Chế độ Hành giả (D22):** chọn loại hồ sơ (Cư sĩ / Người tu / Trẻ em), màn ôn chủ động (tên → nhớ → lật → Quên/Khó/Nhớ/Dễ, phím Space + 1–4), lịch SM-2 (`lib/domain/srs/srs_scheduler.dart`), mở level kế khi khoảng ôn ≥ 21 ngày, trích dẫn luôn hiển thị, tùy chọn ưu tiên Pali — ✅ code 2026-12-03 · ⏳ chờ `flutter test` + chạy thử 1 tuần
- [x] 1.5 Offline: cấu trúc starter pack 49 Bits; chiến lược tải dần cho Web (80–120MB) ✅ 2026-12-10 — *Android: mọi asset nằm trong APK. Web: `WEB-002-STARTER-PACK` (PR #14) có nút tải gói (tải dần, tiếp tục được) và kiểm offline bằng Chromium trong CI. Còn `WEB-003-MEDIA-CACHE`: giữ gói qua các lần cập nhật* — *web offline (service worker) + đo dung lượng tự động đã có (`WEB-001-OFFLINE-SIZE`, [kết quả](docs/project/lanes/WEB-001-ket-qua.md)): release 58,7 MB / 120 MB; chưa kiểm trình duyệt thật*
- [ ] **Làm song song nhiều agent (D35):** HUB `arena/6b629a34-microgems` điều phối. Tiến độ xem tại [`docs/project/AGENT-SYNC.md`](docs/project/AGENT-SYNC.md), phiếu việc ở [`docs/project/lanes/`](docs/project/lanes/README.md). Đợt 1: `TEST-001-ANDROID-CI` ✅ · `WEB-001-OFFLINE-SIZE` ✅ · `IMG-001-BIT-49` ảnh (đang làm). **Đợt 2 (2026-12-09):** 4 phiếu Hội đồng AI `CONTENT-001…004` (đường găng: 0/154 `approved`) · `APP-001-REVIEW-PANEL` (1.4b) · `WEB-002-STARTER-PACK` (1.5 + 3.4) ([giao thức khớp lệnh](docs/project/MA-VIEC-KHOP-LENH.md))
- [ ] Hoàn thiện kỹ thuật còn thiếu: ~~preload audio (AC-37)~~ ✅ 2026-12-08, ~~nhắc lịch (AC-51)~~ ✅ 2026-12-08, ~~test usecase/repo~~ ✅ 2026-12-09 (`TEST-001-ANDROID-CI`: 81 test + CI build APK Android) — *(CI đã có: `.github/workflows/web-preview.yml`)*

**Nghiệm thu:** import Bit mẫu Mangala đủ 10 levels, render đúng ở cả 2 chế độ; thẻ/level chưa approved bị chặn 100%; người lớn ôn được 1 tuần với lịch SM-2.

### M3 — Phase 2: Content Production (Tuần 3–16, song song M2) · Content → [CONTENT_MVP_49](docs/CONTENT_MVP_49.md)

- [x] 2.1 Content Pipeline ✅ 2026-12-08 — `tool/content_sheet.py export/import` (CSV ⇄ JSON cho Google Sheets/Excel) + `tool/validate_content.dart` chặn CI
- [ ] **Hội đồng AI vòng 1 xong (2026-12-10):** 308/308 kết luận, **85/154 `peer_reviewed`**, 69 dòng SỬA, 0 SAI → `CONTENT-005-SUA-HOIDONG` sửa rồi chấm lại; chú giải tách riêng, mặc định ẩn (D36, `APP-002-CHU-GIAI-TOGGLE`). Ảnh **15/49** (`IMG-002-BIT-34` làm 34 ảnh còn lại)
- [ ] **Đợt 3 đã land (2026-12-10):** 69 dòng đã sửa + 9 chú giải có nguồn (`CONTENT-005`), công tắc chú giải mặc định tắt (`APP-002`), **ảnh 49/49** 1,60 MB (`IMG-002`), cache media bền qua các lần cập nhật web (`WEB-003`). Còn: Hội đồng vòng 2 cho 69 dòng (`CONTENT-006` + `CONTENT-007`), thu lại 41 clip audio cũ sau vòng 2, vẽ lại ảnh dc11 (`IMG-003`)
- [ ] Batch 1: A1 Mangala ★ đủ 10 level — Bit mẫu, QA 3 tầng (Tuần 3–4, sau 0.1) — *bản nháp `assets/data/sn2.4.json` đã có: Pali đối chiếu CST (VRI), tiếng Việt là diễn ý **chưa đối chiếu** bản HT. Thích Minh Châu → `self_checked`, chờ học giả*
- [ ] Batch 2: A2–A10 Kinh nền tảng, Level 1–3 (Tuần 5–8) — *bản nháp 27 sự thật đã có (Pali nguyên văn CST, tiếng Việt diễn ý) → `self_checked`, chờ học giả*
- [ ] Batch 3: B1–B10 Trường Bộ, Level 1–3 (Tuần 7–11) — *bản nháp 10 Bit / 30 sự thật đã có (`dn1`…`dn31`, Pali CST, tiếng Việt diễn ý) → `self_checked`, chờ Hội đồng AI (D32) (2026-12-08)*
- [ ] Batch 5: D1–D14 Khái niệm Pháp học, Level 1–3 — *bản nháp 14 Bit / 42 sự thật đã có (`dc1`–`dc14`, Pali CST, tiếng Việt diễn ý) → `self_checked`, chờ Hội đồng AI (D32)*
- [ ] Batch 4: C1–C15 Trung Bộ, Level 1–3 (Tuần 9–14) — *bản nháp 15 Bit / 45 sự thật đã có (`mn2`…`mn135`, Pali CST, tiếng Việt diễn ý) → `self_checked`, chờ Hội đồng AI (D32) (2026-12-08)*
- [ ] 2.5 Audio 147 clip (D25) — 44.1kHz/128kbps/mono (Tuần 10–16) — *đang làm (D34): tên Bit tiếng Việt **49/49** + sự thật tiếng Việt **154/154** (giọng AI, `tool/audio_kit.py`); Pali 0/98 — để sau. Thầy đổi sang giọng nam `voice-01` → đã đọc lại cả bộ: ✅ **203/203** clip tiếng Việt, một giọng `voice-01` (2026-12-09)*

**Nghiệm thu:** 154 sự thật approved; 147 clip audio approved.

### M4 — Phase 3: Integration Test (Tuần 14–18) · QA

- [ ] 3.1 Thử nghiệm người dùng (D30): 5 gia đình (completion ≥80%) + 5 cư sĩ + 5 người tu (nhớ đúng ≥80% sau 4 tuần)
- [ ] 3.2 Academic Final Check → `Verified_Citations_v2.pdf` có sign-off
- [ ] 3.3 Performance (D27) — cold start ≤2,0s, warm ≤500ms, audio lag ≤50ms, 60FPS (Samsung A52, Redmi Note 10)
- [ ] 3.4 Offline — airplane mode 49 Bits, resume download, ≤150MB — *phần web đã kiểm bằng Chromium headless trong CI (`web-e2e.yml`: offline reload, resume, Range 206); còn thiếu thiết bị thật (Android chế độ máy bay, Safari iOS)*

**Nghiệm thu:** đạt đủ 9/9 Launch Criteria (D19) → 🚀 LAUNCH.

### Sau launch (khóa bởi D21)

Level 4–10 (gói nội dung), Luật Tạng (chỉ hồ sơ người tu), Luận Tạng + Shape Code ▲●■, FSRS, engine chung với MicroView (D28), Problem Solving, đồng bộ đám mây, CMS web, đa ngôn ngữ.

---

## 6. Kanban

> Kanban nằm ngay trong file này (không dùng Linear nữa — hết gói miễn phí, 2026-12-08). Mã thẻ dùng mã việc của Spec v2.0. Repo đã công khai: khi cần trao đổi theo từng việc có thể mở GitHub Issue, nhưng file này vẫn là nguồn chính.

### 📥 Backlog (sau launch — khóa bởi D21)

| # | Thẻ | Ghi chú |
|---|---|---|
| B-01 | Luật Tạng — Pārājika | Ngoài MVP |
| B-02 | Luận Tạng — 52 Tâm sở (Abhidhamma) | Ngoài MVP · rủi ro quá tải nhận thức |
| B-03 | Chế độ Problem Solving | Ngoài MVP |
| B-04 | Đồng bộ đám mây / backup | Ngoài MVP |
| B-05 | CMS nội dung trên web | Ngoài MVP |
| B-06 | Đa ngôn ngữ (EN/TH) | Ngoài MVP |

### ⛔ Blocked

| # | Thẻ | Chờ |
|---|---|---|
| G-TEAM | Điền Owner 7 vai trò | Product Owner |

### 📋 To Do

| # | Thẻ | Milestone | Owner | Phụ thuộc |
|---|---|---|---|---|
| 0.1 | Academic Verification | M1 | PO + Pali Scholar | — |
| 0.2 | Native Pali Audio Pilot (5 clip) | M1 | Content Lead | — |
| 0.3 | Bản quyền PTS + bản dịch Việt + ảnh (D29) | M1 | PO | — |
| 0.5 | Chuẩn hóa tên Việt 49 Bits | M1 | Pali Scholar | 0.1 |
| 1.2 | IP Renderer: ảnh toàn màn hình + audio, mở level | M2 | Flutter Dev | 1.1 |
| 1.4b | Reviewer panel đổi `qa_status` | M2 | Flutter Dev | — |
| 1.5 | Starter pack 49 Bits + tải dần trên Web | M2 | Lead Dev | M3 |
| T-37 | Preload audio ≤50ms (AC-37) | M2 | Flutter Dev | — |
| T-51 | Nhắc lịch: 3 buổi (Gia đình) / thẻ đến hạn ôn (Hành giả) | M2 | Flutter Dev | 1.6 |
| B1–B5 | Content Batch 1–5 (154 sự thật) | M3 | Content Lead + Scholar | 0.1 |
| 2.5 | Audio 147 clip | M3 | Audio Record | 0.2 |
| 3.1 | Thử nghiệm: 5 gia đình + 5 cư sĩ + 5 người tu | M4 | PO | M2, M3 |
| 3.2 | Academic Final Sign-off | M4 | Pali Scholar | M3 |
| 3.3 | Performance Test (D27) | M4 | Lead Dev | — |
| 3.4 | Offline Test | M4 | Lead Dev | 1.5 |

### 🔄 In Progress

| # | Thẻ | Ghi chú |
|---|---|---|
| — | _(chờ G0)_ | |

### 👀 In Review

| # | Thẻ | Ghi chú |
|---|---|---|
| A-02 | Danh mục 49 Bits (`docs/CONTENT_MVP_49.md`) | Chờ học giả Pali xác nhận (0.1) |

### ✅ Done

| # | Thẻ | Milestone | Ngày |
|---|---|---|---|
| D-01 | Khôi phục kế hoạch PRD v4.0/AC-xx → `Plan.md` | M0 | 2026-12-03 |
| D-02 | Viết `bit_hive_model.g.dart` (9 adapters), mở `registerAdapter` | M0 | 2026-12-03 |
| D-03 | Khai báo assets trong `pubspec.yaml` | M0 | 2026-12-03 |
| D-04 | Bỏ mock session, timer theo tốc độ bé, bỏ `default_child` | M0 | 2026-12-03 |
| D-05 | Test thật thay test counter mặc định | M0 | 2026-12-03 |
| D-06 | Domain + Data + Dashboard + Session core loop (commit `b5505a7`) | Trước M0 | 2026-05-08 |
| D-07 | Sửa lỗi "tạo hồ sơ xong đứng im" + Dashboard không cập nhật | M0 | 2026-12-03 |
| D-08 | Session: reset state, không resume sau kết thúc, audio không chặn | M0 | 2026-12-03 |
| D-09 | `flutter build web --release` thành công | M0 | 2026-12-03 |
| D-10 | Đưa Spec v2.0 vào `docs/SPEC_v2.0_DEPLOYMENT.md` | M0 | 2026-12-03 |
| D-11 | Audit Spec ↔ code (`docs/AUDIT_v2.0.md`) | M0 | 2026-12-03 |
| D-12 | Chốt G0: D22–D30 (`docs/DECISIONS_v2.1.md`) | G0 | 2026-12-03 |
| D-13 | 1.4a QA gate chỉ `approved`, theo từng level + test | M2 | 2026-12-03 |
| D-14 | 1.3 Gỡ trích dẫn khỏi buổi học bé; màn "Nguồn & trích dẫn" cho cha mẹ | M2 | 2026-12-03 |
| D-15 | 1.6 Chế độ Hành giả: loại hồ sơ, màn ôn, SM-2, gói nội dung v2 (upsert), Mangala nháp 10 level | M2 | 2026-12-03 |
| D-17 | 1.1 ContentValidator + 2.1 bảng duyệt CSV + cổng nội dung CI; bản nháp nhóm A (A2–A10 L1–3); id SuttaCentral (D31) | M2/M3 | 2026-12-08 |
| D-18 | 1.2 IP Renderer (vòng đời thẻ D32) · Hội đồng AI duyệt (cột `ai_*`, Google Drive) · bản nháp nhóm D (14 Bit, 42 sự thật) | M2/M3 | 2026-12-08 |
| D-20 | Bản nháp nhóm C — Trung Bộ (15 Bit `mn*`, 45 sự thật), bảng duyệt `review_nhom_C.csv`, gói nội dung v6 | M3 | 2026-12-08 |
| D-22 | Audio (D34): công cụ `tool/audio_kit.py` (kịch bản, cắt tự động, chuẩn hóa, theo dõi clip cũ), giọng Việt do Thầy chọn; 49 tên Bit + 56 sự thật tiếng Việt; nút nghe ở màn Hành giả | M3 | 2026-12-08 |
| D-21 | Bản nháp nhóm B — Trường Bộ (10 Bit `dn*`, 30 sự thật), bảng duyệt `review_nhom_B.csv`, gói nội dung v7 → **đủ 49/49 Bit bản nháp** | M3 | 2026-12-08 |
| D-19 | Web công khai GitHub Pages (tự xuất bản từ `main`, băng cảnh báo bản thử nghiệm); bỏ Linear (D33) | M2 | 2026-12-08 |
| D-16 | CI GitHub Actions: analyze (0 lỗi/0 cảnh báo) + 27 test pass + build web preview (tag `web-preview`); font Noto Sans đóng gói (dấu Pali offline) | M2 | 2026-12-03 |

---

## 7. Launch Criteria & tiến độ

### 7.1. Launch Criteria v2.1 (D19 — thiếu 1 = không launch)

| # | Tiêu chí | Trạng thái |
|---|---|---|
| 1 | 49 Bits theo danh mục D23 | ⚠️ 49/49 bản nháp (154 sự thật), 0 approved — chờ duyệt |
| 2 | Level 1–3 approved mỗi Bit; Mangala đủ 10 | ❌ |
| 3 | Audio 147 clip (D25) | ⚠️ 49/147 — tên Bit tiếng Việt xong; Pali 98 clip chờ người đọc (D34) |
| 4 | 100% nội dung hiển thị `approved` theo từng level | ⚠️ Gate kỹ thuật ✅; nội dung chưa qua QA thật |
| 5 | `Verified_Citations_v2.pdf` sign-off | ❌ |
| 6 | ≥60FPS offline | ⏳ chưa đo |
| 7 | Hiệu năng D27 | ⏳ chưa đo |
| 8 | Thử nghiệm D30 (gia đình + cư sĩ + người tu) | ❌ |
| 9 | Tuân thủ Lifecycle + Dashboard MicroView PRD v4.0 | ✅ phần lớn đã có trong code — xác nhận ở 3.1 |

### 7.2. Tiến độ module kỹ thuật

| Module | Trạng thái | Ghi chú |
|---|---|---|
| Domain + UseCase | ✅ phần lớn | Thiếu test usecase |
| Data (Hive) | ⚠️ | Có `ReviewCardHive` (typeId 5), seed theo phiên bản; thiếu `realm`, chưa kiểm tra 10 levels (1.1) |
| Dashboard + Profile | ✅ | Đã sửa lỗi tạo hồ sơ |
| Session playback | ✅ | Timing 500–2000ms đúng Spec |
| Chế độ Hành giả (1.6) | ✅ code / ⏳ test | Hồ sơ + màn ôn + SM-2 + test đơn vị; chưa chạy trên SDK thật |
| IP Renderer (1.2) | ✅ code / ⏳ media | Vòng đời thẻ + audio/ảnh theo level; audio tiếng Việt đang có dần (D34), ảnh chờ 0.4 |
| Citation Panel (1.3) | ✅ | Đúng Spec |
| QA Gate (1.4) | ✅ / ⚠️ | Gate đúng Spec; còn thiếu reviewer panel |
| Audio / Notification | ⚠️ | Audio tiếng Việt đang sản xuất (D34): thẻ tên + thẻ sự thật tự phát, màn Hành giả có nút nghe; preload AC-37 ✅ (2026-12-08); nhắc lịch AC-51 ✅ (2026-12-08, chờ thử trên máy thật) |
| Nội dung | ❌ | Nhóm A 10 Bit / 37 sự thật + nhóm D 14 Bit / 42 sự thật, tất cả `self_checked`; 0 approved; duyệt qua Hội đồng AI (D32) |
| Test / CI | ✅ / ⚠️ | 27 test pass trên CI; còn thiếu test repo/usecase |

## 8. Kế hoạch nội dung & QA

**Schema thẻ JSON** (theo `assets/data/sn1.1.json` hiện có): `id`, `bit_type`, `pitaka`, `nikaya`, `collection`, `category_id`, `ref`, `name_vi`, `name_pali`, `image`, `audio_vi`, `audio_pali`, `qa_status`, `intelligence_programs[]` (level, fact_vi, fact_pali, citation, citation_full, qa_status).

**Quy trình QA:** Creator → Self-check → Peer review → Approve (Spec v2.0 §2.1). Chỉ `approved` tới người học, kiểm theo từng level (D26, đã code).

**Chuẩn nguồn:** PTS + bản dịch HT. Thích Minh Châu (VTN) (D5). Citation tranh chấp: ghi dạng ngắn "Sn 2.4" + note "Multiple editions vary".

**Audio:** 44.1kHz, 128kbps, mono; tên file `assets/audio/<bit>_name_vi|name_pi|l<N>_vi|l1_pi.mp3` (D34, thay `[bit_id]_L[level]_pali.mp3`); Pali đọc rõ âm tiết 120–140 wpm, không tụng có giai điệu.

**Thứ tự nội dung (D23):** xem [CONTENT_MVP_49](docs/CONTENT_MVP_49.md). Thứ tự học gợi ý: Kinh nền tảng → Khái niệm nền → Trung Bộ → Trường Bộ. Luật/Luận Tạng sau launch.

---

## 9. Deploy Web

> 🌐 **Web công khai:** https://pabhassaracitto.github.io/microgems/ — tự xuất bản từ nhánh `main` qua GitHub Actions khi analyze + test đạt. Bản xem trước có băng cảnh báo "chưa kiểm duyệt" (D33). Không cần Netlify/Cloudflare.

### 9.1. Bản web thật (Flutter Web) — trên máy có Flutter SDK

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # tái tạo .g.dart (tùy chọn, file đã có sẵn)
flutter analyze
flutter test
flutter build web --release
# Bản build nằm ở thư mục build/web — deploy lên bất kỳ static host nào
# (GitHub Pages, Netlify, Vercel, Nginx…) hoặc chạy thử:
flutter run -d chrome
```

> ⚠️ **Lưu ý sandbox:** Môi trường Arena hiện tại **không có Flutter/Dart SDK** và bị chặn tải SDK từ `storage.googleapis.com`, nên chưa chạy được `flutter build web` tại đây. Code đã được sửa để build sạch ngay khi có SDK (M0). Trong lúc chờ, dùng bản web preview ở Mục 9.2.

### 9.2. Web preview chạy ngay tại đây

Thư mục `web_preview/` chứa bản dựng lại giao diện Dashboard + Session bằng HTML/CSS/JS thuần, dùng đúng theme, màu sắc và dữ liệu thẻ mẫu của app Flutter. Chạy:

```bash
python3 -m http.server 8080 --directory web_preview
# Mở http://localhost:8080
```

Bản preview này để xem UI/luồng; bản phát hành chính thức vẫn là Flutter Web ở Mục 9.1.

---

## 10. Rủi ro & giảm thiểu

| Rủi ro | Xác suất | Giảm thiểu |
|---|---|---|
| Không tìm được Pali scholar (single point of failure) | 60% | Tìm từ Tuần 1: ĐH KHXH&NV TP.HCM, Học viện Phật giáo VN, nhóm dịch Tam Tạng online |
| Scope creep sau khi app chạy | 80% | D21 Scope Hardlock — toàn team đồng thuận trước dòng code đầu tiên |
| Content batch chậm | 70% | Bắt đầu content Tuần 4 song song dev (D20) |
| Phương pháp Doman không hiệu quả với người lớn | Cao | D22: chế độ Hành giả (nhớ chủ động + lặp ngắt quãng) |
| Bản quyền bản dịch tiếng Việt | Trung bình | D29: diễn ý + trích ngắn; xin phép ở 0.3 |
| Abhidhamma quá sớm | 50% | MVP chỉ Kinh Tạng |
| Audio native không đạt | 40% | Pilot 5 clips (0.2) trước khi sản xuất hàng loạt |
| Chỉ số hiệu năng không khả thi | Đã xử lý | D27 |
| Citation tranh chấp PTS vs Myanmar | 30% | Ghi "Sn 2.4" + "Multiple editions vary" |
| File `.g.dart` viết tay lệch generator | Thấp | Đã chạy `build_runner` thành công trên máy người dùng |

## 11. Định nghĩa hoàn thành (Definition of Done)

Một thẻ Kanban được coi là **Done** khi:

1. Code chạy đúng AC liên quan **và đúng Spec v2.0**, không còn mock/stub, không thêm feature ngoài Spec (D21)
2. Có test bao phủ (unit/widget) và `flutter analyze` sạch
3. Cập nhật `Plan.md` (chuyển cột Kanban + ghi ngày)
4. Nếu chạm nội dung: thẻ JSON qua QA Gate AC-57

---

*File này là nguồn kế hoạch chính thức của dự án. Spec v2.0 (`docs/SPEC_v2.0_DEPLOYMENT.md`) là nguồn yêu cầu; mọi thay đổi milestone/kanban cập nhật tại đây (không đồng bộ Linear).*
