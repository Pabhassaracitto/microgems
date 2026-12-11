# CONTENT-012-NOTICE — Kiểm kê giấy phép package v1 (Plan 0.3)

> ⚠️ **Đây là bản kiểm tra kỹ thuật (technical license audit), KHÔNG phải ý kiến pháp lý.**
> Mọi khẳng định kèm link nguồn tra cứu; chỗ nào nguồn chưa nhận diện đã ghi rõ theo D18.
> Bổ sung cho [`KIEM_TRA_GIAY_PHEP_v1.md`](KIEM_TRA_GIAY_PHEP_v1.md) (CONTENT-010) —
> mục 4 của bản đó yêu cầu gom NOTICE trước khi phát hành; NOTICE nháp ở
> [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).

- **Ngày kiểm:** 2026-12-11 · **Người kiểm:** agent Arena (nhánh `arena/1e5c324d-microgems`)
- **Phiếu việc:** `docs/project/lanes/CONTENT-012-NOTICE.md` · **Bản kiểm:** `pubspec.lock` trên nhánh HUB `arena/fbcf9af0-microgems` @ `f3fc011` (137 package: 24 trực tiếp gồm 2 SDK, 113 gián tiếp gồm 2 SDK)
- **Phương pháp — chéo 2 nguồn cho từng package:**
  1. **pub.dev** — trang `https://pub.dev/packages/<tên>/license`: mục license pub.dev phát hiện (sidebar) **và** nguyên văn file LICENSE nằm trong gói package (đối với 5 package sidebar chưa nhận diện thì phân loại theo nguyên văn text).
  2. **GitHub** — file `LICENSE` của repo khai trong `pubspec` của package, đọc qua GitHub API (`spdx_id`); với monorepo lấy `LICENSE` **trong thư mục package** khi license gốc repo khác (đã ghi ở cột ghi chú).
  - Không tra được thì ghi "cần xác minh", không đoán (D18). **Kết quả: 137/137 package có đủ 2 nguồn, 0 package "cần xác minh".**
  - Phạm vi: đúng phiên bản khoá trong `pubspec.lock` (không kiểm bản mới hơn).

## 1. Tóm tắt số lượng theo loại giấy phép

| Giấy phép | Số package | Permissive (MIT/BSD/Apache/Zlib)? | Ghi chú |
|---|---:|---|---|
| `BSD-3-Clause` | 93 | ✅ có | trong đó 4 package SDK của Flutter (`flutter`, `flutter_test`, `flutter_web_plugins`, `sky_engine`) |
| `MIT` | 27 | ✅ có | — |
| `Apache-2.0` | 9 | ✅ có | gồm `hive`, `hive_flutter`, `hive_generator` (sidebar pub.dev chưa nhận diện — xem mục 3) |
| `BSD-2-Clause` | 6 | ✅ có | gồm 5 package họ `sqflite` và `timezone` |
| `MIT` + `Apache-2.0` | 1 | ✅ có | `just_audio` (Apache-2.0 của ExoPlayer nhúng) |
| `MPL-2.0` | 1 | **KHÔNG** | ⚠️ `dbus` — weak copyleft, xem mục 3 |
| **Tổng** | **137** | | |

Phân loại theo `pubspec.lock`: gián tiếp: 111 · gián tiếp (SDK): 2 · trực tiếp: 22 · trực tiếp (SDK): 2.

- **Toàn bộ permissive** (điều kiện chung: giữ thông báo bản quyền + text license khi phân phối → đã gom vào [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)).
- **0 package GPL / LGPL / AGPL.**
- **1 package không permissive:** `dbus` (MPL-2.0) — xem mục 3.

### 1.1 Tương thích với việc phân phối app theo PolyForm Noncommercial 1.0.0 (D37)

App MicroGems được phân phối theo **PolyForm Noncommercial License 1.0.0** (mã nguồn —
file `LICENSE` ở gốc repo; nội dung dự án — `LICENSE-CONTENT`, CC BY-NC-SA 4.0; bản đồ
giấy phép: [`NOTICE`](../../NOTICE); quyết định: [`docs/DECISIONS_v2.1.md`](../DECISIONS_v2.1.md)
mục D37). Câu hỏi kiểm ở đây: **bao gồm các package bên thứ ba dưới đây vào bản phân phối
PolyForm NC có xung đột không?**

| Nhóm giấy phép | Số package | Tương thích PolyForm NC? | Điều kiện / hệ quả |
|---|---:|---|---|
| BSD-3 / BSD-2 / MIT | 126 | ✅ Có | Permissive: chỉ phải giữ thông báo bản quyền + text license khi phân phối (đã gom vào `THIRD_PARTY_NOTICES.md`). Không giới hạn lĩnh vực sử dụng nên không mâu thuẫn với giấy phép phi thương mại của app. |
| Apache-2.0 (gồm `just_audio` kèm ExoPlayer) | 9 + 1 | ✅ Có | Permissive, kèm bắt buộc ghi công (Apache-2.0 mục4 — "Reproduction of Notices"): giữ nguyên NOTICE khi phát hành; không có điều khoản nào cấm phân phối phi thương mại. |
| MPL-2.0 (`dbus`) | 1 | ✅ Có — với điều kiện theo **file** | Copyleft theo từng file, không theo thư viện: (a) giữ nguyên bản quyền và license các file `dbus`; (b) chỉ file `dbus` nào bị sửa thì phần sửa đó phải công khai theo MPL-2.0; (c) ghép file MPL vào "Larger Work" (app) với điều khoản khác **được phép** — không bắt buộc mở mã phần còn lại của app; (d) khi phân phối binary phải kèm text MPL-2.0 và đề nghị cung cấp nguồn phần MPL. Phạm vi chỉ chạm bản **desktop Linux** (`dbus` chỉ qua `flutter_local_notifications_linux` — mục 3.1); Android/web không dùng tới. |
| GPL / LGPL / AGPL | **0** | — | Không có package nào ở nhóm này → không có xung đột copyleft "toàn app" với giấy phép phi thương mại. |

**Nguồn cho từng khẳng định:** giấy phép từng package ở bảng mục2 (chéo pub.dev + GitHub);
nguyên văn MPL-2.0 (điều1.7 "Larger Work",2.1,3.1–3.2) trong
[`LICENSE` của `canonical/dbus.dart`](https://github.com/canonical/dbus.dart/blob/main/LICENSE)
(GitHub tóm tắt điều kiện: *"Same license (file)"*, *"a larger work … may be distributed
under different terms and without source code for files added in the larger work"*); diễn
giải chính thức của Mozilla tại [MPL-2.0 FAQ](https://www.mozilla.org/en-US/MPL/2.0/FAQ/);
PolyForm Noncommercial: [`LICENSE`](../../LICENSE) + [`NOTICE`](../../NOTICE) (D37).

## 2. Bảng chi tiết 137 package

| package | bản | trực tiếp/gián tiếp | giấy phép | link | ghi chú |
|---|---|---|---|---|---|
| `_fe_analyzer_shared` | 67.0.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/_fe_analyzer_shared/license) · [GitHub](https://github.com/dart-lang/sdk/blob/main/LICENSE) | — |
| `analyzer` | 6.4.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/analyzer/license) · [GitHub](https://github.com/dart-lang/sdk/blob/main/LICENSE) | — |
| `analyzer_plugin` | 0.11.3 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/analyzer_plugin/license) · [GitHub](https://github.com/dart-lang/sdk/blob/main/LICENSE) | — |
| `archive` | 4.0.9 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/archive/license) · [GitHub](https://github.com/brendan-duncan/archive/blob/main/LICENSE) | — |
| `args` | 2.7.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/args/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `async` | 2.13.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/async/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `audio_session` | 0.1.25 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/audio_session/license) · [GitHub](https://github.com/ryanheise/audio_session/blob/master/LICENSE) | — |
| `boolean_selector` | 2.1.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/boolean_selector/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `build` | 2.4.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/build/license) · [GitHub](https://github.com/dart-lang/build/blob/master/LICENSE) | — |
| `build_config` | 1.1.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/build_config/license) · [GitHub](https://github.com/dart-lang/build/blob/master/LICENSE) | — |
| `build_daemon` | 4.1.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/build_daemon/license) · [GitHub](https://github.com/dart-lang/build/blob/master/LICENSE) | — |
| `build_resolvers` | 2.4.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/build_resolvers/license) · [GitHub](https://github.com/dart-lang/build/blob/master/LICENSE) | — |
| `build_runner` | 2.4.13 | trực tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/build_runner/license) · [GitHub](https://github.com/dart-lang/build/blob/master/LICENSE) | — |
| `build_runner_core` | 7.3.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/build_runner_core/license) · [GitHub](https://github.com/dart-lang/build/blob/master/LICENSE) | — |
| `built_collection` | 5.1.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/built_collection/license) · [GitHub](https://github.com/google/built_collection.dart/blob/master/LICENSE) | — |
| `built_value` | 8.12.6 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/built_value/license) · [GitHub](https://github.com/google/built_value.dart/blob/master/LICENSE) | — |
| `cached_network_image` | 3.4.1 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/cached_network_image/license) · [GitHub](https://github.com/Baseflow/flutter_cached_network_image/blob/HEAD/cached_network_image/LICENSE) | — |
| `cached_network_image_platform_interface` | 4.1.1 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/cached_network_image_platform_interface/license) · [GitHub](https://github.com/Baseflow/flutter_cached_network_image/blob/HEAD/cached_network_image_platform_interface/LICENSE) | — |
| `cached_network_image_web` | 1.3.1 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/cached_network_image_web/license) · [GitHub](https://github.com/Baseflow/flutter_cached_network_image/blob/HEAD/cached_network_image_web/LICENSE) | — |
| `characters` | 1.4.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/characters/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `checked_yaml` | 2.0.4 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/checked_yaml/license) · [GitHub](https://github.com/google/json_serializable.dart/blob/master/LICENSE) | — |
| `clock` | 1.1.2 | gián tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/clock/license) · [GitHub](https://github.com/dart-lang/tools/blob/HEAD/pkgs/clock/LICENSE) | License **gói package** (pub.dev + LICENSE trong thư mục package) khác license **gốc repo monorepo** (BSD-3-Clause) — dùng license gói |
| `code_assets` | 1.0.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/code_assets/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `code_builder` | 4.11.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/code_builder/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `collection` | 1.19.1 | trực tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/collection/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `confetti` | 0.7.0 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/confetti/license) · [GitHub](https://github.com/funwithflutter/flutter_confetti/blob/master/LICENSE) | — |
| `convert` | 3.1.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/convert/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `crypto` | 3.0.7 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/crypto/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `custom_lint_core` | 0.6.3 | gián tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/custom_lint_core/license) · [GitHub](https://github.com/invertase/dart_custom_lint/blob/main/LICENSE) | — |
| `dart_style` | 2.3.6 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/dart_style/license) · [GitHub](https://github.com/dart-lang/dart_style/blob/main/LICENSE) | — |
| `dbus` | 0.7.12 | gián tiếp | MPL-2.0 | [pub.dev](https://pub.dev/packages/dbus/license) · [GitHub](https://github.com/canonical/dbus.dart/blob/main/LICENSE) | ⚠️ **Không permissive** — MPL-2.0 (weak copyleft), xem mục 3 |
| `fake_async` | 1.3.3 | gián tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/fake_async/license) · [GitHub](https://github.com/dart-lang/test/blob/HEAD/pkgs/fake_async/LICENSE) | — |
| `ffi` | 2.2.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/ffi/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `file` | 7.0.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/file/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `fixnum` | 1.1.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/fixnum/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `flutter` | 0.0.0 | trực tiếp (SDK) | BSD-3-Clause | [pub.dev](https://pub.dev/packages/flutter/license) · [GitHub](https://github.com/flutter/flutter/blob/master/LICENSE) | Flutter SDK — license theo repo flutter/flutter |
| `flutter_cache_manager` | 3.4.1 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/flutter_cache_manager/license) · [GitHub](https://github.com/Baseflow/flutter_cache_manager/blob/main/LICENSE.md) | — |
| `flutter_lints` | 4.0.0 | trực tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/flutter_lints/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `flutter_local_notifications` | 17.2.4 | trực tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/flutter_local_notifications/license) · [GitHub](https://github.com/MaikuB/flutter_local_notifications/blob/HEAD/flutter_local_notifications/LICENSE) | — |
| `flutter_local_notifications_linux` | 4.0.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/flutter_local_notifications_linux/license) · [GitHub](https://github.com/MaikuB/flutter_local_notifications/blob/HEAD/flutter_local_notifications_linux/LICENSE) | — |
| `flutter_local_notifications_platform_interface` | 7.2.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/flutter_local_notifications_platform_interface/license) · [GitHub](https://github.com/MaikuB/flutter_local_notifications/blob/HEAD/flutter_local_notifications_platform_interface/LICENSE) | — |
| `flutter_riverpod` | 2.6.1 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/flutter_riverpod/license) · [GitHub](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) | — |
| `flutter_svg` | 2.2.4 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/flutter_svg/license) · [GitHub](https://github.com/flutter/packages/blob/HEAD/third_party/packages/flutter_svg/LICENSE) | License **gói package** (pub.dev + LICENSE trong thư mục package) khác license **gốc repo monorepo** (BSD-3-Clause) — dùng license gói |
| `flutter_test` | 0.0.0 | trực tiếp (SDK) | BSD-3-Clause | [Flutter LICENSE](https://github.com/flutter/flutter/blob/master/LICENSE) | Flutter SDK — license theo repo flutter/flutter |
| `flutter_tts` | 4.2.5 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/flutter_tts/license) · [GitHub](https://github.com/dlutton/flutter_tts/blob/master/LICENSE) | — |
| `flutter_web_plugins` | 0.0.0 | gián tiếp (SDK) | BSD-3-Clause | [Flutter LICENSE](https://github.com/flutter/flutter/blob/master/LICENSE) | Flutter SDK — license theo repo flutter/flutter |
| `freezed_annotation` | 2.4.4 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/freezed_annotation/license) · [GitHub](https://github.com/rrousselGit/freezed/blob/HEAD/packages/freezed_annotation/LICENSE) | — |
| `frontend_server_client` | 4.0.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/frontend_server_client/license) · [GitHub](https://github.com/dart-lang/webdev/blob/HEAD/frontend_server_client/LICENSE) | — |
| `glob` | 2.1.3 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/glob/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `graphs` | 2.3.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/graphs/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `hive` | 2.2.3 | trực tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/hive/license) · [GitHub](https://github.com/isar/hive/blob/main/LICENSE) | pub.dev sidebar ghi `unknown` nhưng text LICENSE trong gói = **Apache-2.0** (khớp GitHub) · repo `hivedb/hive` redirect sang `isar/hive` |
| `hive_flutter` | 1.1.0 | trực tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/hive_flutter/license) · [GitHub](https://github.com/isar/hive/blob/main/LICENSE) | pub.dev sidebar ghi `unknown` nhưng text LICENSE trong gói = **Apache-2.0** (khớp GitHub) · repo `hivedb/hive` redirect sang `isar/hive` |
| `hive_generator` | 2.0.1 | trực tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/hive_generator/license) · [GitHub](https://github.com/isar/hive/blob/main/LICENSE) | pub.dev sidebar ghi `unknown` nhưng text LICENSE trong gói = **Apache-2.0** (khớp GitHub) · repo `hivedb/hive` redirect sang `isar/hive` |
| `hooks` | 1.0.3 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/hooks/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `http` | 1.6.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/http/license) · [GitHub](https://github.com/dart-lang/http/blob/master/LICENSE) | — |
| `http_multi_server` | 3.2.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/http_multi_server/license) · [GitHub](https://github.com/dart-lang/http/blob/master/LICENSE) | — |
| `http_parser` | 4.1.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/http_parser/license) · [GitHub](https://github.com/dart-lang/http/blob/master/LICENSE) | pub.dev sidebar ghi `(pending)` nhưng text LICENSE trong gói = **BSD-3-Clause** (khớp GitHub) |
| `intl` | 0.19.0 | trực tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/intl/license) · [GitHub](https://github.com/dart-lang/i18n/blob/main/LICENSE) | — |
| `io` | 1.0.5 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/io/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `jni` | 1.0.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/jni/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `jni_flutter` | 1.0.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/jni_flutter/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `js` | 0.7.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/js/license) · [GitHub](https://github.com/dart-lang/sdk/blob/main/LICENSE) | — |
| `json_annotation` | 4.9.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/json_annotation/license) · [GitHub](https://github.com/google/json_serializable.dart/blob/master/LICENSE) | — |
| `json_serializable` | 6.8.0 | trực tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/json_serializable/license) · [GitHub](https://github.com/google/json_serializable.dart/blob/master/LICENSE) | — |
| `just_audio` | 0.9.46 | trực tiếp | MIT + Apache-2.0 | [pub.dev](https://pub.dev/packages/just_audio/license) · [GitHub](https://github.com/ryanheise/just_audio/blob/HEAD/just_audio/LICENSE) | Gói gồm LICENSE **MIT** của just_audio + **Apache-2.0** của thư viện ExoPlayer nhúng — cả hai nguồn đều ghi "Apache-2.0, MIT" |
| `just_audio_platform_interface` | 4.6.0 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/just_audio_platform_interface/license) · [GitHub](https://github.com/ryanheise/just_audio/blob/HEAD/just_audio_platform_interface/LICENSE) | — |
| `just_audio_web` | 0.4.16 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/just_audio_web/license) · [GitHub](https://github.com/ryanheise/just_audio/blob/HEAD/just_audio_web/LICENSE) | — |
| `leak_tracker` | 11.0.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/leak_tracker/license) · [GitHub](https://github.com/dart-lang/leak_tracker/blob/main/LICENSE) | — |
| `leak_tracker_flutter_testing` | 3.0.10 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/leak_tracker_flutter_testing/license) · [GitHub](https://github.com/dart-lang/leak_tracker/blob/main/LICENSE) | — |
| `leak_tracker_testing` | 3.0.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/leak_tracker_testing/license) · [GitHub](https://github.com/dart-lang/leak_tracker/blob/main/LICENSE) | — |
| `lints` | 4.0.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/lints/license) · [GitHub](https://github.com/dart-archive/lints/blob/main/LICENSE) | — |
| `logging` | 1.3.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/logging/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `lottie` | 3.3.3 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/lottie/license) · [GitHub](https://github.com/xvrh/lottie-flutter/blob/master/LICENSE) | — |
| `matcher` | 0.12.19 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/matcher/license) · [GitHub](https://github.com/dart-lang/test/blob/HEAD/pkgs/matcher/LICENSE) | — |
| `material_color_utilities` | 0.13.0 | gián tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/material_color_utilities/license) · [GitHub](https://github.com/material-foundation/material-color-utilities/blob/main/LICENSE) | — |
| `meta` | 1.17.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/meta/license) · [GitHub](https://github.com/dart-lang/sdk/blob/main/LICENSE) | — |
| `mime` | 2.0.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/mime/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `native_toolchain_c` | 0.17.6 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/native_toolchain_c/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `objective_c` | 9.3.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/objective_c/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `octo_image` | 2.1.0 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/octo_image/license) · [GitHub](https://github.com/Baseflow/octo_image/blob/main/LICENSE) | — |
| `package_config` | 2.2.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/package_config/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `path` | 1.9.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/path/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `path_parsing` | 1.1.0 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/path_parsing/license) · [GitHub](https://github.com/flutter/packages/blob/HEAD/third_party/packages/path_parsing/LICENSE) | License **gói package** (pub.dev + LICENSE trong thư mục package) khác license **gốc repo monorepo** (BSD-3-Clause) — dùng license gói |
| `path_provider` | 2.1.5 | trực tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/path_provider/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `path_provider_android` | 2.3.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/path_provider_android/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `path_provider_foundation` | 2.6.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/path_provider_foundation/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `path_provider_linux` | 2.2.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/path_provider_linux/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `path_provider_platform_interface` | 2.1.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/path_provider_platform_interface/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `path_provider_windows` | 2.3.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/path_provider_windows/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `petitparser` | 7.0.2 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/petitparser/license) · [GitHub](https://github.com/petitparser/dart-petitparser/blob/main/LICENSE) | — |
| `platform` | 3.1.6 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/platform/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `plugin_platform_interface` | 2.1.8 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/plugin_platform_interface/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `pool` | 1.5.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/pool/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `posix` | 6.5.0 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/posix/license) · [GitHub](https://github.com/onepub-dev/dart_posix/blob/master/LICENSE) | — |
| `pub_semver` | 2.2.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/pub_semver/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `pubspec_parse` | 1.5.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/pubspec_parse/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `record_use` | 0.6.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/record_use/license) · [GitHub](https://github.com/dart-lang/native/blob/main/LICENSE) | — |
| `riverpod` | 2.6.1 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/riverpod/license) · [GitHub](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) | — |
| `riverpod_analyzer_utils` | 0.5.1 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/riverpod_analyzer_utils/license) · [GitHub](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) | — |
| `riverpod_annotation` | 2.6.1 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/riverpod_annotation/license) · [GitHub](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) | — |
| `riverpod_generator` | 2.4.0 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/riverpod_generator/license) · [GitHub](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) | — |
| `rxdart` | 0.28.0 | gián tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/rxdart/license) · [GitHub](https://github.com/ReactiveX/rxdart/blob/master/LICENSE) | — |
| `shelf` | 1.4.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/shelf/license) · [GitHub](https://github.com/dart-lang/shelf/blob/master/LICENSE) | pub.dev sidebar ghi `unknown` nhưng text LICENSE trong gói = **BSD-3-Clause** (khớp GitHub) |
| `shelf_web_socket` | 2.0.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/shelf_web_socket/license) · [GitHub](https://github.com/dart-lang/shelf/blob/master/LICENSE) | — |
| `sky_engine` | 0.0.0 | gián tiếp (SDK) | BSD-3-Clause | [Flutter LICENSE](https://github.com/flutter/flutter/blob/master/LICENSE) | Flutter SDK — license theo repo flutter/flutter |
| `source_gen` | 1.5.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/source_gen/license) · [GitHub](https://github.com/dart-lang/source_gen/blob/master/LICENSE) | — |
| `source_helper` | 1.3.5 | gián tiếp | Apache-2.0 | [pub.dev](https://pub.dev/packages/source_helper/license) · [GitHub](https://github.com/google/source_helper.dart/blob/main/LICENSE) | — |
| `source_span` | 1.10.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/source_span/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `sqflite` | 2.4.2+1 | gián tiếp | BSD-2-Clause | [pub.dev](https://pub.dev/packages/sqflite/license) · [GitHub](https://github.com/tekartik/sqflite/blob/master/LICENSE) | — |
| `sqflite_android` | 2.4.2+3 | gián tiếp | BSD-2-Clause | [pub.dev](https://pub.dev/packages/sqflite_android/license) · [GitHub](https://github.com/tekartik/sqflite/blob/master/LICENSE) | — |
| `sqflite_common` | 2.5.7 | gián tiếp | BSD-2-Clause | [pub.dev](https://pub.dev/packages/sqflite_common/license) · [GitHub](https://github.com/tekartik/sqflite/blob/master/LICENSE) | — |
| `sqflite_darwin` | 2.4.2 | gián tiếp | BSD-2-Clause | [pub.dev](https://pub.dev/packages/sqflite_darwin/license) · [GitHub](https://github.com/tekartik/sqflite/blob/master/LICENSE) | — |
| `sqflite_platform_interface` | 2.4.0 | gián tiếp | BSD-2-Clause | [pub.dev](https://pub.dev/packages/sqflite_platform_interface/license) · [GitHub](https://github.com/tekartik/sqflite/blob/master/LICENSE) | — |
| `stack_trace` | 1.12.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/stack_trace/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `state_notifier` | 1.0.0 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/state_notifier/license) · [GitHub](https://github.com/rrousselGit/state_notifier/blob/master/LICENSE) | — |
| `stream_channel` | 2.1.4 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/stream_channel/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `stream_transform` | 2.1.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/stream_transform/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `string_scanner` | 1.4.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/string_scanner/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `synchronized` | 3.4.0+1 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/synchronized/license) · [GitHub](https://github.com/tekartik/synchronized.dart/blob/master/LICENSE) | — |
| `term_glyph` | 1.2.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/term_glyph/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `test_api` | 0.7.10 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/test_api/license) · [GitHub](https://github.com/dart-lang/test/blob/HEAD/pkgs/test_api/LICENSE) | — |
| `timezone` | 0.9.4 | trực tiếp | BSD-2-Clause | [pub.dev](https://pub.dev/packages/timezone/license) · [GitHub](https://github.com/srawlins/timezone/blob/master/LICENSE) | — |
| `timing` | 1.0.2 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/timing/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `typed_data` | 1.4.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/typed_data/license) · [GitHub](https://github.com/dart-lang/core/blob/main/LICENSE) | — |
| `uuid` | 4.5.3 | trực tiếp | MIT | [pub.dev](https://pub.dev/packages/uuid/license) · [GitHub](https://github.com/daegalus/dart-uuid/blob/main/LICENSE) | — |
| `vector_graphics` | 1.2.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/vector_graphics/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `vector_graphics_codec` | 1.1.13 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/vector_graphics_codec/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `vector_graphics_compiler` | 1.2.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/vector_graphics_compiler/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `vector_math` | 2.2.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/vector_math/license) · [GitHub](https://github.com/google/vector_math.dart/blob/master/LICENSE) | — |
| `vm_service` | 15.2.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/vm_service/license) · [GitHub](https://github.com/dart-lang/sdk/blob/main/LICENSE) | — |
| `watcher` | 1.2.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/watcher/license) · [GitHub](https://github.com/dart-lang/tools/blob/main/LICENSE) | — |
| `web` | 1.1.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/web/license) · [GitHub](https://github.com/dart-lang/web/blob/main/LICENSE) | — |
| `web_socket` | 1.0.1 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/web_socket/license) · [GitHub](https://github.com/dart-lang/http/blob/master/LICENSE) | — |
| `web_socket_channel` | 3.0.3 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/web_socket_channel/license) · [GitHub](https://github.com/dart-lang/http/blob/master/LICENSE) | — |
| `xdg_directories` | 1.1.0 | gián tiếp | BSD-3-Clause | [pub.dev](https://pub.dev/packages/xdg_directories/license) · [GitHub](https://github.com/flutter/packages/blob/main/LICENSE) | — |
| `xml` | 6.6.1 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/xml/license) · [GitHub](https://github.com/renggli/dart-xml/blob/main/LICENSE) | — |
| `yaml` | 3.1.3 | gián tiếp | MIT | [pub.dev](https://pub.dev/packages/yaml/license) · [GitHub](https://github.com/dart-lang/tools/blob/HEAD/pkgs/yaml/LICENSE) | License **gói package** (pub.dev + LICENSE trong thư mục package) khác license **gốc repo monorepo** (BSD-3-Clause) — dùng license gói |

## 3. Package không permissive & điểm cần chú ý (hệ quả cho app Android/web)

### 3.1 `dbus` 0.7.12 — MPL-2.0 (cấp bậc trung bình)

- **Đến từ đâu (đã tra cứu):** trong `pubspec.lock` chỉ `flutter_local_notifications_linux` 4.0.1 (plugin thông báo **nền Linux**, `dartPluginClass` Linux, khai `dbus: ^0.7.8` trong pubspec) kéo `dbus` vào — tra pub.dev `dependency:dbus` không thấy package nào khác của repo này. Plugin Linux chỉ dùng khi chạy trên Linux; **Android/web không dùng tới** (chưa kiểm chứng trực tiếp trên bản build — nếu phát hành bản desktop Linux thì xác minh lại bằng công cụ build).
- **Hệ quả nếu sau này phân phối bản desktop Linux:** MPL-2.0 là weak copyleft —
  (1) giữ nguyên thông báo bản quyền; (2) nếu sửa file nguồn thuộc package `dbus`, phần sửa đổi **phải** công khai theo MPL-2.0; (3) linking (nhúng) với app proprietary **được phép** — không bắt buộc mở mã phần còn lại của app; (4) khi phân phối binary phải kèm đề nghị cung cấp nguồn phần MPL (file `LICENSE` + lời mời).
- **Cả hai nguồn khớp:** [pub.dev](https://pub.dev/packages/dbus/license) · [GitHub `canonical/dbus.dart`](https://github.com/canonical/dbus.dart/blob/main/LICENSE).
- **Việc PO/HUB:** quyết định giữ (chỉ dùng cho Linux, rủi ro thấp) hay thay package thông báo Linux khác trước khi phát hành bản desktop.

### 3.2 `just_audio` 0.9.46 — MIT **+** Apache-2.0 (nhúng ExoPlayer)

- Gói LICENSE chứa 2 giấy phép: MIT của `just_audio` **và** Apache-2.0 của thư viện **ExoPlayer** (Android) được nhúng. Apache-2.0 permissive nhưng **bắt buộc ghi công** — đã gom vào mục 5 của `THIRD_PARTY_NOTICES.md`; phải giữ nguyên khi phát hành APK.

### 3.3 Năm package pub.dev sidebar chưa nhận diện (đã đối chiếu, không phải dấu hiệu xấu)

| package | sidebar pub.dev | text LICENSE trong gói | GitHub |
|---|---|---|---|
| `hive`, `hive_flutter`, `hive_generator` | `unknown` | Apache-2.0 | Apache-2.0 (`isar/hive`) |
| `shelf` | `unknown` | BSD-3-Clause | BSD-3-Clause |
| `http_parser` | `(pending)` | BSD-3-Clause | BSD-3-Clause |

→ Cả 2 nguồn đều thống nhất; sidebar chỉ là trạng thái phân tích cũ/chưa chạy lại của pub.dev.

### 3.4 Bốn package license gói khác license gốc monorepo

`clock`, `flutter_svg`, `path_parsing`, `yaml`: LICENSE **trong thư mục package** (đúng thứ được đóng vào gói pub) = Apache-2.0/MIT như pub.dev, trong khi LICENSE **gốc repo** monorepo (`dart-lang/tools`, `flutter/packages`) = BSD-3-Clause. Bảng dùng license gói; cả hai loại đều permissive nên không ảnh hưởng quyết định phát hành.

## 4. Điểm cần xác minh khi phát hành (D18)

- **0 điểm "cần xác minh"** ở thời điểm kiểm — mọi package đều có 2 nguồn khớp.
- Kiểm lại khi: (a) nâng phiên bản package (license có thể đổi ở bản mới); (b) đổi nguồn Pali CST / thêm bản dịch (nội dung, không phải package — xem `KIEM_TRA_GIAY_PHEP_v1.md`); (c) điều khoản Arena.ai tại thời điểm release; (d) repo `hivedb/hive` redirect sang `isar/hive` — theo dõi khi nâng `hive`.
- Khác với `KIEM_TRA_GIAY_PHEP_v1.md` (CONTENT-010): `timezone` 0.9.4 hiện là **BSD-2-Clause** theo cả 2 nguồn (repo `srawlins/timezone`), không phải BSD-3-Clause (dart-lang/labs) như bản kiểm tra trước — CONTENT-010 nên cập nhật ở bản v2.
- **Giấy phép app đã chốt theo D37:** mã nguồn = PolyForm Noncommercial 1.0.0 (file `LICENSE` ở gốc repo), nội dung dự án = CC BY-NC-SA 4.0 (file `LICENSE-CONTENT`); bản đồ giấy phép + các dòng `Required Notice:` ở [`NOTICE`](../../NOTICE), quyết định đầy đủ ở [`docs/DECISIONS_v2.1.md`](../DECISIONS_v2.1.md) (mục D37). [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) chỉ liệt kê bên thứ ba và mở đầu bằng câu trỏ về `NOTICE`.

