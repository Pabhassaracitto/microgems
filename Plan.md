# MicroGems — Kế hoạch dự án chính thức (Project Plan)

> **Sản phẩm:** MicroGems — Học Tam Tạng Theravāda theo phương pháp Glenn Doman cho trẻ em
> **Nền tảng:** Flutter (Android / iOS / Web / Desktop), offline-first
> **Tài liệu gốc:** PRD v4.0 (AC-xx trong code) + **[Spec v2.0 Deployment Edition](docs/SPEC_v2.0_DEPLOYMENT.md)** (bàn giao vòng 10)
> **Audit Spec ↔ code:** [docs/AUDIT_v2.0.md](docs/AUDIT_v2.0.md)
> **Cập nhật:** 2026-12-03 · Branch: `arena/fbcf9af0-microgems` · Base commit: `b5505a7`
> **Trạng thái tổng thể:** M0 (kỹ thuật) xong — app build & chạy web. Theo Spec v2.0: đang ở **trước Phase 0**; Launch Criteria **0/9**. Có 2 mâu thuẫn HIGH trong Spec chờ Product Owner quyết (S1, S2).
> **Scope Hardlock (D21):** không thêm feature ngoài Spec v2.0 cho tới khi launch 49 Bits MVP.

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

MicroGems biến Tam Tạng Theravāda (Kinh — Luật — Luận) thành các **"thẻ học" (Bit)** hiển thị nhanh theo nhịp Doman: mỗi thẻ hiện 500–2000ms, lặp lại 3 buổi/ngày, mỗi buổi tối đa 30 thẻ, thứ tự xáo trộn khác nhau mỗi buổi. Bé ghi nhớ tên bài kinh, khái niệm Pháp học và các sự thật trí tuệ (Intelligence Program) kèm trích dẫn học thuật, trong khi cha mẹ theo dõi tiến độ và quyết định cất thẻ khi bé đã thuộc (sau 30 lần xem).

**Trong phạm vi (MVP → v1.0):**

- **MVP = 49 Bits Kinh Tạng** (34 Trường Bộ + 15 Trung Bộ), mỗi Bit 10 IP levels, audio Pali + Việt, QA approved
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
| AC-37 | Preload 5 audio, độ trễ audio ≤ 50ms | ⚠️ Khung — `prefetchAll()` còn rỗng |
| AC-41 | Parser trích dẫn học thuật ("Sn 2.4" → "Sutta Nipāta 2.4") | ⚠️ Khung — `formatCitation()` mới trả `citationFull` |
| AC-51 | Nhắc lịch học 08:30 / 13:00 / 17:30 | ❌ Stub — `NotificationService` rỗng |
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

### G0 — Cổng quyết định (trước Tuần 1) ⏳ CHỜ PRODUCT OWNER

Không phải việc code. Không qua cổng này thì backlog nội dung sai từ đầu.

- [ ] **S1** — Mangala (Sn 2.4) không thuộc 49 Bits DN/MN: tính là Bit thứ 50 hay đổi Bit mẫu?
- [ ] **S2** — Batch 1–3 chỉ có 16 Bits; 39 Bits DN/MN còn lại chưa có lịch → thêm Batch 4/5 hay chỉnh tiêu chí #1?
- [ ] **S3** — Audio theo Bit (~98 clips) hay theo level (~980 clips)?
- [ ] **AC-57** — QA gate chỉ `approved` (Spec v2.0) hay cả `peerReviewed` (PRD v4.0)?
- [ ] **U1** — Định nghĩa đo "Cold start < 200ms" (time-to-first-frame / warm / cold)
- [ ] **#9** — Quan hệ repo `microgems` ↔ `microview` (tích hợp thế nào?)
- [ ] Điền tên Owner cho 7 vai trò (Spec Phần 3)

### M1 — Phase 0: Trước khi code (Tuần 1–2) · Human

- [ ] 0.1 Academic Verification → `Verified_Citations_v1.pdf` (Product Owner + Pali Scholar)
- [ ] 0.2 Native Pali Audio Pilot → 5 file .mp3 approved (Content Lead)
- [ ] 0.3 Legal & License Check — PTS + ảnh (Product Owner)
- [ ] 0.4 Shape Code Mockup ▲ ● ■ trên 360px & 428px (UI Designer)

**Nghiệm thu:** 4 output trên có mặt; S1–S3 đã chốt.

### M2 — Phase 1: Foundation (Tuần 3–6) · Dev

- [ ] 1.1 Schema: thêm `realm`; kiểm tra đủ 10 IP levels khi import; chốt `citations[]` (mảng) hay 1 citation/level
- [ ] 1.2 IP Renderer: thay placeholder `IntelligenceProgramScreen`; child-view ảnh toàn màn hình + audio; mở khóa level theo 30 views
- [ ] 1.3 Citation Panel: **gỡ `ParentIPPanel` khỏi child session** (đang vi phạm Spec); tab riêng cho cha mẹ có `citation_full` + `reviewed_by` + `qa_status`
- [ ] 1.4 QA Gate: siết theo quyết định AC-57; lọc theo `qa_status` từng level; admin panel đổi `qa_status`
- [ ] 1.5 Offline: cấu trúc starter pack 49 Bits; chiến lược tải dần cho Web (80–120MB)
- [ ] Hoàn thiện kỹ thuật còn thiếu: preload audio (AC-37), nhắc lịch (AC-51), test usecase/repo/gate, CI

**Nghiệm thu:** import 1 Bit mẫu đủ 10 levels, render đúng parent-view/child-view; thẻ chưa approved bị chặn 100%.

### M3 — Phase 2: Content Production (Tuần 4–16, song song M2) · Content

- [ ] 2.1 Content Pipeline (Google Sheets → JSON, script kiểm tra schema)
- [ ] 2.2 Batch 1: Mangala Sutta — Bit mẫu 10 levels, QA 3 tầng (Tuần 3–4, sau 0.1)
- [ ] 2.3 Batch 2: 10 kinh Trường Bộ tiêu biểu (Tuần 5–10)
- [ ] 2.4 Batch 3: 5 Khái niệm nền (Tuần 8–14)
- [ ] 2.5 Audio Production (Tuần 10–16) — 44.1kHz/128kbps/mono, `[bit_id]_L[level]_pali.mp3`
- [ ] _(Chờ S2)_ Batch 4: 24 kinh Trường Bộ còn lại · Batch 5: 15 kinh Trung Bộ

**Nghiệm thu:** 49 Bits đủ 10 levels, có audio, `qa_status = approved`.

### M4 — Phase 3: Integration Test (Tuần 14–18) · QA

- [ ] 3.1 Doman Compliance — 5 gia đình, completion ≥80%
- [ ] 3.2 Academic Final Check → `Verified_Citations_v2.pdf` có sign-off
- [ ] 3.3 Performance — cold start (theo định nghĩa U1), audio lag <50ms, ≥60FPS (Samsung A52, Redmi Note 10)
- [ ] 3.4 Offline — airplane mode 49 Bits, resume download, ≤150MB

**Nghiệm thu:** đạt đủ 9/9 Launch Criteria (D19) → 🚀 LAUNCH.

### Sau launch (khóa bởi D21)

Luật Tạng (Pārājika), Luận Tạng (52 Tâm sở), Problem Solving, đồng bộ đám mây, CMS web, đa ngôn ngữ.

---

## 6. Kanban

> Mỗi thẻ = 1 issue khi đồng bộ lên Linear. Mã thẻ dùng mã việc của Spec v2.0.

### 📥 Backlog (sau launch — khóa bởi D21)

| # | Thẻ | Ghi chú |
|---|---|---|
| B-01 | Luật Tạng — Pārājika | Ngoài MVP |
| B-02 | Luận Tạng — 52 Tâm sở (Abhidhamma) | Ngoài MVP · rủi ro quá tải nhận thức |
| B-03 | Chế độ Problem Solving | Ngoài MVP |
| B-04 | Đồng bộ đám mây / backup | Ngoài MVP |
| B-05 | CMS nội dung trên web | Ngoài MVP |
| B-06 | Đa ngôn ngữ (EN/TH) | Ngoài MVP |

### ⛔ Blocked (chờ quyết định G0)

| # | Thẻ | Chờ |
|---|---|---|
| G-S1 | Chốt vị trí Mangala trong MVP | Product Owner |
| G-S2 | Lịch cho 39 Bits DN/MN chưa có batch | Product Owner |
| G-S3 | Audio theo Bit hay theo level | Product Owner + Content Lead |
| G-AC57 | QA gate: chỉ approved hay cả peerReviewed | Product Owner |
| G-U1 | Định nghĩa đo cold start | Lead Dev + Product Owner |
| G-MV | Tích hợp `microview` | Product Owner + Lead Dev |
| G-TEAM | Điền Owner 7 vai trò | Product Owner |

### 📋 To Do

| # | Thẻ | Milestone | Owner | Phụ thuộc |
|---|---|---|---|---|
| 0.1 | Academic Verification | M1 | PO + Pali Scholar | — |
| 0.2 | Native Pali Audio Pilot | M1 | Content Lead | — |
| 0.3 | Legal & License Check | M1 | PO | — |
| 0.4 | Shape Code Mockup | M1 | UI Designer | — |
| 1.1 | Schema: `realm`, 10 levels, citations | M2 | Flutter Dev | G-S1 |
| 1.2 | IP Renderer (parent/child view, level unlock) | M2 | Flutter Dev | 1.1, 0.4 |
| 1.3 | Citation Panel riêng, gỡ panel khỏi child session | M2 | Flutter Dev | — |
| 1.4 | QA Gate siết + admin đổi qa_status | M2 | Flutter Dev | G-AC57 |
| 1.5 | Starter pack 49 Bits + tải dần trên Web | M2 | Lead Dev | G-MV |
| T-37 | Preload audio ≤50ms (AC-37) | M2 | Flutter Dev | — |
| T-51 | Nhắc lịch 08:30/13:00/17:30 (AC-51) | M2 | Flutter Dev | — |
| T-CI | CI: analyze/test/build web | M2 | Lead Dev | — |
| 2.1 | Content Pipeline (Sheets → JSON) | M3 | Content Lead | 1.1 |
| 2.2 | Batch 1: Mangala 10 levels | M3 | Content Lead + Scholar | 0.1 |
| 2.3 | Batch 2: 10 kinh Trường Bộ | M3 | Content Lead | 2.2 |
| 2.4 | Batch 3: 5 Khái niệm nền | M3 | Content Lead | 2.2 |
| 2.5 | Audio Production | M3 | Audio Record | 0.2, G-S3 |
| 3.1 | Doman Compliance — 5 gia đình | M4 | PO | M2, M3 |
| 3.2 | Academic Final Sign-off | M4 | Pali Scholar | M3 |
| 3.3 | Performance Test | M4 | Lead Dev | G-U1 |
| 3.4 | Offline Test | M4 | Lead Dev | 1.5 |

### 🔄 In Progress

| # | Thẻ | Ghi chú |
|---|---|---|
| — | _(chờ G0)_ | |

### 👀 In Review

| # | Thẻ | Ghi chú |
|---|---|---|
| A-01 | Audit Spec v2.0 ↔ code (`docs/AUDIT_v2.0.md`) | Chờ Product Owner đọc & quyết G0 |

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

---

## 7. Launch Criteria & tiến độ

### 7.1. Launch Criteria (D19 — thiếu 1 = không launch)

| # | Tiêu chí | Trạng thái |
|---|---|---|
| 1 | 49 Bits (34 Trường Bộ + 15 Trung Bộ) | ❌ 0/49 (repo có 1 Bit mẫu Sn 1.1, ngoài DN/MN) |
| 2 | 10 IP levels mỗi Bit | ❌ |
| 3 | audio_pali (native) + audio_vi | ❌ |
| 4 | qa_status = approved | ❌ (chưa có QA thật) |
| 5 | `Verified_Citations_v2.pdf` sign-off | ❌ |
| 6 | ≥60FPS offline | ⏳ chưa đo |
| 7 | Cold start < 200ms | ⏳ chưa đo · **rủi ro**, chờ định nghĩa U1 |
| 8 | 5 gia đình, completion ≥80% | ❌ |
| 9 | Tích hợp MicroView PRD v4.0 | ❓ chờ G-MV |

### 7.2. Tiến độ module kỹ thuật

| Module | Trạng thái | Ghi chú |
|---|---|---|
| Domain + UseCase | ✅ phần lớn | Thiếu test usecase |
| Data (Hive) | ⚠️ | Thiếu `realm`, chưa kiểm tra 10 levels (1.1) |
| Dashboard + Profile | ✅ | Đã sửa lỗi tạo hồ sơ |
| Session playback | ✅ | Timing 500–2000ms đúng Spec |
| IP Renderer (1.2) | ❌ | Placeholder |
| Citation Panel (1.3) | ❌ | Đang vi phạm Spec |
| QA Gate (1.4) | ⚠️ | Lỏng hơn Spec |
| Audio / Notification | ⚠️ stub | AC-37, AC-51 |
| Nội dung | ❌ | 1 Bit mẫu |
| Test / CI | ⚠️ | Có test cơ bản, chưa CI |

## 8. Kế hoạch nội dung & QA

**Schema thẻ JSON** (theo `assets/data/sn1.1.json` hiện có): `id`, `bit_type`, `pitaka`, `nikaya`, `collection`, `category_id`, `ref`, `name_vi`, `name_pali`, `image`, `audio_vi`, `audio_pali`, `qa_status`, `intelligence_programs[]` (level, fact_vi, fact_pali, citation, citation_full, qa_status).

**Quy trình QA:** Creator → Self-check → Peer review → Approve (Spec v2.0 §2.1). Code hiện cho qua `approved` **và** `peerReviewed`; Spec v2.0 yêu cầu chỉ `approved` → chờ quyết định G-AC57.

**Chuẩn nguồn:** PTS + bản dịch HT. Thích Minh Châu (VTN) (D5). Citation tranh chấp: ghi dạng ngắn "Sn 2.4" + note "Multiple editions vary".

**Audio:** 44.1kHz, 128kbps, mono; tên file `[bit_id]_L[level]_pali.mp3`; Pali đọc rõ âm tiết 120–140 wpm, không tụng có giai điệu.

**Thứ tự nội dung (Spec v2.0):** Batch 1 Mangala (Bit mẫu) → Batch 2: 10 kinh Trường Bộ → Batch 3: 5 Khái niệm nền → _(chờ S2)_ phần còn lại của 34 DN + 15 MN. Luật/Luận Tạng sau launch.

---

## 9. Deploy Web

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
| Thiếu 39 Bits trong lịch (S2) | Cao | Quyết định G-S2 trước khi lập backlog |
| Abhidhamma quá sớm | 50% | MVP chỉ Kinh Tạng |
| Audio native không đạt | 40% | Pilot 5 clips (0.2) trước khi sản xuất hàng loạt |
| Cold start < 200ms không khả thi với Flutter | Cao | Định nghĩa lại cách đo (G-U1) trước khi khóa tiêu chí #7 |
| Citation tranh chấp PTS vs Myanmar | 30% | Ghi "Sn 2.4" + "Multiple editions vary" |
| File `.g.dart` viết tay lệch generator | Thấp | Đã chạy `build_runner` thành công trên máy người dùng |

## 11. Định nghĩa hoàn thành (Definition of Done)

Một thẻ Kanban được coi là **Done** khi:

1. Code chạy đúng AC liên quan **và đúng Spec v2.0**, không còn mock/stub, không thêm feature ngoài Spec (D21)
2. Có test bao phủ (unit/widget) và `flutter analyze` sạch
3. Cập nhật `Plan.md` (chuyển cột Kanban + ghi ngày)
4. Nếu chạm nội dung: thẻ JSON qua QA Gate AC-57

---

*File này là nguồn kế hoạch chính thức của dự án. Spec v2.0 (`docs/SPEC_v2.0_DEPLOYMENT.md`) là nguồn yêu cầu; mọi thay đổi milestone/kanban cập nhật tại đây trước, sau đó đồng bộ lên Linear.*
