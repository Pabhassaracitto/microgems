# THIRD_PARTY_NOTICES (bản nháp)

> **Phần bổ sung cho [`NOTICE`](../../NOTICE) ở gốc repo** — file này chỉ liệt kê thành
> phần bên thứ ba. Giấy phép của chính MicroGems (mã nguồn PolyForm Noncommercial 1.0.0 —
> `LICENSE`; nội dung CC BY-NC-SA 4.0 — `LICENSE-CONTENT`) và bản đồ giấy phép đầy đủ xem
> `NOTICE` (quyết định D37, [`docs/DECISIONS_v2.1.md`](../DECISIONS_v2.1.md)).
> Bản nháp theo phiếu `CONTENT-012-NOTICE`, do agent Arena soạn ngày 2026-12-11 từ bảng
> kiểm kê [`KIEM_KE_PACKAGE_v1.md`](KIEM_KE_PACKAGE_v1.md) (đối chiếu 2 nguồn cho cả 137
> package trong `pubspec.lock`). **Chưa phải bản chính thức:** chưa phát hành, còn chờ
> Thầy (và luật sư) duyệt. Khi phát hành phải giữ nguyên các đoạn ghi công dưới đây
> trong bản phân phối.

---

# Third-Party Notices — MicroGems (DRAFT)

MicroGems is an educational Flutter application. This file lists third-party components
included in or used to build the application. Attribution notices below must be retained
in any distribution of the application.

## 1. Pali texts — Chaṭṭha Saṅgāyana (CST) edition

Pali passages in `assets/data/*.json` (field `fact_pali`) are quoted from the
Chaṭṭha Saṅgāyana edition of the Tipiṭaka, published by the **Vipassana Research
Institute (VRI), tipitaka.org**, obtained via the `VipassanaTech/tipitaka-xml`
repository.

- Copyright © Vipassana Research Institute.
- Source: [tipitaka.org](https://tipitaka.org/) · [github.com/VipassanaTech/tipitaka-xml](https://github.com/VipassanaTech/tipitaka-xml)
- Conditions (per the upstream README): free for **non-commercial use with attribution**;
  redistribution of the source XML is not permitted without prior approval from VRI.
  A written permission request to VRI (help@tipitaka.org) **is being drafted**
  (ticket `CONTENT-013-THU-XIN-PHEP`) and **has not yet been sent**; until approval is
  received, VRI's terms prevail (as stated in [`NOTICE`](../../NOTICE)).

## 2. SuttaCentral — numbering and reference data

Sutta identifiers and numbering rules (fields `ref`, `citation`, `citation_full`) follow
**[SuttaCentral](https://suttacentral.net)**.

- SuttaCentral's original data is released under **CC0 1.0**
  ([bilara-data policy](https://github.com/suttacentral/bilara-data)).
- No translation text from SuttaCentral is redistributed in this application.

## 3. Noto Sans typeface

The bundled typeface **Noto Sans** (Vietnamese + Pali subsets, `assets/fonts/NotoSans-*.ttf`) is
Copyright © The Noto Project Authors, licensed under the **SIL Open Font License 1.1**.

- Full license text: [`assets/fonts/NotoSans-OFL.txt`](../../assets/fonts/NotoSans-OFL.txt)
- Source: [fonts.google.com/noto](https://fonts.google.com/noto) · [notofonts/latin-greek-cyrillic](https://github.com/notofonts/latin-greek-cyrillic)

## 4. AI-generated images and audio

- The 49 illustrations in `assets/bits/*.webp` and the 203 text-to-speech clips in
  `assets/audio/*.mp3` were generated with AI tools on **[Arena.ai](https://arena.ai)**
  (see `assets/bits/CREDITS.md` and `docs/audio/audio_manifest.json`).
- Under the [Arena Terms of Use](https://help.arena.ai/articles/5629909088-terms-of-use), the user owns the output, but Arena does not warrant that it is uniquely owned or
  protected by intellectual-property rights.

## 5. Dart / Flutter packages

All **137** packages locked in `pubspec.lock` (24 direct, 113 transitive).
Per-package versions, direct/transitive status and dual-source links:
[`docs/legal/KIEM_KE_PACKAGE_v1.md`](KIEM_KE_PACKAGE_v1.md).

### BSD-3-Clause

- `_fe_analyzer_shared` 67.0.0 — [license](https://pub.dev/packages/_fe_analyzer_shared/license)
- `analyzer` 6.4.1 — [license](https://pub.dev/packages/analyzer/license)
- `analyzer_plugin` 0.11.3 — [license](https://pub.dev/packages/analyzer_plugin/license)
- `args` 2.7.0 — [license](https://pub.dev/packages/args/license)
- `async` 2.13.1 — [license](https://pub.dev/packages/async/license)
- `boolean_selector` 2.1.2 — [license](https://pub.dev/packages/boolean_selector/license)
- `build` 2.4.1 — [license](https://pub.dev/packages/build/license)
- `build_config` 1.1.2 — [license](https://pub.dev/packages/build_config/license)
- `build_daemon` 4.1.1 — [license](https://pub.dev/packages/build_daemon/license)
- `build_resolvers` 2.4.2 — [license](https://pub.dev/packages/build_resolvers/license)
- `build_runner` 2.4.13 — [license](https://pub.dev/packages/build_runner/license)
- `build_runner_core` 7.3.2 — [license](https://pub.dev/packages/build_runner_core/license)
- `built_collection` 5.1.1 — [license](https://pub.dev/packages/built_collection/license)
- `built_value` 8.12.6 — [license](https://pub.dev/packages/built_value/license)
- `characters` 1.4.1 — [license](https://pub.dev/packages/characters/license)
- `checked_yaml` 2.0.4 — [license](https://pub.dev/packages/checked_yaml/license)
- `code_assets` 1.0.0 — [license](https://pub.dev/packages/code_assets/license)
- `code_builder` 4.11.1 — [license](https://pub.dev/packages/code_builder/license)
- `collection` 1.19.1 — [license](https://pub.dev/packages/collection/license)
- `convert` 3.1.2 — [license](https://pub.dev/packages/convert/license)
- `crypto` 3.0.7 — [license](https://pub.dev/packages/crypto/license)
- `dart_style` 2.3.6 — [license](https://pub.dev/packages/dart_style/license)
- `ffi` 2.2.0 — [license](https://pub.dev/packages/ffi/license)
- `file` 7.0.1 — [license](https://pub.dev/packages/file/license)
- `fixnum` 1.1.1 — [license](https://pub.dev/packages/fixnum/license)
- `flutter` 0.0.0 — [license](https://pub.dev/packages/flutter/license)
- `flutter_lints` 4.0.0 — [license](https://pub.dev/packages/flutter_lints/license)
- `flutter_local_notifications` 17.2.4 — [license](https://pub.dev/packages/flutter_local_notifications/license)
- `flutter_local_notifications_linux` 4.0.1 — [license](https://pub.dev/packages/flutter_local_notifications_linux/license)
- `flutter_local_notifications_platform_interface` 7.2.0 — [license](https://pub.dev/packages/flutter_local_notifications_platform_interface/license)
- `flutter_test` 0.0.0 — [license](https://github.com/flutter/flutter/blob/master/LICENSE)
- `flutter_web_plugins` 0.0.0 — [license](https://github.com/flutter/flutter/blob/master/LICENSE)
- `frontend_server_client` 4.0.0 — [license](https://pub.dev/packages/frontend_server_client/license)
- `glob` 2.1.3 — [license](https://pub.dev/packages/glob/license)
- `graphs` 2.3.2 — [license](https://pub.dev/packages/graphs/license)
- `hooks` 1.0.3 — [license](https://pub.dev/packages/hooks/license)
- `http` 1.6.0 — [license](https://pub.dev/packages/http/license)
- `http_multi_server` 3.2.2 — [license](https://pub.dev/packages/http_multi_server/license)
- `http_parser` 4.1.2 — [license](https://pub.dev/packages/http_parser/license)
- `intl` 0.19.0 — [license](https://pub.dev/packages/intl/license)
- `io` 1.0.5 — [license](https://pub.dev/packages/io/license)
- `jni` 1.0.0 — [license](https://pub.dev/packages/jni/license)
- `jni_flutter` 1.0.1 — [license](https://pub.dev/packages/jni_flutter/license)
- `js` 0.7.2 — [license](https://pub.dev/packages/js/license)
- `json_annotation` 4.9.0 — [license](https://pub.dev/packages/json_annotation/license)
- `json_serializable` 6.8.0 — [license](https://pub.dev/packages/json_serializable/license)
- `leak_tracker` 11.0.2 — [license](https://pub.dev/packages/leak_tracker/license)
- `leak_tracker_flutter_testing` 3.0.10 — [license](https://pub.dev/packages/leak_tracker_flutter_testing/license)
- `leak_tracker_testing` 3.0.2 — [license](https://pub.dev/packages/leak_tracker_testing/license)
- `lints` 4.0.0 — [license](https://pub.dev/packages/lints/license)
- `logging` 1.3.0 — [license](https://pub.dev/packages/logging/license)
- `matcher` 0.12.19 — [license](https://pub.dev/packages/matcher/license)
- `meta` 1.17.0 — [license](https://pub.dev/packages/meta/license)
- `mime` 2.0.0 — [license](https://pub.dev/packages/mime/license)
- `native_toolchain_c` 0.17.6 — [license](https://pub.dev/packages/native_toolchain_c/license)
- `objective_c` 9.3.0 — [license](https://pub.dev/packages/objective_c/license)
- `package_config` 2.2.0 — [license](https://pub.dev/packages/package_config/license)
- `path` 1.9.1 — [license](https://pub.dev/packages/path/license)
- `path_provider` 2.1.5 — [license](https://pub.dev/packages/path_provider/license)
- `path_provider_android` 2.3.1 — [license](https://pub.dev/packages/path_provider_android/license)
- `path_provider_foundation` 2.6.0 — [license](https://pub.dev/packages/path_provider_foundation/license)
- `path_provider_linux` 2.2.1 — [license](https://pub.dev/packages/path_provider_linux/license)
- `path_provider_platform_interface` 2.1.2 — [license](https://pub.dev/packages/path_provider_platform_interface/license)
- `path_provider_windows` 2.3.0 — [license](https://pub.dev/packages/path_provider_windows/license)
- `platform` 3.1.6 — [license](https://pub.dev/packages/platform/license)
- `plugin_platform_interface` 2.1.8 — [license](https://pub.dev/packages/plugin_platform_interface/license)
- `pool` 1.5.2 — [license](https://pub.dev/packages/pool/license)
- `pub_semver` 2.2.0 — [license](https://pub.dev/packages/pub_semver/license)
- `pubspec_parse` 1.5.0 — [license](https://pub.dev/packages/pubspec_parse/license)
- `record_use` 0.6.0 — [license](https://pub.dev/packages/record_use/license)
- `shelf` 1.4.2 — [license](https://pub.dev/packages/shelf/license)
- `shelf_web_socket` 2.0.1 — [license](https://pub.dev/packages/shelf_web_socket/license)
- `sky_engine` 0.0.0 — [license](https://github.com/flutter/flutter/blob/master/LICENSE)
- `source_gen` 1.5.0 — [license](https://pub.dev/packages/source_gen/license)
- `source_span` 1.10.2 — [license](https://pub.dev/packages/source_span/license)
- `stack_trace` 1.12.1 — [license](https://pub.dev/packages/stack_trace/license)
- `stream_channel` 2.1.4 — [license](https://pub.dev/packages/stream_channel/license)
- `stream_transform` 2.1.1 — [license](https://pub.dev/packages/stream_transform/license)
- `string_scanner` 1.4.1 — [license](https://pub.dev/packages/string_scanner/license)
- `term_glyph` 1.2.2 — [license](https://pub.dev/packages/term_glyph/license)
- `test_api` 0.7.10 — [license](https://pub.dev/packages/test_api/license)
- `timing` 1.0.2 — [license](https://pub.dev/packages/timing/license)
- `typed_data` 1.4.0 — [license](https://pub.dev/packages/typed_data/license)
- `vector_graphics` 1.2.0 — [license](https://pub.dev/packages/vector_graphics/license)
- `vector_graphics_codec` 1.1.13 — [license](https://pub.dev/packages/vector_graphics_codec/license)
- `vector_graphics_compiler` 1.2.1 — [license](https://pub.dev/packages/vector_graphics_compiler/license)
- `vector_math` 2.2.0 — [license](https://pub.dev/packages/vector_math/license)
- `vm_service` 15.2.0 — [license](https://pub.dev/packages/vm_service/license)
- `watcher` 1.2.1 — [license](https://pub.dev/packages/watcher/license)
- `web` 1.1.1 — [license](https://pub.dev/packages/web/license)
- `web_socket` 1.0.1 — [license](https://pub.dev/packages/web_socket/license)
- `web_socket_channel` 3.0.3 — [license](https://pub.dev/packages/web_socket_channel/license)
- `xdg_directories` 1.1.0 — [license](https://pub.dev/packages/xdg_directories/license)

### MIT

- `archive` 4.0.9 — [license](https://pub.dev/packages/archive/license)
- `audio_session` 0.1.25 — [license](https://pub.dev/packages/audio_session/license)
- `cached_network_image` 3.4.1 — [license](https://pub.dev/packages/cached_network_image/license)
- `cached_network_image_platform_interface` 4.1.1 — [license](https://pub.dev/packages/cached_network_image_platform_interface/license)
- `cached_network_image_web` 1.3.1 — [license](https://pub.dev/packages/cached_network_image_web/license)
- `confetti` 0.7.0 — [license](https://pub.dev/packages/confetti/license)
- `flutter_cache_manager` 3.4.1 — [license](https://pub.dev/packages/flutter_cache_manager/license)
- `flutter_riverpod` 2.6.1 — [license](https://pub.dev/packages/flutter_riverpod/license)
- `flutter_svg` 2.2.4 — [license](https://pub.dev/packages/flutter_svg/license)
- `flutter_tts` 4.2.5 — [license](https://pub.dev/packages/flutter_tts/license)
- `freezed_annotation` 2.4.4 — [license](https://pub.dev/packages/freezed_annotation/license)
- `just_audio_platform_interface` 4.6.0 — [license](https://pub.dev/packages/just_audio_platform_interface/license)
- `just_audio_web` 0.4.16 — [license](https://pub.dev/packages/just_audio_web/license)
- `lottie` 3.3.3 — [license](https://pub.dev/packages/lottie/license)
- `octo_image` 2.1.0 — [license](https://pub.dev/packages/octo_image/license)
- `path_parsing` 1.1.0 — [license](https://pub.dev/packages/path_parsing/license)
- `petitparser` 7.0.2 — [license](https://pub.dev/packages/petitparser/license)
- `posix` 6.5.0 — [license](https://pub.dev/packages/posix/license)
- `riverpod` 2.6.1 — [license](https://pub.dev/packages/riverpod/license)
- `riverpod_analyzer_utils` 0.5.1 — [license](https://pub.dev/packages/riverpod_analyzer_utils/license)
- `riverpod_annotation` 2.6.1 — [license](https://pub.dev/packages/riverpod_annotation/license)
- `riverpod_generator` 2.4.0 — [license](https://pub.dev/packages/riverpod_generator/license)
- `state_notifier` 1.0.0 — [license](https://pub.dev/packages/state_notifier/license)
- `synchronized` 3.4.0+1 — [license](https://pub.dev/packages/synchronized/license)
- `uuid` 4.5.3 — [license](https://pub.dev/packages/uuid/license)
- `xml` 6.6.1 — [license](https://pub.dev/packages/xml/license)
- `yaml` 3.1.3 — [license](https://pub.dev/packages/yaml/license)

### BSD-2-Clause

- `sqflite` 2.4.2+1 — [license](https://pub.dev/packages/sqflite/license)
- `sqflite_android` 2.4.2+3 — [license](https://pub.dev/packages/sqflite_android/license)
- `sqflite_common` 2.5.7 — [license](https://pub.dev/packages/sqflite_common/license)
- `sqflite_darwin` 2.4.2 — [license](https://pub.dev/packages/sqflite_darwin/license)
- `sqflite_platform_interface` 2.4.0 — [license](https://pub.dev/packages/sqflite_platform_interface/license)
- `timezone` 0.9.4 — [license](https://pub.dev/packages/timezone/license)

### Apache-2.0

- `clock` 1.1.2 — [license](https://pub.dev/packages/clock/license)
- `custom_lint_core` 0.6.3 — [license](https://pub.dev/packages/custom_lint_core/license)
- `fake_async` 1.3.3 — [license](https://pub.dev/packages/fake_async/license)
- `hive` 2.2.3 — [license](https://pub.dev/packages/hive/license)
- `hive_flutter` 1.1.0 — [license](https://pub.dev/packages/hive_flutter/license)
- `hive_generator` 2.0.1 — [license](https://pub.dev/packages/hive_generator/license)
- `material_color_utilities` 0.13.0 — [license](https://pub.dev/packages/material_color_utilities/license)
- `rxdart` 0.28.0 — [license](https://pub.dev/packages/rxdart/license)
- `source_helper` 1.3.5 — [license](https://pub.dev/packages/source_helper/license)

### MIT + Apache-2.0 (bundled third-party code)

- `just_audio` 0.9.46 — [license](https://pub.dev/packages/just_audio/license) (includes ExoPlayer, Apache-2.0)

### MPL-2.0 (weak copyleft — action required before any Linux desktop release)

- `dbus` 0.7.12 — [license](https://pub.dev/packages/dbus/license) (pulled in only via `flutter_local_notifications_linux`, a Linux-only plugin)

## 6. Flutter and Dart SDK

The build toolchain and embedded runtime (**Flutter**, **Dart**) are licensed under the
**BSD-3-Clause** license — [flutter/flutter LICENSE](https://github.com/flutter/flutter/blob/master/LICENSE).
Binary artifacts produced by Flutter include its own `NOTICES` file, which must be kept
in the release.

## 7. MicroGems application source code

The application's own source code (`lib/`, `tool/`, `test/`, docs) is licensed under the
**PolyForm Noncommercial License 1.0.0** (see [`LICENSE`](../../LICENSE)); project content
is licensed under **CC BY-NC-SA 4.0** (see [`LICENSE-CONTENT`](../../LICENSE-CONTENT)).
Full licensing map and required attribution: [`NOTICE`](../../NOTICE) (decision D37,
[`docs/DECISIONS_v2.1.md`](../DECISIONS_v2.1.md)).

---

*Draft generated 2026-12-11 by agent Arena for `CONTENT-012-NOTICE`. This is a technical inventory, not legal advice.*
