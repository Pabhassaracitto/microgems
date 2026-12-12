# CONTENT-010-GIAY-PHEP — Bản kiểm tra giấy phép v1 (Plan 0.3)

> ⚠️ **Đây là bản kiểm tra kỹ thuật (technical license audit), KHÔNG phải ý kiến pháp lý.**
> Mọi khẳng định đều kèm link nguồn tra cứu công khai; chỗ nào không chắc đã ghi
> **"cần xác minh"** theo D18. Trước khi phát hành, PO cần cho luật sư (hoặc đơn vị
> tư vấn pháp lý) đọc lại bản này.

- **Ngày kiểm:** 2026-12-10 · **Người kiểm:** agent Arena (nhánh `arena/57474be7-microgems`)
- **Phiếu việc:** `docs/project/lanes/CONTENT-010-GIAY-PHEP.md` · **Phạm vi:** repo `Pabhassaracitto/microgems` (bản trên nhánh HUB)
- **Phương pháp:** tra cứu mạng công khai (README, issue GitHub, trang chính thức) + đọc
  file trong repo (`pubspec.yaml`, `pubspec.lock`, `assets/bits/CREDITS.md`,
  `docs/audio/audio_manifest.json`, `assets/data/*.json`, `assets/fonts/NotoSans-OFL.txt`).
  Giấy phép package được **chéo 2 nguồn**: nội dung file LICENSE trên GitHub API và mục
  "Detected license" trên `pub.dev/packages/<tên>/score`.

## 1. Bảng kiểm tra giấy phép

| Thành phần | Dùng ở đâu | Nguồn | Giấy phép (link) | Điều kiện phải làm | Rủi ro | PO cần quyết gì |
|---|---|---|---|---|---|---|
| **Văn bản Pali CST** (Chaṭṭha Saṅgāyana, VRI / tipitaka.org) | Trường `fact_pali` trong `assets/data/*.json` (154 sự thật + 49 Bit) **trích nguyên văn**; hiển thị thẻ học Bé/Hành giả | VRI, Ấn Độ — [tipitaka.org](https://tipitaka.org/); trích qua repo `VipassanaTech/tipitaka-xml` (mục 2) | Không có giấy phép SPDX. README repo ghi *"freely available for non-commercial use, attribute Vipassana Research Institute"* ([README](https://github.com/VipassanaTech/tipitaka-xml)); issue nội bộ VRI đề xuất header *"Copyright VRI… redistribution is not permitted without prior approval… contact help@tipitaka.org"* ([issue #2152](https://github.com/VipassanaTech/tipitaka-xml/issues/2152)) | **Phi thương mại** + ghi công VRI; đồng bộ bản sửa lỗi; KHÔNG phân phối lại khi chưa có chấp thuận của VRI (theo đề xuất trong issue); dùng ngoài mục đích trên phải xin phép | **CAO** — điều khoản chỉ là dòng README, nội dung mâu thuẫn ("freely available" vs "redistribution not permitted"); app đang đóng gói trích dẫn trong bản build = phân phối lại một phần | Gửi email `help@tipitaka.org` xin phép bằng văn bản (mô tả app dạy học phi thương mại, trích ngắn có ghi công); lưu thư chấp thuận |
| **Repo `VipassanaTech/tipitaka-xml`** | Nguồn tải file XML khi trích `fact_pali` (2026-12-03, xem `source_note`); tool kiểm trích dẫn (CONTENT-008) sẽ đối chiếu file CST từ repo này | [github.com/VipassanaTech/tipitaka-xml](https://github.com/VipassanaTech/tipitaka-xml) ("tipitaka.org public xml files") | **KHÔNG có file LICENSE** (GitHub API trả `license: null`); điều kiện duy nhất nằm ở [README](https://github.com/VipassanaTech/tipitaka-xml#readme) | Tôn trọng điều kiện README; nên làm theo hướng dẫn của VRI trong [issue #2139](https://github.com/VipassanaTech/tipitaka-xml/issues/2139) (xin phép qua `help@tipitaka.org`, ghi nhận bản quyền VRI) | **CAO** — nguồn dữ liệu gốc không có giấy phép chuẩn hoá; VRI đổi chính sách là app bị ảnh hưởng trực tiếp | Xin chấp thuận bằng văn bản; đề nghị VRI bổ sung file LICENSE vào repo |
| **Số hiệu & dữ liệu SuttaCentral** | Quy tắc đánh số/số hiệu kinh ở trường `ref`, `citation`, `citation_full` (SN/AN/MN/DN/Sn/Khp/Bv…); ghi chú dị bản nhắc "bản PTS/SuttaCentral" (`assets/data/an10.60.json`) | [suttacentral.net](https://suttacentral.net) · [quy tắc đánh số](https://suttacentral.net/numbering) | Tài liệu gốc của SuttaCentral (dữ liệu, số hiệu) dành **CC0 1.0** — xem chính sách trong [repo bilara-data](https://github.com/suttacentral/bilara-data) ("license must be set to CC0… all translations supported by SuttaCentral must use CC0") | Số hiệu kinh là dữ kiện, dùng tự do; **nếu sau này dùng bản dịch đăng trên SC thì kiểm giấy phép từng bản** (vd bản dịch Bhikkhu Sujato CC0; Thanissaro Bhikkhu CC BY-NC 4.0; Bhikkhu Bodhi CC BY-NC-ND) | **THẤP** (hiện chỉ dùng số hiệu) | Ghi công SuttaCentral ở mục "Nguồn & giấy phép" trong app |
| **PTS (Pali Text Society)** | **Hiện KHÔNG dùng số trang PTS, KHÔNG chép chữ PTS** — chỉ nhắc tên ấn bản PTS trong ghi chú dị bản (`assets/data/an10.60.json`) và khi tra cứu đối chiếu | [palitextsociety.org](https://www.palitextsociety.org/) · quy ước đánh số tham khảo: [BPS](https://www.bps.lk/pali_misc/paliabbreviationsystem.html) | ấn bản & bản dịch của PTS giữ bản quyền (mặc định all rights reserved) — **cần xác minh điều khoản sử dụng tại palitextsociety.org**. Một số bản dịch PTS đã được cho phép CC BY-NC 3.0 (vd I. B. Horner) khi phát hành qua SuttaCentral | Sau này nếu thêm số trang PTS (vd "S I 17") thì chỉ dùng **số** (dữ kiện, không bản quyền); tuyệt đối không chép chữ PTS khi chưa xin phép | **THẤP** với hiện trạng (chỉ dùng đánh số) | Giữ nguyên nguyên tắc "chỉ đánh số, không chép chữ" trong mọi tính năng sau |
| **Bản dịch HT. Thích Minh Châu** (tiếng Việt các Nikāya) | Đối chiếu/soạn `fact_vi`, `name_vi` (**diễn ý** — D29); `source_note` hiện ghi "CHƯA đối chiếu bản dịch HT. Thích Minh Châu"; THƯ-05 (CONTENT-009) sẽ đối chiếu tên riêng theo bản dịch này | Đại Tạng Kinh Việt Nam: NXB Tôn Giáo 1991 ([thuvienphatgiao.com](https://www.thuvienphatgiao.com/buddhistbook/detail/book-1538/Kinh-Truong-Bo-tap-1.html)); Viện NCPH VN tái bản 2012 ([thuvienhoasen.org](https://thuvienhoasen.org/a32673/huong-dan-doc-kinh-trung-bo)) | © Dịch giả / nhà xuất bản — **KHÔNG có giấy phép mở** (all rights reserved). Chủ thể quản quyền hiện tại: **cần xác minh** (GHPGVN / Viện NCPH VN) | Chỉ **diễn ý** bằng lời của dự án; nếu trích ngắn phải ghi rõ "theo bản dịch HT. Thích Minh Châu"; **cấm chép nguyên văn** đoạn dài | **CAO** nếu lỡ chép nguyên văn (khâu đối chiếu THƯ-05 dễ vướng); hiện chưa có đoạn nào chép nguyên văn | Liên hệ GHPGVN / Viện NCPH VN (qua NXB Tôn Giáo) xin phép trích ngắn có ghi công — hoặc chốt cam kết chỉ diễn ý tuyệt đối |
| **opentipitaka.org** | **CHỈ tham khảo** tra cứu, không dùng trong app | [opentipitaka.org](https://www.opentipitaka.org/) (About) | Nội dung gốc của dự án: **CC BY-NC-SA 4.0**; tài liệu bên thứ ba theo điều kiện chủ sở hữu; code giữ toàn quyền ([About](https://www.opentipitaka.org/)) | Nếu sau này trích từ đây: ghi công + phi thương mại + chia sẻ cùng giấy phép | **THẤP** (không dùng trong app) | Không cần hành động; chỉ phòng khi sau này trích |
| **Ảnh 49 Bit (AI tạo)** | `assets/bits/*.webp` (49 ảnh, 1024×1024 WebP) — mô tả trong `assets/bits/CREDITS.md` | Tạo bằng AI trên **Arena.ai** ngày 2026-12-10 (theo `assets/bits/CREDITS.md`) | Điều khoản Arena.ai: người dùng **sở hữu output**, nhưng Arena *"không bảo đảm output được bảo hộ quyền sở hữu trí tuệ"* và *"output có thể không duy nhất giữa người dùng"* ([Arena Terms of Use](https://help.arena.ai/articles/5629909088-terms-of-use)) | Ghi công nguồn tạo (Arena.ai) trong NOTICE; kiểm lại điều khoản Arena tại thời điểm phát hành | **TRUNG BÌNH** — ảnh AI khó được bảo hộ bản quyền → bên khác có thể dùng lại; không có độc quyền | Chấp nhận rủi ro (app phi thương mại, ảnh chỉ dùng trong app) **hoặc** thay bằng ảnh hoạ sĩ vẽ (ký chuyển quyền) |
| **Audio tiếng Việt (TTS AI)** | `assets/audio/*.mp3` — 203 clip (`docs/audio/audio_manifest.json`: `kind` = `fact_vi`/`name_vi`, giọng `voice-01` Arena TTS) | Tổng hợp giọng nói trên **Arena.ai** (theo manifest) | Như dòng trên: điều khoản [Arena.ai](https://help.arena.ai/articles/5629909088-terms-of-use) áp cho output TTS | Ghi công nguồn tạo; không dùng giọng mô phỏng người thật; kiểm điều khoản Arena trước release | **TRUNG BÌNH** — output TTS chưa chắc được bảo hộ; phụ thuộc dịch vụ Arena | Như dòng ảnh AI |
| **Font Noto Sans** | `assets/fonts/NotoSans-*.ttf` (bản subset tĩnh), kèm `assets/fonts/NotoSans-OFL.txt` | Noto Project — [fonts.google.com/noto](https://fonts.google.com/noto); header file OFL ghi [notofonts/latin-greek-cyrillic](https://github.com/notofonts/latin-greek-cyrillic) | **SIL Open Font License 1.1** — nguyên văn trong `assets/fonts/NotoSans-OFL.txt`, xem [scripts.sil.org/OFL](https://scripts.sil.org/OFL) | Kèm nguyên văn OFL khi phân phối (đã có trong repo); không bán riêng font; bản subset = bản sửa đổi — không dùng "Reserved Font Name" (OFL của Noto **không** ghi RFN — **cần xác minh** khi phát hành) | **THẤP** | Giữ file `NotoSans-OFL.txt` trong bản release |
| **Package Dart/Flutter trực tiếp** | `pubspec.yaml` / `pubspec.lock` (17 runtime + 5 dev) — chi tiết mục 2 | pub.dev (từng package có trang riêng) | MIT / BSD-3-Clause / Apache-2.0 — **từng package có link ở mục 2** | Giữ nguyên thông báo bản quyền + text license khi phân phối (cả 3 loại đều yêu cầu) → gom vào `NOTICE`/`THIRD_PARTY_LICENSES` | **THẤP** (toàn bộ đều permissive) | Duyệt file NOTICE trước release |
| **Package transitives** | `pubspec.lock` — 113 package transitives (137 − 24 trực tiếp/SDK) | Danh sách trong `pubspec.lock`; trang giấy phép: `https://pub.dev/packages/<tên>/score` | Chủ yếu MIT/BSD/Apache (hệ sinh thái Dart) — **cần xác minh từng cái trước khi phát hành** (bản v1 chưa kiểm đủ) | Kiểm kê đầy đủ + gom NOTICE | **THẤP–TRUNG BÌNH** (nếu có package copyleft bất ngờ — hiện chưa phát hiện) | Giao agent (hoặc PO) chạy kiểm kê trước release |
| **Flutter / Dart SDK** | Công cụ build, `sky_engine`, runtime nhúng trong app | [github.com/flutter/flutter](https://github.com/flutter/flutter) · [dart.dev](https://dart.dev) | **BSD-3-Clause** ([LICENSE flutter/flutter](https://github.com/flutter/flutter/blob/master/LICENSE)) | Giữ thông báo bản quyền trong bản phân phối binary; bản build Flutter tự gom file `NOTICES` — phải giữ trong release | **THẤP** | Không cần |
| **Mã nguồn app MicroGems** | `lib/`, `tool/`, `web/`, `test/`, `docs/`, script CI… | Repo [Pabhassaracitto/microgems](https://github.com/Pabhassaracitto/microgems) | **CHƯA có file LICENSE** — mặc định mọi quyền bảo lưu | Chọn 1 trong 3 giấy phép ở mục 3, thêm `LICENSE` + `NOTICE`; tách rõ quyền code với điều kiện dữ liệu Pali (mục 1) | **TRUNG BÌNH** — không có LICENSE thì không ai (kể cả cộng tác viên) được quyền dùng/sửa hợp lệ; mâu thuẫn tinh thần pháp thí | Chọn MIT / Apache-2.0 / GPL-3.0 (mục 3) |
| **Dữ liệu nội dung `assets/data/*.json`** | 49 Bit + 154 sự thật Level 1–3: `fact_pali` (trích CST), `fact_vi` (diễn ý của dự án), `name_vi`, `ref`, `source_note`… | Tổng hợp: Pali từ VRI (dòng 1), phần diễn ý/tổng hợp do dự án soạn, số hiệu theo SuttaCentral (dòng 3) | **Pha trộn** — phần Pali theo điều kiện VRI (phi thương mại + ghi công); phần diễn ý/tổng hợp thuộc dự án (chưa có LICENSE) | Tách bạch trong NOTICE ("Pali © VRI — dùng phi thương mại có ghi công"); không đóng gói bản dịch Việt nguyên văn, trừ 1 đoạn trích nguyên văn bản HT. Thích Minh Châu (AN 8.39) và 1 đoạn dựa theo bản ấy, sửa theo Pali (AN 3.65, D40) — cả hai có ghi công (D39/D40, đang xin phép) | **TRUNG BÌNH** (liền với dòng 1) | Như dòng 1 + chọn giấy phép cho phần nội dung tự soạn |
| **Biểu tượng web & hoạt ảnh Lottie** | `web/favicon.png`, `web/icons/`; `assets/lottie/` (đang giữ chỗ, chưa có file hoạt ảnh) | Template Flutter + tự tạo (**cần xác minh**); Lottie: chưa có | Template Flutter theo BSD-3-Clause (**cần xác minh**); nếu sau này thêm file `.lottie`/`.json` từ LottieFiles thì phải kiểm giấy phép từng file (nhiều file "free" trên LottieFiles **không** phải giấy phép mở) | Kiểm nguồn từng file trước khi commit | **THẤP** hiện tại | Không cần ngay |

## 2. Chi tiết giấy phép package trực tiếp

Nguồn chéo: file `LICENSE` gốc trên GitHub + mục "Detected license" trên
[pub.dev](https://pub.dev/packages) (trang `/score` của từng package). Phiên bản lấy từ
`pubspec.lock`.

### 2.1 Dependencies (runtime)

| Package | Bản trong `pubspec.lock` | Giấy phép | Link nguồn |
|---|---|---|---|
| `flutter` (SDK) | 0.0.0 (sdk) | BSD-3-Clause | [flutter/flutter LICENSE](https://github.com/flutter/flutter/blob/master/LICENSE) |
| `flutter_riverpod` | 2.6.1 | MIT | [pub.dev/score](https://pub.dev/packages/flutter_riverpod/score) · [LICENSE rrousselGit/riverpod](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) |
| `riverpod_annotation` | 2.6.1 | MIT | [pub.dev/score](https://pub.dev/packages/riverpod_annotation/score) · [LICENSE rrousselGit/riverpod](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) |
| `hive` | 2.2.3 | Apache-2.0 | [pub.dev/score](https://pub.dev/packages/hive/score) · [LICENSE hivedb/hive](https://github.com/hivedb/hive/blob/master/LICENSE) |
| `hive_flutter` | 1.1.0 | Apache-2.0 | [pub.dev/score](https://pub.dev/packages/hive_flutter/score) · [LICENSE hivedb/hive](https://github.com/hivedb/hive/blob/master/LICENSE) |
| `just_audio` | 0.9.46 | MIT | [pub.dev/score](https://pub.dev/packages/just_audio/score) · [LICENSE ryanheise/just_audio](https://github.com/ryanheise/just_audio/blob/master/just_audio/LICENSE) |
| `audio_session` | 0.1.25 | MIT | [pub.dev/score](https://pub.dev/packages/audio_session/score) · [LICENSE ryanheise/audio_session](https://github.com/ryanheise/audio_session/blob/master/LICENSE) |
| `cached_network_image` | 3.4.1 | MIT | [pub.dev/score](https://pub.dev/packages/cached_network_image/score) · [LICENSE Baseflow/flutter_cached_network_image](https://github.com/Baseflow/flutter_cached_network_image) |
| `flutter_svg` | 2.2.4 | MIT | [pub.dev/score](https://pub.dev/packages/flutter_svg/score) · [LICENSE dnfield/flutter_svg](https://github.com/dnfield/flutter_svg/blob/master/LICENSE) |
| `flutter_local_notifications` | 17.2.4 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/flutter_local_notifications/score) · [LICENSE MaikuB/flutter_local_notifications](https://github.com/MaikuB/flutter_local_notifications) |
| `timezone` | 0.9.4 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/timezone/score) · [LICENSE dart-lang/labs (pkgs/timezone)](https://github.com/dart-lang/labs/tree/main/pkgs/timezone) |
| `lottie` | 3.3.3 | MIT | [pub.dev/score](https://pub.dev/packages/lottie/score) · [LICENSE xvrh/lottie-flutter](https://github.com/xvrh/lottie-flutter/blob/master/LICENSE) |
| `confetti` | 0.7.0 | MIT | [pub.dev/score](https://pub.dev/packages/confetti/score) · [LICENSE funwithflutter/flutter_confetti](https://github.com/funwithflutter/flutter_confetti/blob/master/LICENSE) |
| `flutter_tts` | 4.2.5 | MIT | [pub.dev/score](https://pub.dev/packages/flutter_tts/score) · [LICENSE dlutton/flutter_tts](https://github.com/dlutton/flutter_tts/blob/master/LICENSE) |
| `uuid` | 4.5.3 | MIT | [pub.dev/score](https://pub.dev/packages/uuid/score) · [LICENSE Daegalus/dart-uuid](https://github.com/Daegalus/dart-uuid/blob/main/LICENSE) |
| `intl` | 0.19.0 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/intl/score) · [LICENSE dart-lang/intl](https://github.com/dart-lang/intl/blob/master/LICENSE) |
| `path_provider` | 2.1.5 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/path_provider/score) · [LICENSE flutter/packages](https://github.com/flutter/packages/blob/main/LICENSE) |
| `collection` | 1.19.1 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/collection/score) · [LICENSE dart-lang/collection](https://github.com/dart-lang/collection/blob/main/LICENSE) |

### 2.2 Dev dependencies

| Package | Bản trong `pubspec.lock` | Giấy phép | Link nguồn |
|---|---|---|---|
| `flutter_test` (SDK) | 0.0.0 (sdk) | BSD-3-Clause | [flutter/flutter LICENSE](https://github.com/flutter/flutter/blob/master/LICENSE) |
| `flutter_lints` | 4.0.0 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/flutter_lints/score) · [LICENSE dart-lang/lints](https://github.com/dart-lang/lints/blob/main/LICENSE) |
| `build_runner` | 2.4.13 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/build_runner/score) · [LICENSE dart-lang/build](https://github.com/dart-lang/build/blob/master/LICENSE) |
| `hive_generator` | 2.0.1 | Apache-2.0 | [pub.dev/score](https://pub.dev/packages/hive_generator/score) · [LICENSE hivedb/hive_generator](https://github.com/hivedb/hive_generator/blob/master/LICENSE) |
| `riverpod_generator` | 2.4.0 | MIT | [pub.dev/score](https://pub.dev/packages/riverpod_generator/score) · [LICENSE rrousselGit/riverpod](https://github.com/rrousselGit/riverpod/blob/master/LICENSE) |
| `json_serializable` | 6.8.0 | BSD-3-Clause | [pub.dev/score](https://pub.dev/packages/json_serializable/score) · [LICENSE google/json_serializable.dart](https://github.com/google/json_serializable.dart/blob/master/LICENSE) |

> Kết luận mục 2: **toàn bộ package trực tiếp đều là giấy phép permissive**
> (MIT / BSD-3-Clause / Apache-2.0) — tương thích với mọi lựa chọn ở mục 3.
> Điều kiện chung: giữ thông báo bản quyền + text license khi phân phối.

## 3. Ba lựa chọn giấy phép cho mã nguồn app (kèm hệ quả)

| Lựa chọn | Điểm lợi | Hệ quả / đánh đổi |
|---|---|---|
| **MIT** | Tối đa tự do: ai cũng được dùng, sửa, kể cả thương mại; dễ lan toả, dễ nhận đóng góp; phù hợp tinh thần pháp thí | Không bảo vệ bằng copyleft — fork đóng vẫn hợp lệ; không có điều khoản sáng chế rõ ràng |
| **Apache-2.0** | Như MIT + điều khoản **sáng chế** rõ + bắt buộc file NOTICE; an toàn hơn cho dự án dài hơi | Thủ tục nặng hơn (phải gom NOTICE, ghi rõ thay đổi); vẫn cho phép fork đóng |
| **GPL-3.0** | Copyleft: mọi bản phái sinh phải mở nguồn tương tự → giữ dự án "mãi miễn phí" | Cản trở doanh nghiệp/tích hợp; cộng tác viên phải chấp nhận copyleft; **không** giải quyết được giới hạn phi thương mại của dữ liệu Pali CST (GPL là giấy phép code, không áp cho dữ liệu VRI) |

**Gợi ý kỹ thuật (không phải tư vấn pháp lý):** MIT hoặc Apache-2.0 cho mã nguồn, kèm
`NOTICE` ghi rõ dữ liệu Pali CST **không** nằm trong giấy phép code và phải tuân điều
kiện phi thương mại + ghi công của VRI.

## 4. Việc PO phải làm

1. **VRI / CST (ưu tiên cao):** gửi email `help@tipitaka.org` xin phép sử dụng trích dẫn
   Chaṭṭha Saṅgāyana trong app (phi thương mại, trích ngắn có ghi công, không tái phân
   phối XML thô); lưu thư chấp thuận vào repo.
2. **Bản dịch HT. Thích Minh Châu:** liên hệ GHPGVN / Viện Nghiên cứu Phật học Việt Nam
   (qua NXB Tôn Giáo) xin phép trích ngắn có ghi công — hoặc chốt cam kết nội bộ "chỉ
   diễn ý, không chép nguyên văn" và phổ biến cho mọi agent về sau.
3. **Chọn giấy phép mã nguồn** (mục 3) → HUB thêm file `LICENSE` vào repo.
4. **Soạn `NOTICE` / `THIRD_PARTY_LICENSES`** gom: ghi công VRI (tipitaka.org);
   SuttaCentral (CC0 — số hiệu kinh); Noto Sans (OFL 1.1, kèm nguyên văn
   `NotoSans-OFL.txt`); danh sách package + giấy phép (mục 2 + kiểm kê transitives);
   ảnh & audio AI (Arena.ai).
5. **Ghi công trong app** (màn hình Giới thiệu / mục "Nguồn & giấy phép"): VRI,
   SuttaCentral, tên dịch giả nếu trích bản dịch, Noto Sans, Arena.ai.
6. **Quyết rủi ro AI-output** (ảnh 49 Bit, audio TTS): chấp nhận (không độc quyền bản
   quyền) hoặc thay thế bằng sản phẩm có chuyển quyền rõ ràng.
7. **Trước khi phát hành:** cho luật sư duyệt lại bản này; kiểm tra lại điều khoản
   Arena.ai và điều kiện VRI **tại thời điểm đó** (đều có thể thay đổi).
8. Mọi thay đổi về nguồn dữ dung (thêm bản dịch, thêm số trang PTS, thêm hoạt ảnh
   Lottie…) phải cập nhật bản kiểm tra này (v2).

## 5. Phụ lục — độ tin cậy

- Điểm đã xác minh trực tiếp: giấy phép 22 package (nội dung file LICENSE trên GitHub +
  pub.dev/score); `license: null` của `tipitaka-xml`; nội dung `source_note` trong
  `assets/data/*.json`; manifest 203 clip TTS; file `NotoSans-OFL.txt`; `CREDITS.md`.
- Điểm tra cứu qua nguồn công khai (không trực tiếp làm việc với chủ thể): điều kiện
  dùng file VRI (README + issue #2152/#2139), chính sách CC0 của SuttaCentral, điều
  khoản Arena.ai, điều kiện opentipitaka.org.
- Điểm **cần xác minh** (đã đánh dấu ở bảng): điều khoản chi tiết của PTS; chủ thể quản
  quyền bản dịch HT. Thích Minh Châu; RFN của font Noto khi phát hành; giấy phép 113
  package transitives; nguồn gốc `web/icons`; điều khoản Arena.ai tại thời điểm release.
