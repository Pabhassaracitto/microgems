# MicroGems — Kế hoạch dự án chính thức (Project Plan)

> **Sản phẩm:** MicroGems — Học Tam Tạng Theravāda theo phương pháp Glenn Doman cho trẻ em
> **Nền tảng:** Flutter (Android / iOS / Web / Desktop), offline-first
> **Tài liệu gốc:** PRD v4.0 (các mã AC-xx được trích từ comment trong code)
> **Cập nhật:** 2026-12-03 · Branch: `arena/fbcf9af0-microgems` · Base commit: `b5505a7`
> **Trạng thái tổng thể:** ~40% — vòng lặp học cốt lõi đã có, app đã sửa blocker để build được; còn thiếu nội dung, Intelligence Program, audio/notification hoàn chỉnh và test.

---

## Mục lục

1. [Tầm nhìn & phạm vi](#1-tầm-nhìn--phạm-vi)
2. [Người dùng & giá trị](#2-người-dùng--giá-trị)
3. [Yêu cầu nghiệp vụ (PRD v4.0 — AC)](#3-yêu-cầu-nghiệp-vụ-prd-v40--ac)
4. [Kiến trúc kỹ thuật](#4-kiến-trúc-kỹ-thuật)
5. [Milestones](#5-milestones)
6. [Kanban](#6-kanban)
7. [Tiến độ hiện tại](#7-tiến-độ-hiện-tại)
8. [Kế hoạch nội dung & QA](#8-kế-hoạch-nội-dung--qa)
9. [Deploy Web](#9-deploy-web)
10. [Rủi ro & giảm thiểu](#10-rủi-ro--giảm-thiểu)
11. [Định nghĩa hoàn thành (Definition of Done)](#11-định-nghĩa-hoàn-thành-definition-of-done)

---

## 1. Tầm nhìn & phạm vi

MicroGems biến Tam Tạng Theravāda (Kinh — Luật — Luận) thành các **"thẻ học" (Bit)** hiển thị nhanh theo nhịp Doman: mỗi thẻ hiện 500–2000ms, lặp lại 3 buổi/ngày, mỗi buổi tối đa 30 thẻ, thứ tự xáo trộn khác nhau mỗi buổi. Bé ghi nhớ tên bài kinh, khái niệm Pháp học và các sự thật trí tuệ (Intelligence Program) kèm trích dẫn học thuật, trong khi cha mẹ theo dõi tiến độ và quyết định cất thẻ khi bé đã thuộc (sau 30 lần xem).

**Trong phạm vi (MVP → v1.0):**

- Hồ sơ bé (đa hồ sơ), tối đa 10 mục học đang hoạt động
- Buổi học Doman: 3 buổi/ngày, shuffle theo seed, cap 30 thẻ, ghi view, hỏi cất thẻ
- Dashboard: tiến độ 3 buổi, thống kê danh mục, cảnh báo retiring >70%
- Intelligence Program: 10 cấp sự thật/bài kinh, chỉ phát hành khi QA approved
- Offline-first bằng Hive; seed dữ liệu từ JSON trong assets
- Audio Việt/Pali + TTS fallback; nhắc lịch học

**Ngoài phạm vi (sau v1.0):**

- Đồng bộ đám mây / tài khoản người dùng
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

## 5. Milestones

> Ngày bắt đầu tham chiếu: **2026-12-03**. Mỗi milestone có tiêu chí nghiệm thu (Acceptance Criteria) riêng.

### M0 — Nền móng & sửa blocker ✅ DONE (2026-12-03)

- [x] Khôi phục kế hoạch từ PRD v4.0 / AC-xx trong code → `Plan.md` này
- [x] Viết tay `bit_hive_model.g.dart` (9 adapters) tương đương output của `hive_generator`, mở lại `part` directive và `registerAdapter`
- [x] Khai báo lại assets trong `pubspec.yaml` (`assets/data/`, `bits/`, `audio/`, `lottie/`, `fonts/`)
- [x] Bỏ mock trong `SessionEntityFactory` (dùng thời gian bắt đầu thật), bỏ `default_child` cứng, timer dùng `displaySpeedMs` theo hồ sơ bé
- [x] Thay test counter mặc định bằng test thật (SeededShuffle AC-10, AppConstants, BitCardWidget)
- [x] Cập nhật `web/index.html` (tiêu đề, mô tả, theme-color)
- [x] Dựng web preview chạy ngay (xem [Mục 9](#9-deploy-web))

**Nghiệm thu M0:** `flutter pub get && flutter analyze && flutter test` chạy sạch trên máy có Flutter SDK; `flutter build web` tạo được bản web.

### M1 — Vòng lặp học hoàn chỉnh (Tuần 1–2) 🔄 IN PROGRESS

- [ ] `IntelligenceProgramScreen` thật: xem 10 cấp IP của một thẻ, lọc theo QA status
- [ ] Màn hình Settings: tốc độ hiển thị (500–2000ms), fast-learner mode (15 lần), quản lý hồ sơ bé
- [ ] UI reintroduce thẻ đã cất ≥30 ngày để mở cấp IP tiếp theo
- [ ] Sửa `resume()` không tạo timer trùng; thêm nút pause/tiếp tục trên SessionScreen
- [ ] Bổ sung test cho `StartSessionUseCase`, `BitRepositoryImpl`, `QAGateService`

**Nghiệm thu M1:** Bé học hết 1 buổi (30 thẻ) không lỗi; cha mẹ xem được IP từng cấp; test bao phủ usecase chính.

### M2 — Audio & nhắc lịch (Tuần 3) ⬜ TODO

- [ ] `AudioService.prefetchAll()` preload 5 file tiếp theo (AC-37), đồng bộ hiển thị–audio ≤50ms
- [ ] TTS fallback bằng `flutter_tts` khi thiếu file audio
- [ ] `NotificationService`: lịch nhắc 08:30 / 13:00 / 17:30 (AC-51) + thông báo cất thẻ
- [ ] `formatCitation()` parse "Sn 2.4" → "Sutta Nipāta 2.4" (AC-41)

**Nghiệm thu M2:** Không còn độ trễ hình–tiếng thấy được; nhắc lịch chạy trên Android/iOS.

### M3 — Nội dung Phase 1 (Tuần 4–6) ⬜ TODO

- [ ] Pipeline tạo thẻ JSON: schema, script kiểm tra, quy trình QA (draft → selfChecked → peerReviewed → approved)
- [ ] Bộ thẻ Phase 1: Kinh Tập (Sutta Nipāta), Trung Bộ, Trường Bộ, Khái niệm Pháp học — mục tiêu ≥100 thẻ approved
- [ ] Audio Việt/Pali + ảnh minh họa cho từng thẻ; thay file placeholder 0 byte
- [ ] Mở khóa thêm danh mục trong Dashboard khi có đủ nội dung

**Nghiệm thu M3:** App seed được ≥100 thẻ approved; QA Gate chặn 100% thẻ chưa duyệt.

### M4 — Phase 2 & 3 (Tuần 7–10) ⬜ TODO

- [ ] Phase 2: Luật Tạng — Pārājika (4 giới nặng)
- [ ] Phase 3: Luận Tạng — 52 Tâm sở (Cetasika)
- [ ] Chế độ Problem Solving (≥5 lần xem) và Abhidhamma (≥15 lần xem) theo hằng số đã có

**Nghiệm thu M4:** 6/6 danh mục trong Dashboard đều có nội dung thật, không còn nhãn "Phase 2/3" khóa.

### M5 — Chất lượng & phát hành (Tuần 11–12) ⬜ TODO

- [ ] CI: `flutter analyze`, `flutter test`, build web/Android/iOS tự động
- [ ] Kiểm thử trên thiết bị thật (khoảng cách xem 45–60cm, ánh sáng, âm lượng)
- [ ] Icon, tên app, màn hình giới thiệu, chính sách quyền riêng tư (dữ liệu chỉ lưu trên máy)
- [ ] Phát hành v1.0.0 (Android + Web trước, iOS sau khi có chứng chỉ)

**Nghiệm thu M5:** Build release sạch, không lỗi nghiêm trọng, sẵn sàng nộp store.

---

## 6. Kanban

> Kanban này là bản sao trong `Plan.md` để theo dõi không cần công cụ ngoài.
> Khi đồng bộ lên **Linear**, mỗi thẻ dưới đây = 1 issue, cột = trạng thái, milestone = project/milestone của Linear.

### 📥 Backlog

| # | Thẻ | Milestone | Ưu tiên |
|---|---|---|---|
| B-01 | Đồng bộ đám mây / backup dữ liệu Hive | Sau v1.0 | Thấp |
| B-02 | Chế độ Problem Solving cho bé lớn | M4 | Trung bình |
| B-03 | Quản trị nội dung trên web (CMS) | Sau v1.0 | Thấp |
| B-04 | Đa ngôn ngữ (EN/TH) ngoài VI/PA | Sau v1.0 | Thấp |
| B-05 | Thống kê tiến độ theo tuần/tháng cho cha mẹ | M5 | Trung bình |

### 📋 To Do

| # | Thẻ | Milestone | Ưu tiên |
|---|---|---|---|
| T-01 | `IntelligenceProgramScreen` thật (10 cấp IP) | M1 | Cao |
| T-02 | Màn hình Settings (tốc độ, fast-learner, hồ sơ) | M1 | Cao |
| T-03 | UI reintroduce thẻ sau 30 ngày | M1 | Trung bình |
| T-04 | Preload audio 5 file + đồng bộ ≤50ms (AC-37) | M2 | Cao |
| T-05 | TTS fallback khi thiếu audio | M2 | Trung bình |
| T-06 | Nhắc lịch học 08:30/13:00/17:30 (AC-51) | M2 | Cao |
| T-07 | Parser trích dẫn học thuật (AC-41) | M2 | Thấp |
| T-08 | Pipeline tạo thẻ JSON + quy trình QA | M3 | Cao |
| T-09 | Bộ thẻ Phase 1 (≥100 thẻ approved) | M3 | Cao |
| T-10 | Audio + ảnh cho từng thẻ Phase 1 | M3 | Cao |
| T-11 | Phase 2: Luật Tạng Pārājika | M4 | Trung bình |
| T-12 | Phase 3: Luận Tạng 52 Tâm sở | M4 | Trung bình |
| T-13 | CI tự động (analyze/test/build) | M5 | Cao |
| T-14 | Phát hành v1.0.0 | M5 | Cao |

### 🔄 In Progress

| # | Thẻ | Milestone | Ghi chú |
|---|---|---|---|
| P-01 | Sửa blocker để app build được (Hive adapters, assets, session mock, test) | M0 | ✅ Đã xong 2026-12-03 — chờ chạy `flutter analyze/test` trên máy có SDK để xác nhận |
| P-02 | Web preview chạy ngay + hướng dẫn `flutter build web` | M0 | ✅ Đã xong — xem Mục 9 |

### 👀 In Review

| # | Thẻ | Milestone | Ghi chú |
|---|---|---|---|
| — | _(chưa có)_ | | |

### ✅ Done

| # | Thẻ | Milestone | Ngày |
|---|---|---|---|
| D-01 | Khôi phục kế hoạch PRD v4.0/AC-xx → `Plan.md` | M0 | 2026-12-03 |
| D-02 | Viết `bit_hive_model.g.dart` (9 adapters), mở `registerAdapter` | M0 | 2026-12-03 |
| D-03 | Khai báo assets trong `pubspec.yaml` | M0 | 2026-12-03 |
| D-04 | Bỏ mock session, timer theo tốc độ bé, bỏ `default_child` | M0 | 2026-12-03 |
| D-05 | Test thật thay test counter mặc định | M0 | 2026-12-03 |
| D-06 | Domain + Data + Dashboard + Session core loop (commit `b5505a7`) | Trước M0 | 2026-05-08 |
| D-07 | Sửa lỗi "tạo hồ sơ xong đứng im": Enter để tạo, Dashboard rebuild khi thêm mục học, giữ hồ sơ đang chọn, "Thêm người học" mở form, làm mới thống kê sau buổi học | M0 | 2026-12-03 |
| D-08 | Session: reset state mỗi buổi, không resume sau khi kết thúc, audio không chặn luồng thẻ, thông báo lỗi tiếng Việt | M0 | 2026-12-03 |
| D-09 | `flutter build web --release` thành công trên máy người dùng | M0 | 2026-12-03 |

---

## 7. Tiến độ hiện tại

| Module | Tiến độ | Ghi chú |
|---|---|---|
| Domain + UseCase | ~90% | Thiếu test |
| Data (Hive models + repos) | ~85% | Adapters đã viết tay, cần xác nhận bằng build_runner |
| Dashboard + Profile | ~85% | Thiếu Settings |
| Session playback | ~75% | Đã sửa timer + thời gian thật |
| Intelligence Program | ~5% | Màn hình placeholder |
| Audio / Notification | ~20% | Stub |
| Nội dung (bits/audio/ảnh) | ~2% | 1 thẻ mẫu `sn1.1.json` |
| Test / CI | ~10% | Có test unit/widget cơ bản, chưa có CI |
| **Tổng thể** | **~40%** | Sau M0, app build được; chưa đủ nội dung để dùng thật |

---

## 8. Kế hoạch nội dung & QA

**Schema thẻ JSON** (theo `assets/data/sn1.1.json` hiện có): `id`, `bit_type`, `pitaka`, `nikaya`, `collection`, `category_id`, `ref`, `name_vi`, `name_pali`, `image`, `audio_vi`, `audio_pali`, `qa_status`, `intelligence_programs[]` (level, fact_vi, fact_pali, citation, citation_full, qa_status).

**Quy trình QA (AC-57):** `draft → selfChecked → peerReviewed → approved`. Chỉ `approved`/`peerReviewed` mới vào app (`QAGateService.canRelease` kiểm tra thêm: tên VI/PA không rỗng, có IP cấp 1, citation đầy đủ).

**Thứ tự nội dung:** Phase 1 (Kinh Tập → Trung Bộ → Trường Bộ → Khái niệm Pháp học) → Phase 2 (Pārājika) → Phase 3 (52 Tâm sở).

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

| Rủi ro | Mức | Giảm thiểu |
|---|---|---|
| Thiếu nội dung approved (hiện chỉ 1 thẻ) | Cao | Ưu tiên pipeline JSON + QA từ M3; app vẫn chạy được với thẻ mẫu |
| File `.g.dart` viết tay lệch với generator | Trung bình | Chạy lại `build_runner` ngay khi có SDK; adapters viết theo đúng format generator |
| Audio trễ >50ms trên máy yếu | Trung bình | Preload 5 file (AC-37), TTS fallback |
| Bé xem quá gần / quá lâu | Thấp | Nhắc khoảng cách 45–60cm đã có; giới hạn 3 buổi/ngày |
| Chưa có CI, lỗi chỉ phát hiện thủ công | Trung bình | Thêm CI ở M5, test đã có từ M0/M1 |

---

## 11. Định nghĩa hoàn thành (Definition of Done)

Một thẻ Kanban được coi là **Done** khi:

1. Code chạy đúng AC liên quan, không còn mock/stub
2. Có test bao phủ (unit/widget) và `flutter analyze` sạch
3. Cập nhật `Plan.md` (chuyển cột Kanban + ghi ngày)
4. Nếu chạm nội dung: thẻ JSON qua QA Gate AC-57

---

*File này là nguồn kế hoạch chính thức của dự án. Mọi thay đổi milestone/kanban phải cập nhật tại đây trước, sau đó đồng bộ lên Linear.*
