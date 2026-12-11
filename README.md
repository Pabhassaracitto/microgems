# MicroGems — Học Tam Tạng Theravāda cho bé

App Flutter dạy trẻ học Tam Tạng Theravāda theo phương pháp **Glenn Doman**: thẻ học hiển thị nhanh (500–2000ms), 3 buổi/ngày, tối đa 30 thẻ/buổi, thứ tự xáo trộn mỗi buổi, cất thẻ sau 30 lần xem. Offline-first bằng Hive, state management bằng Riverpod.

> 📋 **Kế hoạch dự án chính thức (milestone + kanban): xem [Plan.md](./Plan.md)**
>
> 🤖 **Agent mới vào dự án: đọc [AGENTS.md](./AGENTS.md)** · tiến độ các agent: [docs/project/AGENT-SYNC.md](./docs/project/AGENT-SYNC.md)
>
> 🌐 **Dùng thử trên web:** https://pabhassaracitto.github.io/microgems/ — bản thử nghiệm, nội dung **chưa kiểm duyệt** (có băng cảnh báo trên đầu màn hình).

## Chạy app

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs  # tái tạo Hive adapters (file .g.dart đã có sẵn)
flutter run
```

## Deploy Web

```bash
flutter build web --release
# Bản build nằm ở build/web — deploy lên GitHub Pages / Netlify / Vercel / Nginx…
flutter run -d chrome   # chạy thử trên trình duyệt
```

### Bản web kiểm thử tự động (GitHub Actions)

Mỗi lần push lên branch `arena/**`, workflow **Web preview build**
(`.github/workflows/web-preview.yml`) sẽ:

1. `flutter analyze` + `flutter test` (kết quả ở tab Actions → Summary/Annotations)
2. `flutter build web --profile --dart-define=MICROGEMS_CONTENT_PREVIEW=true`
   — hiện cả nội dung `self_checked` kèm băng cảnh báo "BẢN XEM TRƯỚC"
3. Tải bản build lên artifact `microgems-web-preview` và tag `web-preview`
4. Push lên `main` (analyze + test đạt) → tự xuất bản lên **GitHub Pages**: https://pabhassaracitto.github.io/microgems/ (D33)

Chạy bản build đó trên máy:

```bash
git clone --depth 1 --branch web-preview https://github.com/Pabhassaracitto/microgems.git mg-web
cd mg-web && python3 -m http.server 8080   # mở http://localhost:8080
```

> Bản phát hành thật dùng `flutter build web --release` (không có dart-define)
> → chỉ hiện nội dung `approved` (D26).

Mockup tĩnh cũ (không cần Flutter SDK):

```bash
python3 -m http.server 8080 --directory web_preview
# Mở http://localhost:8080
```

## Nội dung & duyệt nội dung

- Mỗi Bit là một file `assets/data/<id>.json` (id theo SuttaCentral: `snp2.4`, `sn56.11`, `an3.65`…), liệt kê trong `assets/data/index.json`. Tăng `version` để app cập nhật nội dung.
- Kiểm tra schema: `dart run tool/validate_content.dart` (CI chạy tự động; lỗi sẽ chặn build).
- Duyệt bằng bảng tính:
  ```bash
  python3 tool/content_sheet.py export review.csv   # mở bằng Google Sheets / Excel
  python3 tool/content_sheet.py import review.csv   # ghi kết quả duyệt vào JSON
  ```
  `approved` phải có `reviewed_by`; `disputed` phải có `dispute_note`. Chỉ nội dung `approved` hiển thị trong bản phát hành (D26).
  Xuất riêng một nhóm: `python3 tool/content_sheet.py export review_nhom_D.csv dhamma_concepts`.
- **Hội đồng AI duyệt (D32):** ≥ 2 mô hình AI độc lập trên Arena chấm từng sự thật (cột `ai_1`–`ai_3`: ĐẠT / SỬA / SAI). PO đánh `x` ở `po_xac_nhan` thì sự thật mới thành `approved`. Hướng dẫn và prompt: [`docs/review/HOI_DONG_AI.md`](docs/review/HOI_DONG_AI.md). Bảng duyệt: [`review_nhom_A.csv`](docs/review/review_nhom_A.csv), [`review_nhom_D.csv`](docs/review/review_nhom_D.csv).
- **Audio (D25 · D34):** file phẳng `assets/audio/<bit>_name_vi|name_pi|l<N>_vi|l1_pi.mp3`, chuẩn 44,1 kHz · mono · MP3 128 kbps.
  ```bash
  python3 tool/audio_kit.py status     # đủ / cũ (câu chữ đã sửa) / thiếu theo loại
  python3 tool/audio_kit.py script     # kịch bản docs/audio/kich_ban_audio.csv
  python3 tool/audio_kit.py pali-kit   # kịch bản thu âm Pali cho người đọc
  python3 tool/audio_kit.py master ban_thu.m4a dn16_name_pi   # chuẩn hóa một bản thu
  ```
  Đọc bằng phần mềm/giọng khác: `xuat-lo` xuất 27 lô văn bản (`docs/audio/lo_doc/`), đọc xong lưu `lo_XX.mp3`, rồi chạy `nhap-lo <thư_mục> --voice "Tên giọng"` để tự cắt thành từng clip.
  Cần `ffmpeg` (hoặc `pip install imageio-ffmpeg`). Cách đọc tên riêng Pali bằng giọng Việt: `docs/audio/phat_am.json`.

## Cấu trúc

```
lib/core        # constants (PRD v4.0/AC-xx), theme, utils
lib/domain      # entities, repository interfaces, usecases
lib/data        # Hive models, datasources, repository impls
lib/presentation# Riverpod providers, screens, widgets
lib/services    # audio, notification, QA gate
assets/data     # JSON thẻ học (seed vào Hive lần đầu)
web_preview/    # Bản preview web (HTML/CSS/JS) của Dashboard + Session
```

## Giấy phép (D37) — phi thương mại, bắt buộc ghi nguồn

- **Mã nguồn:** [PolyForm Noncommercial 1.0.0](LICENSE). Được dùng cho mọi mục đích phi
  thương mại (học cá nhân, tu tập, chùa, trường, tổ chức từ thiện); **không** được dùng
  thương mại. Mọi bản sao phải giữ các dòng `Required Notice:` trong [NOTICE](NOTICE).
- **Nội dung dự án tự làm** (diễn ý tiếng Việt, ảnh Bit, audio, tài liệu):
  [CC BY-NC-SA 4.0](LICENSE-CONTENT): ghi nguồn, phi thương mại, chia sẻ cùng giấy phép.
  Cách ghi nguồn: *"MicroGems — Pabhassaracitto & contributors,
  https://github.com/Pabhassaracitto/microgems, CC BY-NC-SA 4.0"*.
- **Nguồn bên thứ ba giữ điều kiện riêng:** văn bản Pali CST © Vipassana Research Institute
  (tipitaka.org), số hiệu kinh SuttaCentral (CC0), tên kinh theo bản dịch HT. Thích Minh Châu,
  font Noto Sans (OFL). Bản đồ đầy đủ: [NOTICE](NOTICE).

