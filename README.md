# MicroGems — Học Tam Tạng Theravāda cho bé

App Flutter dạy trẻ học Tam Tạng Theravāda theo phương pháp **Glenn Doman**: thẻ học hiển thị nhanh (500–2000ms), 3 buổi/ngày, tối đa 30 thẻ/buổi, thứ tự xáo trộn mỗi buổi, cất thẻ sau 30 lần xem. Offline-first bằng Hive, state management bằng Riverpod.

> 📋 **Kế hoạch dự án chính thức (milestone + kanban): xem [Plan.md](./Plan.md)**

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
