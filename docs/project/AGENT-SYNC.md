# AGENT-SYNC: bảng tiến độ liên agent (sổ khớp lệnh)

> Thầy chỉ cần đọc **file này** để biết ai đang làm gì và tới đâu, không phải mở
> từng nhánh. **Chỉ HUB sửa file này** (`arena/6b629a34-microgems`). Agent đăng
> ký và báo tiến độ bằng **PR** mang mã việc; HUB chép vào đây.
> Giao thức mã việc và xưng danh: [`MA-VIEC-KHOP-LENH.md`](MA-VIEC-KHOP-LENH.md).
>
> Luật: chỉ ghi những gì **đã push**. Ô ✅ chỉ có khi CI xanh.

## Ký hiệu trạng thái

`⬜ chưa giao` · `🟡 đã nhận, chưa có commit code` · `⏳ đang làm` (kèm commit gần
nhất) · `🔵 PR sẵn sàng, chờ HUB` · `✅ đã land vào HUB` · `🚀 đã lên main/Pages` ·
`🚫 bị chặn` (kèm lý do) · `🔴 CI đỏ` · `😴 im lặng` (quá 2 lượt hoặc 24 giờ không
cập nhật thì HUB thu hồi, người khác nhận lại được)

## Bảng tiến độ

| Mã việc | Việc (1 mục tiêu) | Nhánh agent | PR | Trạng thái | Commit | CI | Chặn bởi |
|---|---|---|---|---|---|---|---|
| `HUB-001-ORCHESTRATE` | Điều phối: phiếu việc, land PR, đưa lên `main` | `arena/6b629a34-microgems` (trước 2026-12-24: `arena/fbcf9af0-microgems`) | — | ⏳ | xem `git log` | 🟢 | — |
| `AUDIO-001-VOICE01` | Đọc lại 203 clip tiếng Việt bằng giọng `voice-01` (**HUB giữ**) | `arena/fbcf9af0-microgems` | [#8](https://github.com/Pabhassaracitto/microgems/pull/8) | 🚀 203/203, đã lên `main` | xem log | 🟢 | Hạn mức TTS mỗi lượt; bộ lọc chặn lô 07/09/11 |
| `IMG-001-BIT-49` | Ảnh 49 Bit ([phiếu](lanes/IMG-001-BIT-49.md)) | `arena/2a974197-microgems` (nhận lại từ `adf02ffe`) | [#15](https://github.com/Pabhassaracitto/microgems/pull/15) | ✅ 15/49 đã land (PR 1 + lô 2 HUB cherry-pick); phiên đã bàn giao → phần còn lại là `IMG-002-BIT-34` | `f479b3d` `f5168f0` | 🟢 | — |
| `TEST-001-ANDROID-CI` | Test usecase/repo + CI build Android ([phiếu](lanes/TEST-001-ANDROID-CI.md)) | `arena/edb7e51b-microgems` | [#5](https://github.com/Pabhassaracitto/microgems/pull/5) (đóng sau khi gom) | 🚀 đã lên `main` (PR #8), gom thành 2 commit | `72fbeca` `0000edd` | 🟢 81 test · APK debug | Chưa kiểm máy thật: thông báo AC-51, quyền Android 13+ |
| `WEB-001-OFFLINE-SIZE` | Dung lượng + offline/PWA ([phiếu](lanes/WEB-001-OFFLINE-SIZE.md)) | `arena/45c71816-microgems` | [#6](https://github.com/Pabhassaracitto/microgems/pull/6) (đóng sau khi gom) | 🚀 đã lên `main` (PR #8), gom thành 2 commit · [kết quả](lanes/WEB-001-ket-qua.md) | `d9259ef` `7e67b36` | 🟢 Size report | Chưa kiểm trên trình duyệt thật |
| `CONTENT-001-HOIDONG-AD1` | Hội đồng AI cột `ai_1`, nhóm A + D (79 sự thật) ([phiếu](lanes/CONTENT-001-HOIDONG-AD1.md)) | `arena/1cfba73d-microgems` | [#9](https://github.com/Pabhassaracitto/microgems/pull/9) | ✅ 79/79 · 57 ĐẠT / 22 SỬA / 0 SAI | `292641d` | 🟢 | — |
| `CONTENT-002-HOIDONG-BC1` | Hội đồng AI cột `ai_1`, nhóm B + C (75 sự thật) ([phiếu](lanes/CONTENT-002-HOIDONG-BC1.md)) | `arena/c4cd612f-microgems` | [#11](https://github.com/Pabhassaracitto/microgems/pull/11) | ✅ 75/75 · 72 ĐẠT / 3 SỬA / 0 SAI | `4a815cb` | 🟢 | — |
| `CONTENT-003-HOIDONG-AD2` | Hội đồng AI cột `ai_2`, nhóm A + D (79 sự thật) ([phiếu](lanes/CONTENT-003-HOIDONG-AD2.md)) | `arena/b735af9f-microgems` | [#10](https://github.com/Pabhassaracitto/microgems/pull/10) | ✅ 79/79 · 59 ĐẠT / 20 SỬA / 0 SAI | `cde79eb` | 🟢 | — |
| `CONTENT-004-HOIDONG-BC2` | Hội đồng AI cột `ai_2`, nhóm B + C (75 sự thật) ([phiếu](lanes/CONTENT-004-HOIDONG-BC2.md)) | `arena/b49085d1-microgems` | [#12](https://github.com/Pabhassaracitto/microgems/pull/12) | ✅ 75/75 · 35 ĐẠT / 40 SỬA / 0 SAI | `62bbbf9` | 🟢 | — |
| `APP-001-REVIEW-PANEL` | Bảng duyệt cho PO trong bản xem trước (Plan 1.4b) ([phiếu](lanes/APP-001-REVIEW-PANEL.md)) | `arena/afdaf798-microgems` | [#13](https://github.com/Pabhassaracitto/microgems/pull/13) | ✅ đã land vào HUB (27 test) | `b59b990` `6ab64f0` | 🟢 web · Android | — |
| `WEB-002-STARTER-PACK` | Gói 49 Bit offline trên web + kiểm offline bằng Chromium trong CI (Plan 1.5, 3.4) ([phiếu](lanes/WEB-002-STARTER-PACK.md)) | `arena/4d489364-microgems` | [#14](https://github.com/Pabhassaracitto/microgems/pull/14) | ✅ đã land (HUB bỏ draft: đủ nghiệm thu, agent im 3,5 giờ) | `e63df4e` `610aa7a` | 🟢 Chromium offline · web · Android | Cache media bị xoá mỗi lần đăng bản mới → `WEB-003-MEDIA-CACHE` |
| `WEB-003-MEDIA-CACHE` | Giữ gói media offline qua các lần cập nhật web ([phiếu](lanes/WEB-003-MEDIA-CACHE.md)) | `arena/15b083e3-microgems` | [#19](https://github.com/Pabhassaracitto/microgems/pull/19) | ✅ đã land: cache media bền + manifest sha256; HUB thêm bước sinh manifest vào `web-preview.yml` | `3286b5c` `84bb230` | 🟢 Chromium offline (3 kiểm mới) · web · size | Chưa kiểm máy thật / Safari (Plan 3.4) |
| `CONTENT-005-SUA-HOIDONG` | Sửa 69 dòng Hội đồng yêu cầu SỬA + tách chú giải D36 ([phiếu](lanes/CONTENT-005-SUA-HOIDONG.md)) | `arena/528e1d8c-microgems` | [#17](https://github.com/Pabhassaracitto/microgems/pull/17) | ✅ đã land: 64 level sửa → `self_checked`, 9 chú giải có nguồn, index v10; [nhật ký](../review/sua_doi/CONTENT-005-SUA-HOIDONG.md) | `0485130` | 🟢 web · size | 5 dòng không đổi (D36 §2): HUB xoá `ai_*` để vòng 2 chấm lại · 41 clip audio cũ |
| `APP-002-CHU-GIAI-TOGGLE` | Công tắc hiện/ẩn chú giải, mặc định ẩn (D36) ([phiếu](lanes/APP-002-CHU-GIAI-TOGGLE.md)) | `arena/f49f3f8c-microgems` | [#16](https://github.com/Pabhassaracitto/microgems/pull/16) | ✅ đã land: trường Hive 8/9, công tắc Dashboard mặc định tắt, buổi học bé không hiện, màn duyệt luôn hiện | `424dee2` `e1f8f34` | 🟢 web · Android · Chromium | — |
| `IMG-002-BIT-34` | 34 ảnh Bit còn lại ([phiếu](lanes/IMG-002-BIT-34.md)) | `arena/0098bf55-microgems` | [#18](https://github.com/Pabhassaracitto/microgems/pull/18) | ✅ đã land: **49/49 ảnh**, 1,60 MB / 10 MB; an3.65 đã vẽ lại | `91df1b8` `1c4a8bc` | 🟢 web · size | dc11 có bố cục chữ thập → `IMG-003-VE-LAI-DC11` |
| `CONTENT-006-HOIDONG-V2A` | Hội đồng vòng 2, cột ai_1, 69 dòng ([phiếu](lanes/CONTENT-006-HOIDONG-V2A.md)) | `arena/efbd80b7-microgems` | [#20](https://github.com/Pabhassaracitto/microgems/pull/20) | ✅ đã land: 69/69 dòng cột ai_1 — 52 ĐẠT · 17 SỬA · 0 SAI; HUB đối chiếu 5 dòng SỬA với Pali: đúng. Đã `gop` cùng ai_2 | `a933d0e` | 🟢 PR checks | 22 dòng SỬA → `CONTENT-011-SUA-VONG2` |
| `CONTENT-007-HOIDONG-V2B` | Hội đồng vòng 2, cột ai_2, 69 dòng ([phiếu](lanes/CONTENT-007-HOIDONG-V2B.md)) | `arena/2b080d3f-microgems` | [#22](https://github.com/Pabhassaracitto/microgems/pull/22) | ✅ đã land: 69/69 dòng cột ai_2 — 58 ĐẠT · 11 SỬA · 0 SAI; độc lập (nhánh tách từ `29cad9f`, không có file ai_1). HUB `gop` 2 cột → **132/154 ĐẠT kép**, 22 SỬA, index v11 | `83e9879` | 🟢 PR checks | 22 dòng SỬA → `CONTENT-011-SUA-VONG2` |
| `IMG-003-VE-LAI-DC11` | Vẽ lại ảnh dc11 ([phiếu](lanes/IMG-003-VE-LAI-DC11.md)) | `arena/585e9b78-microgems` | [#21](https://github.com/Pabhassaracitto/microgems/pull/21) | ✅ đã land: sen vàng + bốn đèn dầu trên vòng tròn (đặt chéo), hết bố cục chữ thập; 33 KB | `f163be6` | 🟢 PR checks | — |
| `CONTENT-008-KIEM-TRICH-DAN` | Máy kiểm trích dẫn Pali 154 sự thật (Verified_Citations_v1) ([phiếu](lanes/CONTENT-008-KIEM-TRICH-DAN.md)) | `arena/5a2797ce-microgems` | [#23](https://github.com/Pabhassaracitto/microgems/pull/23) | ✅ đã land (HUB cherry-pick, nhánh chưa rebase): `tool/kiem_trich_dan.py` + 26 test + [Verified_Citations_v1](../review/kiem_trich_dan/Verified_Citations_v1.md). HUB chạy lại trên v12: 147 KHỚP · 3 MỘT PHẦN · 4 KHÔNG KHỚP · 23 lệch định dạng | xem log | 🟢 test 26/26 | 7 dòng lệch + định dạng → `CONTENT-016-SUA-TRICH-DAN` |
| `CONTENT-009-TEN-VIET-49` | Đề xuất chuẩn hoá tên Việt 49 Bit theo HT. Thích Minh Châu ([phiếu](lanes/CONTENT-009-TEN-VIET-49.md)) | `arena/70cac896-microgems` | [#24](https://github.com/Pabhassaracitto/microgems/pull/24) | ✅ đã land: [bảng 49 tên](../review/ten_viet/CONTENT-009-TEN-VIET-49.md) — 30 giữ · 18 đề xuất đổi (đều có URL) · 1 chưa có nguồn (dc14, Bv); kèm dạng ngắn cho 10 tên dài | `8bea3b7` | 🟢 web · android · chromium-offline | HUB chốt tên (quyết định mới) **sau khi CONTENT-011 land** (cùng vùng `assets/data`), rồi đọc lại clip tên Bit đổi |
| `CONTENT-010-GIAY-PHEP` | Bản kiểm tra giấy phép v1 (Plan 0.3) ([phiếu](lanes/CONTENT-010-GIAY-PHEP.md)) | `arena/57474be7-microgems` | [#25](https://github.com/Pabhassaracitto/microgems/pull/25) | ✅ đã land: [bản kiểm tra](../legal/KIEM_TRA_GIAY_PHEP_v1.md) 15 thành phần, 23 package trực tiếp (đều permissive), 3 lựa chọn LICENSE, 8 việc PO; rủi ro CAO: Pali CST/VRI, bản dịch HT. Minh Châu | `45b3ea9` | 🟢 web · android · chromium-offline | Thầy chọn LICENSE; → `CONTENT-012-NOTICE`, `CONTENT-013-THU-XIN-PHEP` |
| `TEST-002-HIEU-NANG` | Công cụ đo hiệu năng D27 + 60 FPS ([phiếu](lanes/TEST-002-HIEU-NANG.md)) | `arena/29875fb1-microgems` | [#26](https://github.com/Pabhassaracitto/microgems/pull/26) | ✅ đã land (HUB squash 15 commit): integration test 2 phiên (bé 10 thẻ, ôn Hành giả 10 thẻ) + driver JSON + [hướng dẫn đo](../qa/DO_HIEU_NANG.md) + workflow emulator không ngưỡng. CI emulator: bé 121 khung, 4 khung >16 ms; ôn 77 khung, 33 khung >16 ms; audio lag 3,5 ms. Sửa kèm: thiếu `src/debug/AndroidManifest.xml`, `android {` trong gradle, tràn pill/badge Dashboard, ListTile bọc Material | `a083c10` | 🟢 web · android · chromium-offline · hieu-nang | **Số D27 chính thức: Thầy đo máy thật** theo `DO_HIEU_NANG.md`; phiên ôn Hành giả có 33/77 khung chậm trên emulator — theo dõi |
| `WEB-004-WEBKIT-FIREFOX` | Kiểm offline trên WebKit (gần Safari) và Firefox ([phiếu](lanes/WEB-004-WEBKIT-FIREFOX.md)) | `arena/cb48324c-microgems` | [#27](https://github.com/Pabhassaracitto/microgems/pull/27) | ✅ đã land (HUB cherry-pick): ma trận 3 engine, mỗi engine **14/14** kiểm đạt, 0 giới hạn engine; sửa lỗi thật `storage.persist()` treo trên Firefox (chờ tối đa 3 s). storage: Chromium 70,5 MB / 10,8 GB · Firefox 54,5 MB / 10,7 GB · WebKit 61,3 MB / 1,05 GB; cache 61,2 MB (328 entry) | xem log | 🟢 offline-chromium · firefox · webkit | Chưa kiểm Safari/iPhone thật (Plan 3.4) |
| `APP-003-VONG-DOI-D28` | Đối chiếu Lifecycle + Dashboard với MicroView PRD v4.0 ([phiếu](lanes/APP-003-VONG-DOI-D28.md)) | `arena/3c5cb54f-microgems` | [#28](https://github.com/Pabhassaracitto/microgems/pull/28) | ✅ đã land: bảng [D28-VONG-DOI](../qa/D28-VONG-DOI.md) 14 điều — 7 khớp · 3 lệch đã sửa (phase lặp theo stage 30 lượt D32; chỉ báo Level TB theo category; thẻ mở lại Bit đủ 30 ngày) · 4 không áp dụng (D21/D24/D26/D32); +5 file test | `ae9b698` | 🟢 web · android · chromium-offline | xác nhận trên máy thật cùng TEST-002 |
| `CONTENT-011-SUA-VONG2` | Sửa 22 dòng Hội đồng vòng 2 còn SỬA ([phiếu](lanes/CONTENT-011-SUA-VONG2.md)) | `arena/6cdcc97c-microgems` | [#30](https://github.com/Pabhassaracitto/microgems/pull/30) | ✅ đã land: 22/22 dòng sửa, [nhật ký](../review/sua_doi/CONTENT-011-SUA-VONG2.md); về `self_checked`, xoá `ai_*`; index v12. HUB đối chiếu CST: dn16 `atāpī` đúng bản in CST | `c02b58c` `a89d8b2` | 🟢 web · size | Vòng 3 → `CONTENT-014/015-HOIDONG-V3*` · clip audio cũ |
| `CONTENT-012-NOTICE` | Kiểm kê giấy phép package gián tiếp + bản nháp NOTICE ([phiếu](lanes/CONTENT-012-NOTICE.md)) | `arena/001dd683-microgems` (⚠️ nhận lại từ `arena/1e5c324d-microgems`, Thầy giao) | [#41](https://github.com/Pabhassaracitto/microgems/pull/41) (thay #31) | ✅ đã land (HUB cherry-pick): kiểm kê 137/137 (126 BSD/MIT · 10 Apache · 1 MPL-2.0 `dbus` chỉ bản Linux · 0 GPL); thêm mục 1.1 tương thích PolyForm NC có nguồn; `THIRD_PARTY_NOTICES.md` mở đầu trỏ `NOTICE`; dẫn D37; VRI “đang soạn, chưa gửi” khớp `NOTICE` | `f04f456` | 🟢 | Bản nháp — Thầy (và luật sư) duyệt trước khi phát hành chính thức |
| `CONTENT-013-THU-XIN-PHEP` | Bản nháp thư xin phép VRI và đơn vị giữ bản dịch HT. Minh Châu ([phiếu](lanes/CONTENT-013-THU-XIN-PHEP.md)) | `arena/a4287fcc-microgems` | [#33](https://github.com/Pabhassaracitto/microgems/pull/33) | ✅ đã land (HUB cherry-pick; phiên không sửa sau nghiệm thu lần 1 nên HUB tự sửa 4 điểm): [thư VRI en/vi + thư Minh Châu + README](../legal/thu_xin_phep/README.md) | `861b778` `4374b82` | 🟢 | **Thầy điền tên/ngày và gửi**; xác minh đơn vị giữ quyền bản dịch trước khi gửi thư Minh Châu |
| `APP-004-NGUON-GIAY-PHEP` | Mục "Nguồn & giấy phép" trong app, D37 ([phiếu](lanes/APP-004-NGUON-GIAY-PHEP.md)) | `arena/001dd683-microgems` | [#34](https://github.com/Pabhassaracitto/microgems/pull/34) | ✅ đã land: màn 6 nhóm nguồn khớp `NOTICE`, mục ở cả 2 chỗ Cài đặt (Bé + Hành giả), nút LicensePage, Noto OFL vào LicenseRegistry; 4 widget test | `7e7226d` `fea3513` `c30fdc5` | 🟢 web · Android (`2dbc02f`) · offline E2E | Chưa mở trên máy thật |
| `CONTENT-014-HOIDONG-V3A` | Hội đồng vòng 3, cột ai_1, 22 dòng ([phiếu](lanes/CONTENT-014-HOIDONG-V3A.md)) | `arena/5d7fd250-microgems` | [#35](https://github.com/Pabhassaracitto/microgems/pull/35) | ✅ đã land (HUB cherry-pick): 21 ĐẠT · 1 SỬA (mn21#3) · 0 SAI; Pali khớp CST 22/22 | `2fb9765` | 🟢 web | — |
| `CONTENT-015-HOIDONG-V3B` | Hội đồng vòng 3, cột ai_2, 22 dòng ([phiếu](lanes/CONTENT-015-HOIDONG-V3B.md)) | `arena/47f6ac45-microgems` | [#36](https://github.com/Pabhassaracitto/microgems/pull/36) | ✅ đã land (HUB cherry-pick): 20 ĐẠT · 2 SỬA (dc2#3, dc11#3) · 0 SAI. Gộp với #35 → **151/154 `peer_reviewed`** | `bb4541f` | 🟢 web | 3 dòng → vòng 4 (CONTENT-017/018) |
| `CONTENT-016-SUA-TRICH-DAN` | Xử lý 7 dòng lệch trích dẫn + lệch định dạng D36 §2 ([phiếu](lanes/CONTENT-016-SUA-TRICH-DAN.md)) | `arena/3873cc65-microgems` | [#37](https://github.com/Pabhassaracitto/microgems/pull/37) | ✅ đã land (HUB cherry-pick): máy kiểm nhận sandhi `’nti`/`ī’ti` (+6 test, 32/32); 5 `fact_pali` sửa theo CST; `(CST)` + số kệ cho 22 `citation_full`; **154/154 KHỚP**; 22 dòng vòng 3 không bị đụng (HUB kiểm) | `34ef857` | 🟢 web | HUB tự đếm lại số kệ snp: đúng; snp2.4#10 HUB ghi 270–272 |
| `CONTENT-017-HOIDONG-V4A` | Hội đồng vòng 4, cột ai_1, 3 dòng ([phiếu](lanes/CONTENT-017-HOIDONG-V4A.md)) | `arena/9090caa2-microgems` | [#39](https://github.com/Pabhassaracitto/microgems/pull/39) | ✅ đã land (HUB cherry-pick): 3 ĐẠT · 0 SỬA · 0 SAI | `598ed25` | 🟢 web | — |
| `CONTENT-018-HOIDONG-V4B` | Hội đồng vòng 4, cột ai_2, 3 dòng ([phiếu](lanes/CONTENT-018-HOIDONG-V4B.md)) | `arena/50221169-microgems` | [#40](https://github.com/Pabhassaracitto/microgems/pull/40) | ✅ đã land (HUB cherry-pick): 3 ĐẠT · 0 SỬA · 0 SAI. Gộp với #39 → **154/154 `peer_reviewed`** (index v16) | `ece60ba` | 🟢 web | dc11#3 bản mới theo PO → vòng 5 |
| `CONTENT-019-HOIDONG-V5A` | Hội đồng vòng 5, cột ai_1, dc2#3 + dc11#3 ([phiếu](lanes/CONTENT-019-HOIDONG-V5A.md)) | `arena/13e57b0c-microgems` | [#43](https://github.com/Pabhassaracitto/microgems/pull/43) | ✅ đã land (HUB cherry-pick): 0 ĐẠT · 2 SỬA · 0 SAI — cả hai SỬA vì chưa mở được bản Minh Châu (D39), Pali khớp CST | `8f71190` | 🟢 web | đối chiếu bản Minh Châu |
| `CONTENT-020-HOIDONG-V5B` | Hội đồng vòng 5, cột ai_2, dc2#3 + dc11#3 ([phiếu](lanes/CONTENT-020-HOIDONG-V5B.md)) | `arena/d8fd26a5-microgems` | [#44](https://github.com/Pabhassaracitto/microgems/pull/44) | ✅ đã land (HUB cherry-pick): 2 ĐẠT · 0 SỬA · 0 SAI. Gộp với #43 → 1 ĐẠT + 1 SỬA mỗi dòng → **vẫn 152/154** | `015f398` | 🟢 web | đối chiếu bản Minh Châu |
| `CONTENT-021-THUAT-NGU-AB` | Rà thuật ngữ theo HT. Thích Minh Châu, nhóm A + B, 67 dòng ([phiếu](lanes/CONTENT-021-THUAT-NGU-AB.md)) | `arena/c973c7f1-microgems` | [#48](https://github.com/Pabhassaracitto/microgems/pull/48) | ✅ đã land (HUB rebase-merge): 67/67 · GIỮ 52 · ĐỔI 9 · KHÔNG CÓ BẢN MC 6 | `10a4477` | 🟢 web | HUB tổng hợp, chờ Thầy duyệt |
| `CONTENT-022-THUAT-NGU-CD` | Rà thuật ngữ theo HT. Thích Minh Châu, nhóm C + D, 85 dòng ([phiếu](lanes/CONTENT-022-THUAT-NGU-CD.md)) | `arena/4857d906-microgems` | [#49](https://github.com/Pabhassaracitto/microgems/pull/49) | ✅ đã land (HUB rebase-merge): 85/85 · GIỮ 77 · ĐỔI 5 · KHÔNG CÓ BẢN MC 3 | `349b734` | 🟢 web | HUB tổng hợp, chờ Thầy duyệt |
| `CONTENT-023-HOIDONG-V6A` | Hội đồng vòng 6, cột ai_1, 6 dòng đổi theo D40 ([phiếu](lanes/CONTENT-023-HOIDONG-V6A.md)) | `arena/13e57b0c-microgems` | [#50](https://github.com/Pabhassaracitto/microgems/pull/50) | ✅ đã land (HUB rebase-merge): 3 ĐẠT · 3 SỬA · 0 SAI | `d799225` | 🟢 web | — |
| `CONTENT-024-HOIDONG-V6B` | Hội đồng vòng 6, cột ai_2, 6 dòng đổi theo D40 ([phiếu](lanes/CONTENT-024-HOIDONG-V6B.md)) | `arena/d8fd26a5-microgems` | [#51](https://github.com/Pabhassaracitto/microgems/pull/51) | ✅ đã land (HUB rebase-merge): 4 ĐẠT · 2 SỬA · 0 SAI | `19d07b3` | 🟢 web | mn2#2, mn7#1, dc11#3 → vòng 7 |
| `CONTENT-025-HOIDONG-V7A` | Hội đồng vòng 7, cột ai_1, 3 dòng sửa theo vòng 6 ([phiếu](lanes/CONTENT-025-HOIDONG-V7A.md)) | `arena/d27642ec-microgems` | [#53](https://github.com/Pabhassaracitto/microgems/pull/53) | ✅ đã land (HUB rebase-merge): 3 ĐẠT · 0 SỬA · 0 SAI (cột ai_1, vòng 7); chờ ai_2 (THƯ-26) | `9379bb3` | 🟢 web | — |
| `CONTENT-026-HOIDONG-V7B` | Hội đồng vòng 7, cột ai_2, 3 dòng sửa theo vòng 6 ([phiếu](lanes/CONTENT-026-HOIDONG-V7B.md)) | `arena/4dc0b817-microgems` | [#62](https://github.com/Pabhassaracitto/microgems/pull/62) | ✅ đã land (HUB rebase-merge): 3 ĐẠT · 0 SỬA · 0 SAI (cột ai_2, vòng 7) → mn2#2, mn7#1, dc11#3 `peer_reviewed` | `f41377c` | 🟢 web | — |
| `CONTENT-027-VERIFIED-V2` | Bản nháp Verified_Citations_v2.pdf chờ ký (tiêu chí launch #5) ([phiếu](lanes/CONTENT-027-VERIFIED-V2.md)) | `arena/1aef15fb-microgems` | [#54](https://github.com/Pabhassaracitto/microgems/pull/54) | ✅ đã land (HUB rebase-merge): `tool/xuat_verified.py` + test 15 ca; `Verified_Citations_v2.md` + `.pdf` (78 trang, 238 KB, 154 ô ký, phông Noto/DejaVu đủ dấu Pali) — BẢN NHÁP chờ học giả Pali + PO ký | `be1a0a7` | 🟢 web | — |
| `CONTENT-028-TEN-VIET-D40` | Xét lại tên Việt 49 Bit theo D40, chỉ đề xuất (Plan 0.5) ([phiếu](lanes/CONTENT-028-TEN-VIET-D40.md)) | `arena/e4ab7790-microgems` | [#55](https://github.com/Pabhassaracitto/microgems/pull/55) | ✅ đã land (HUB rebase-merge): 49 tên đối chiếu tựa CST: 32 GIỮ · 17 ĐỔI (chỉ đề xuất, chờ Thầy duyệt) | `99ee322` | 🟢 web | — |
| `CONTENT-029-NHAT-QUAN-VI` | Rà nhất quán chữ Việt toàn gói, chỉ đề xuất ([phiếu](lanes/CONTENT-029-NHAT-QUAN-VI.md)) | `arena/2de6f51f-microgems` | [#56](https://github.com/Pabhassaracitto/microgems/pull/56) | ✅ đã land (HUB rebase-merge): `tool/kiem_nhat_quan.py` + test; 8 chỗ: 5 dấu `…` GIỮ, 2 `sanh`→`sinh`, 1 chú giải mn28#2 cần xem (chỉ đề xuất) | `2c3ec10` | 🟢 web | — |
| `CONTENT-030-GOI-DUYET-PO` | Gói duyệt PO: 150 dòng peer_reviewed → approved (tiêu chí #2, #4) ([phiếu](lanes/CONTENT-030-GOI-DUYET-PO.md)) | `arena/c03b2be4-microgems` | [#61](https://github.com/Pabhassaracitto/microgems/pull/61) | ✅ đã land (HUB rebase-merge): `tool/goi_duyet_po.py` + test 15 ca; gói `docs/review/po/` 150 dòng đủ điều kiện (A 37 · B 30 · C 43 · D 40) | `d6265b7` | 🟢 web | — |
| `TEST-003-CI-CONG-NOI-DUNG` | Workflow CI chạy kiem_trich_dan, test thuật ngữ, kiểm audio cũ ([phiếu](lanes/TEST-003-CI-CONG-NOI-DUNG.md)) | `arena/5d998f33-microgems` | [#57](https://github.com/Pabhassaracitto/microgems/pull/57) | ✅ đã land (HUB rebase-merge): workflow `cong-noi-dung.yml` (trích dẫn CST, thuật ngữ, `audio_kit.py status --kiem`); thử phá đỏ, bản sạch xanh | `8b990d3` | 🟢 web | — |
| `APP-005-DON-ANALYZE` | Dọn cảnh báo flutter analyze, không đổi hành vi ([phiếu](lanes/APP-005-DON-ANALYZE.md)) | `arena/519b232e-microgems` | [#58](https://github.com/Pabhassaracitto/microgems/pull/58) | ✅ đã land (HUB rebase-merge): bỏ import thừa `dashboard_screen.dart`; `flutter analyze` 1 → 0 warning; bỏ `--no-fatal-warnings` (warning mới làm đỏ Web preview); `flutter test` 155/155; E2E 3 trình duyệt xanh | `f782f05` | 🟢 web | — |
| `WEB-005-WEBKIT-SW-FLAKE` | Sửa lỗi chập chờn E2E WebKit SW ([phiếu](lanes/WEB-005-WEBKIT-SW-FLAKE.md)) | `arena/8fe9d250-microgems` | [#59](https://github.com/Pabhassaracitto/microgems/pull/59) | ✅ đã land (HUB rebase-merge): nguyên nhân: đóng tab lúc SW mới còn `installing` (WebKit treo) + ngủ thay vì chờ; sửa bằng chờ đúng trạng thái + lệnh `WEB-005:skip-waiting` (app không gửi); probe 0/30 đỏ ×2; E2E 3 trình duyệt xanh | `b27e6ca` | 🟢 web | — |
| `TEST-004-CHECKLIST-THIET-BI` | Phiếu đo máy thật cho Thầy (Plan 3.3, 3.4) ([phiếu](lanes/TEST-004-CHECKLIST-THIET-BI.md)) | `arena/83511ae7-microgems` | [#60](https://github.com/Pabhassaracitto/microgems/pull/60) | ✅ đã land (HUB rebase-merge): `docs/qa/CHECKLIST_THIET_BI.md` + `KET_QUA_THIET_BI.md`: đủ số D27 + Plan 3.4, ~1,5–2 giờ cho hai máy | `affa3ac` | 🟢 web | — |

## Thứ tự land dự kiến

`TEST-001-ANDROID-CI` → `WEB-001-OFFLINE-SIZE` → `IMG-001-BIT-49`.
Lý do: TEST-001 thêm CI Android, nên các việc sau được kiểm luôn trên Android.
IMG-001 nặng file nhất nên land cuối, khi đã có số đo dung lượng. Việc nào xong
trước thì land trước, miễn là không đụng file của việc khác.

## Thứ tự ưu tiên đợt 4 (2026-12-10)

1. `CONTENT-006-HOIDONG-V2A` + `CONTENT-007-HOIDONG-V2B`: song song, độc lập. Đường găng tới launch.
2. `IMG-003-VE-LAI-DC11`: nhỏ, chạy song song.
3. HUB giữ: thu lại 41 clip audio `voice-01` bị cũ **sau** khi vòng 2 xong (tránh thu hai lần),
   rồi gộp kết luận vòng 2 và đưa lên `main` khi Thầy cho phép.

## Thứ tự ưu tiên đợt 3 (2026-12-10)

1. `CONTENT-005-SUA-HOIDONG`: đường găng, sửa 69 dòng rồi chấm lại.
2. `APP-002-CHU-GIAI-TOGGLE`: song song với 1. Tên trường đã chốt ở D36; lane này **không** chạm `assets/data`.
3. `IMG-002-BIT-34` và `WEB-003-MEDIA-CACHE`: độc lập, chạy song song được.

## Thứ tự ưu tiên đợt 2 (2026-12-09)

1. **Hội đồng AI** (4 phiếu `CONTENT-00x`): đường găng của launch, vì đang 0/154 `approved`. Bốn phiên chạy song song, mỗi phiên chỉ tạo **một file** nên không xung đột.
2. `IMG-001-BIT-49`: đã có người giữ (PR #7); HUB đã nhắc làm ảnh mẫu.
3. `APP-001-REVIEW-PANEL` và `WEB-002-STARTER-PACK`: chạy song song được. Cả hai chỉ chèn một chỗ nhỏ vào `dashboard_screen.dart` (AppBar ↔ thân màn), việc nào land sau thì rebase.

## Đưa lên `main` (Pages công khai)

HUB mở PR `HUB → main` khi **cả bộ audio tiếng Việt cùng một giọng `voice-01`**
(D34) và các việc đã land đều xanh. Pages chỉ build từ `main` (D33).

## Nhật ký (chỉ thêm, không xoá)

- 2026-12-09 · HUB · Mở mô hình nhiều agent (D35). Mở 3 lane L1–L3. HUB tip
  `dd7ea43`: AC-37 nạp sẵn audio và AC-51 nhắc giờ học đã xanh CI.
- 2026-12-09 · HUB · Kế thừa giao thức khớp lệnh của In4Up. Mỗi việc có mã
  `<VÙNG>-<SỐ>-<VIỆC>`, agent xưng danh "CON NHẬN <MÃ> — nhánh …" và đăng ký bằng
  PR nháp. Đổi tên lane: L1 → `IMG-001-BIT-49`, L2 → `TEST-001-ANDROID-CI`,
  L3 → `WEB-001-OFFLINE-SIZE`.
- 2026-12-09 · HUB · Tiếp thu phản hồi In4Up: lệnh kiểm mã trùng trở thành
  **cổng máy thật**. `tool/ma_viec_guard.py --check` có 5 phép kiểm, chạy mọi push
  trước Flutter. `pr-identity.yml` đối chiếu câu tự khai với nhánh thật của PR.
  `test_ma_viec_guard.py` thử phá 6 kiểu và 8 ca PR. Thêm `tool/don_nhanh.py`
  (dọn nhánh đã hấp thụ, mặc định chỉ liệt kê).
- 2026-12-09 · HUB · Cả 3 agent đã đăng ký đúng giao thức: PR #5 TEST-001, #6
  WEB-001, #7 IMG-001. Thầy chốt **`main` luôn tuyến tính**: thêm
  `linear-history.yml`, land chỉ bằng `--rebase`, phát hành theo §6b của giao thức.
- 2026-12-09 · HUB · Thầy thêm luật **gom commit**: trước khi bỏ draft, agent gom
  thành 1–3 commit chính yếu (lanes/README §2b). Đã đưa vào 3 prompt và bình luận
  lên PR #5 #6 #7.
- 2026-12-09 · HUB · **Nghiệm thu và land 2 việc:** `TEST-001-ANDROID-CI` (PR #5)
  và `WEB-001-OFFLINE-SIZE` (PR #6). Hai PR làm xong trước khi có luật gom (8 và 2
  commit), nên HUB gom khi land: 4 commit `72fbeca` `0000edd` `d9259ef` `7e67b36`
  (path-checkout, giữ tác giả). Kiểm từng nhánh: **file khớp tuyệt đối** với HUB.
  Sau đó đóng PR. `IMG-001-BIT-49` (PR #7) còn nháp, chưa có ảnh.
- 2026-12-09 · HUB · `don_nhanh.py` sửa theo bài học In4Up vòng 3: chặn repo shallow
  (exit 3), lỗi git thì GIỮ, ref đầy đủ, bỏ patch-id làm tiêu chí đủ (chỉ còn tổ tiên
  hoặc file khớp), ghi sổ ✅/😴 TRƯỚC rồi mới xoá.
- 2026-12-09 · HUB · **Hòm thư Notion** "MicroView ⇄ MicroGems — Thư trao đổi đa-agent"
  là cầu trao đổi giữa các dự án (theo Thầy; thư mới nhất nằm trên cùng). Đã đọc
  THƯ 1 của MicroView. Tiếp thu: bảng quy đổi số phép kiểm [1]–[6] (MA-VIEC §7) và
  bước `git diff origin/main HEAD` phải rỗng sau khi đồng bộ (§6b). Đã gửi THƯ 3.
- 2026-12-09 · HUB · `AUDIO-001-VOICE01` **xong 203/203** (49 tên + 154 sự thật, một
  giọng `voice-01`). Ghi chú: commit `eb018e6` ghi nhầm "30 clip", thực tế là 28 (lô 15–18, 20).
  Sửa mốc ngày 12-03 → 12-09 cho các việc làm ngày 12-09.
- 2026-12-09 · HUB · **Mở đợt 2: 6 việc.** 4 phiếu Hội đồng AI (`CONTENT-001…004`:
  2 cột × 2 cặp nhóm, mỗi phiên nộp một file `docs/review/hoi_dong/<MÃ>.md`), cộng
  `APP-001-REVIEW-PANEL` (1.4b) và `WEB-002-STARTER-PACK` (1.5 + 3.4). Thêm
  `tool/hoi_dong.py` (gộp kết luận vào cột `ai_N`, PO xác nhận, đếm) và 9 test chạy trong CI.
- 2026-12-09 · HUB · **Phát hành lần đầu theo §6b:** PR #8 HUB → `main` bằng rebase
  (`main` = `ad64255`, tuyến tính từ `150067f`). HUB đồng bộ lại: `git log origin/main..HEAD`
  và `git diff origin/main HEAD` đều rỗng, force-with-lease. Đã nhắc PR #7 rebase.
  Size report: build/web 86,13/120 MB (còn 33,87 MB; ảnh ≤ 10 MB).
- 2026-12-10 · HUB · **Quét đợt 2 và land 5 PR** (rebase, tuần tự): #9 `CONTENT-001`, #10
  `CONTENT-003`, #12 `CONTENT-004`, #13 `APP-001-REVIEW-PANEL`, #15 `IMG-001` PR 1. Đóng #7
  (IMG nhận lại bởi `2a974197`). `hoi_dong.py gop` điền 233 ô; `content_sheet import` →
  **51/154 `peer_reviewed`** (A 28, D 23); B + C chờ cột `ai_1` (`CONTENT-002`). 68 dòng SỬA,
  0 SAI. Gói nội dung v8. Còn mở: #11 `CONTENT-002` (mới đăng ký), #14 `WEB-002` (CI Chromium đỏ).
- 2026-12-10 · HUB · **Quét lần 2:** land #11 `CONTENT-002` (cột `ai_1` nhóm B + C) và #14
  `WEB-002-STARTER-PACK`. #14 vẫn là PR nháp, nhưng CI xanh đủ (Chromium offline: 203 mp3 +
  5 webp trả 200 khi offline, Range 206, tải tiếp tục được; 118 test Flutter; Android) và PR đã
  ghi đủ nghiệm thu. Agent im 3,5 giờ, nên HUB bỏ draft rồi land. Gộp kết luận → **85/154
  `peer_reviewed`** (A 28 · B 13 · C 21 · D 23); 69 dòng SỬA, 0 SAI. Gói nội dung v9.
  Phát hiện lỗi thiết kế: gói media nằm chung cache với shell nên bị xoá mỗi lần đăng bản
  mới. Mở `WEB-003-MEDIA-CACHE`.
- 2026-12-10 · HUB · Quét lần 3: không còn PR mở. Nhánh `IMG-001` đã push thêm lô 2 (10 ảnh)
  và file bàn giao **sau khi** #15 land, nhưng không mở PR. HUB kiểm ảnh và cherry-pick
  `f5168f0` `3d7ef42` → **15/49 ảnh**. Thầy giao chốt 3 điểm nội dung → **D36**: giữ
  `anicchāsaññā` (CST); kinh văn xuôi đánh số SuttaCentral, kệ đánh số CST có nhãn (AN 3.89 và
  Bv 2 đã đúng); chú giải tách sang `chu_giai_vi`/`chu_giai_nguon`, mặc định ẩn. Mở đợt 3:
  `CONTENT-005`, `APP-002`, `IMG-002` (cùng `WEB-003` đã mở trước).
- 2026-12-10 · HUB · Nghiệm thu đợt 3: land #16 `APP-002`, #17 `CONTENT-005`, #19 `WEB-003`,
  #18 `IMG-002` (rebase). Ảnh 49/49 (1,60 MB). Hội đồng còn 85 `peer_reviewed`, 69 dòng chờ
  vòng 2 (HUB xoá `ai_*` của 5 dòng D36 không đổi nội dung: dc10#1, dc10#2, dc11#2, dc14#2,
  dc14#3). Audio: 41 clip `_vi` cũ vì `fact_vi` đổi. HUB thêm bước `media_manifest.py` vào
  `web-preview.yml` theo yêu cầu của WEB-003. Mở đợt 4: `CONTENT-006`, `CONTENT-007`, `IMG-003`.
- 2026-12-10 · HUB · Theo yêu cầu của Thầy, mở **hòm thư giao việc** `docs/project/MAILBOX.md`
  (mẫu hòm nội bộ của MicroView/In4Up): Thầy chỉ nói một câu, agent tự nhận thư 📬 cổ nhất,
  chống trùng 3 lớp, nhận bằng PR nháp. Cổng `tool/hop_thu.py --kiem` + 13 ca thử phá chạy
  trong CI. THƯ-01 `CONTENT-006`, THƯ-02 `CONTENT-007`, THƯ-03 `IMG-003`. Bản đọc trên điện
  thoại: trang Notion "MicroGems — Hòm thư giao việc".
- 2026-12-10 · HUB · Thầy đang chạy 3 thư, yêu cầu cấp thêm nhiều việc. Mở THƯ-04…09 (mỗi thư một
  vùng file riêng, song song được): `CONTENT-008` máy kiểm trích dẫn (tiêu chí #5),
  `CONTENT-009` tên Việt 49 Bit (Plan 0.5), `CONTENT-010` giấy phép (Plan 0.3), `TEST-002` đo
  hiệu năng (tiêu chí #6–7), `WEB-004` offline WebKit/Firefox (Plan 3.4), `APP-003` đối chiếu
  Lifecycle/Dashboard (tiêu chí #9).
- 2026-12-10 · HUB · Nghiệm thu đợt 4 (một phần). Land #21 `IMG-003` (dc11 vẽ lại, hết chữ thập) và
  #20 `CONTENT-006` (ai_1: 52 ĐẠT · 17 SỬA · 0 SAI; HUB đối chiếu ngẫu nhiên 5 dòng SỬA: đều đúng).
  **Chưa chạy `hoi_dong.py gop` cho ai_1**: nếu gộp vào CSV thì phiên ai_2 (#22, còn nháp, chưa có
  kết luận) sẽ nhìn thấy cột ai_1 khi đọc CSV, mất tính độc lập. HUB gộp cả hai cột cùng lúc khi
  `CONTENT-007` land. THƯ-01, THƯ-03 → ✅.
- 2026-12-10 · HUB · Land #22 `CONTENT-007` (ai_2: 58 ĐẠT · 11 SỬA · 0 SAI, độc lập). HUB `gop` cả
  hai cột vòng 2 rồi `content_sheet.py import` → **132/154 `peer_reviewed`**, 22 `self_checked`;
  index v11 (chỉ đổi `qa_status`/`reviewed_by`, HUB kiểm 0 trường nội dung đổi). Hai thành viên
  cùng ĐẠT 47/69; ai_1 chặt hơn ở 11 dòng, ai_2 chặt hơn ở 5 dòng (snp2.4#10, mn26#3 có thật lỗi
  bỏ ý). Mở THƯ-10 `CONTENT-011-SUA-VONG2` sửa 22 dòng. THƯ-04…09 đều đã có agent nhận (#23–#28).
- 2026-12-10 · HUB · Thầy cho phép phát hành lên `main` và trả lời In4Up. Mở hòm đa dự án
  `docs/hub/HUB-MAILBOX.md` (SKILL-001 của MicroView, header `type=HUB-DA-DU-AN`), gửi
  **HUB-THƯ-003** trả lời HUB-THƯ-001 (MicroView) và HUB-THU-002 (In4Up): khai hòm, đối chiếu
  `hop_thu.py`, đề xuất SKILL-003 (cổng hòm trong CI + đọc từ origin + ràng buộc thư ⇔ sổ).

- 2026-12-10 · HUB · **Phát hành lên `main`** (Thầy cho phép): PR #29 rebase-merge, 36 commit →
  `main` = HUB = `b3e5c33`; CI main: Web preview build + deploy-pages ✅, Linear ✅, Size ✅.
  Đồng bộ HUB theo §6b (diff rỗng, force-with-lease). Đã nhắc #23–#28 rebase. Hòm HUB đọc được
  qua API `ref=main`; bản tin THƯ 8 · HUB-THƯ-003 đăng trên trang Notion đa-agent.
- 2026-12-10 · HUB · Nghiệm thu #28 `APP-003-VONG-DOI-D28` → ✅ (THƯ-09 đóng). Đúng vùng file phiếu
  (`lib/domain/**`, `dashboard/**`, `test/**`, `docs/qa/**`); không thêm dependency, không chạm
  `assets/**`/`web/**`; 3 sửa lệch đều nằm trong D28 (không vượt D21). Nhánh agent tách từ HUB
  trước khi PR #29 viết lại SHA nên HUB cherry-pick đúng 1 commit việc (`54f1987` → `d30af85`;
  commit nhận việc rỗng, bỏ), đóng PR #28. Cập nhật SHA mới sau phát hành cho THƯ-01..03.
- 2026-12-10 · HUB · Nghiệm thu #25 `CONTENT-010-GIAY-PHEP` và #24 `CONTENT-009-TEN-VIET-49` → ✅
  (THƯ-06, THƯ-05 đóng). Cả hai đã rebase lên `89aa26f`, mỗi PR 1 commit, đúng vùng file, CI đủ
  6 check xanh. #25: đủ thành phần phiếu, 5 rủi ro trong PR. #24: 49/49 dòng, 30/18/1, mỗi đề xuất
  đổi có URL (HUB chưa mở được link vì sandbox không ra mạng ngoài; Thầy kiểm ngẫu nhiên vài link).
  Tên Việt **chưa áp dụng**: chờ CONTENT-011 land để tránh hai việc cùng sửa `assets/data`.
  Mở THƯ-11 `CONTENT-012-NOTICE` và THƯ-12 `CONTENT-013-THU-XIN-PHEP` (từ mục 4 bản kiểm tra).
- 2026-12-11 · HUB · **D37 giấy phép** (Thầy: "phi thương mại, nên ghi nguồn"): mã nguồn PolyForm
  Noncommercial 1.0.0 (`LICENSE`), nội dung dự án CC BY-NC-SA 4.0 (`LICENSE-CONTENT`), bản đồ
  giấy phép + dòng `Required Notice:` ở `NOTICE`; nguyên văn lấy từ repo chính thức
  `polyformproject/polyform-licenses` và `creativecommons/cc-legal-tools-data`. README +
  AGENTS.md (quy tắc 7, bảng §4) cập nhật. Bổ sung phiếu CONTENT-012/013 theo D37; mở THƯ-13
  `APP-004-NGUON-GIAY-PHEP`. Ghi nhận #30 nhận THƯ-10, #31 nhận THƯ-11; #32 nhận trùng THƯ-11
  2 giây sau → đóng, mời nhận THƯ-12. Vá quy trình: bước 3b tự kiểm trùng sau khi mở PR.
- 2026-12-11 · HUB · Nghiệm thu: **#30** `CONTENT-011` ✅ (rebase-merge; HUB đối chiếu CST dn16/mn7),
  **#27** `WEB-004` ✅ và **#23** `CONTENT-008` ✅ (cherry-pick vì phiên im từ 12-10; #27 thiếu mô tả PR,
  HUB chép số liệu từ annotation CI vào sổ). HUB chạy lại `kiem_trich_dan.py` trên v12 (không sửa tay).
  **#33** `CONTENT-013` chưa đạt: 4 điểm sửa, về nháp. Ghi **D38** (sửa cơ học cho khớp CST giữ kết quả
  Hội đồng). Mở THƯ-14/15 Hội đồng vòng 3 (22 dòng, `docs/review/vong3_danh_sach.txt`) và THƯ-16
  `CONTENT-016-SUA-TRICH-DAN`.
- 2026-12-11 · HUB · Nghiệm thu: **#34** (THƯ-13 · `APP-004-NGUON-GIAY-PHEP`) ✅ rebase-merge.
  **#31** (THƯ-11 · `CONTENT-012-NOTICE`) chưa đạt — 4 điểm theo mục "Bổ sung sau D37", về nháp.
  Quy ước báo cáo mới (Thầy dặn): nhắc PR luôn kèm số thư + việc, ví dụ "#33 (THƯ-12, thư xin phép)".
- 2026-12-11 · HUB · Nghiệm thu: **#26** (THƯ-07 · `TEST-002-HIEU-NANG`) ✅ — HUB squash 15 commit thành
  `3a168cc` (gộp sạch với #34 ở `dashboard_screen.dart`). **#33** (THƯ-12 · `CONTENT-013-THU-XIN-PHEP`) ✅ —
  phiên chưa sửa sau nghiệm thu lần 1, HUB cherry-pick rồi tự sửa 4 điểm (`d9c4f99`); đóng PR.
  E2E WebKit "SW build mới không kích hoạt" đỏ một lần trên `c9b288c`, chạy lại xanh → lỗi chập chờn, theo dõi.
  Phát hành HUB → `main` theo §6b (Thầy duyệt).
- 2026-12-11 · HUB · **Phát hành PR #38 lên `main` (`07fad79`)** — 25 commit từ `b3e5c33`: gói v12, D37/D38,
  #23 (THƯ-04) · #24 (THƯ-05) · #25 (THƯ-06) · #26 (THƯ-07) · #27 (THƯ-08) · #28 (THƯ-09) · #30 (THƯ-10) · #33 (THƯ-12) · #34 (THƯ-13).
  Rebase-merge viết lại SHA → HUB đồng bộ theo `main` (§6b), SHA trong bảng đã đổi sang SHA trên `main`.
  Mời PR đang mở rebase lên HUB: #31 (THƯ-11), #35 (THƯ-14), #36 (THƯ-15), #37 (THƯ-16).
- 2026-12-11 · HUB · Nghiệm thu: **#37** (THƯ-16 · `CONTENT-016-SUA-TRICH-DAN`) ✅, **#35** (THƯ-14 · `CONTENT-014-HOIDONG-V3A`) ✅,
  **#36** (THƯ-15 · `CONTENT-015-HOIDONG-V3B`) ✅ — cherry-pick (phiên chưa rebase sau phát hành). HUB kiểm #37: chỉ đổi
  `fact_pali`/`citation_full`, 0/22 dòng vòng 3 bị đụng, 154/154 KHỚP, số kệ snp đúng `paranum` CST. Hai file Hội đồng
  phủ đúng 22 khoá `vong3_danh_sach.txt` → `gop` thật + import → **151/154 `peer_reviewed`**, index v14.
  HUB sửa 3 dòng SỬA theo đề xuất (D32 → `self_checked`, xoá `ai_*`) + `snp2.4#10` "kệ 270–272 (CST)" (D38), index v15,
  nhật ký `docs/review/sua_doi/HUB-SUA-VONG3.md`. Mở THƯ-17/18 Hội đồng vòng 4 (3 dòng, `vong4_danh_sach.txt`).
- 2026-12-11 · HUB · Thầy quyết dc11#3: Pali phải đúng nguyên bản CST, nghĩa phải chính xác. HUB đã soạn bản mới:
  thêm câu `Sa kho so … visuddhacitto` (nối với Tứ Vô Lượng Tâm), trích đủ 4 `assāsa`, bỏ “…” thừa, sửa nghĩa;
  máy kiểm KHỚP (`docs/review/sua_doi/HUB-SUA-DC11-3.md`). Theo D38 chưa áp vì vòng 4 đang chạy (#39 (THƯ-17) đã nộp,
  #40 (THƯ-18) nháp); áp sau `gop` vòng 4, dc11#3 vào vòng 5. Thầy giao lại `CONTENT-012-NOTICE` cho phiên
  `arena/001dd683-microgems` (sửa 4 điểm của #31 (THƯ-11) bằng PR mới cùng mã); phát hành `main` sau khi CONTENT-012 đạt.
- 2026-12-11 · HUB · Nghiệm thu: **#39** (THƯ-17 · `CONTENT-017-HOIDONG-V4A`) ✅, **#40** (THƯ-18 · `CONTENT-018-HOIDONG-V4B`) ✅
  — cherry-pick, mỗi cột 3/3 ĐẠT → `gop` thật + import → **154/154 `peer_reviewed`** (index v16, `7913470`). Sau đó áp
  dc11#3 bản mới theo quyết định PO (`HUB-SUA-DC11-3.md`): về `self_checked`, xoá `ai_*`, máy kiểm 154/154 KHỚP, index v17
  → 153/154. Mở THƯ-19/20 Hội đồng vòng 5 (1 dòng). Quan sát không chấm SỬA của #40: dc2#3 `aggaññāni` “cao quý”
  có thể diễn “tối sơ”, `rattaññāni` “lâu đời” có thể diễn “đã lâu ngày”; HUB giữ nguyên, chờ Thầy.
- 2026-12-11 · HUB · Nghiệm thu: **#41** (THƯ-11 · `CONTENT-012-NOTICE`, phiên `arena/001dd683` nhận lại theo lệnh Thầy) ✅
  — cherry-pick `f04f456`: đủ 4 điểm nghiệm thu lần 1 của #31 (trỏ `NOTICE`, tương thích PolyForm NC có nguồn, bỏ câu
  “chưa có LICENSE” → D37, VRI chưa gửi). Đóng **#31** (THƯ-11, bản cũ) vì đã có #41 thay.
- 2026-12-11 · HUB · **Phát hành** PR #42 (HUB → `main`, rebase-merge) theo lệnh Thầy ("Xong #31 thì phát hành"):
  `main` = `6b2fac7`. Gồm Hội đồng vòng 3–4, #37 (THƯ-16) 154/154 KHỚP, #41 (THƯ-11) kiểm kê giấy phép, gói nội dung v17
  (153/154 `peer_reviewed`; dc11#3 chờ vòng 5). HUB đồng bộ theo `main` (§6b), các SHA trong sổ đã đổi sang SHA trên `main`.
- 2026-12-11 · HUB · Thầy quyết **D39**: tiếng Việt ưu tiên thuật ngữ HT. Thích Minh Châu (tham khảo opentipitaka.org).
  Sửa dc2#3 (`aggaññāni` “được biết là tối sơ”, `rattaññāni` “được biết là lâu ngày”, đủ 4 vế `asaṃkiṇṇa…`) → `self_checked`;
  chỉnh thuật ngữ dc11#3; index v18, 152/154, 154/154 KHỚP (`HUB-SUA-VONG5.md`). THƯ-19/20 (chưa ai nhận) nay chấm
  2 dòng. HUB không mở được opentipitaka.org trong sandbox → vòng 5 phải đối chiếu thuật ngữ.
- 2026-12-11 · HUB · Nghiệm thu: **#43** (THƯ-19 · `CONTENT-019-HOIDONG-V5A`) ✅, **#44** (THƯ-20 · `CONTENT-020-HOIDONG-V5B`) ✅
  — cả hai dựa trên `bb14271` (SHA trên `main`), mỗi PR đúng 1 file, `gop --thu` 2 dòng 0 lỗi, CI xanh → cherry-pick (bỏ commit đăng ký) +
  `gop` thật. Kết quả: ai_1 **SỬA** cả dc2#3 và dc11#3, lý do duy nhất là chưa mở được bản dịch HT. Thích Minh Châu (không chỉ
  ra lỗi nghĩa; Pali khớp CST); ai_2 **ĐẠT** cả hai. Theo D32 chưa đủ 2 ĐẠT → hai dòng vẫn `self_checked`, **152/154**, không
  đổi gói nội dung (vẫn v18). Không dòng nào `disputed`. Không áp đề xuất câu của ai_1 (chính ai_1 ghi chưa xác nhận theo
  bản Ngài). Bước tiếp chờ Thầy: đối chiếu bản Minh Châu (Tăng Chi Bộ, AN 8.39 và AN 3.65) rồi PO quyết, hoặc giao `ai_3`
  cho phiên mở được opentipitaka.org. Không agent nào trong sandbox mở được nguồn này.
- 2026-12-11 · HUB · Thầy quyết sau vòng 5: (1) theo bản dịch, (2) duyệt, (3) giữ “tỳ-khưu”. HUB dò được nguyên văn bản
  HT. Thích Minh Châu qua GitHub API (`suttacentral/sc-data`, `html_text/vi/…`) → dc2#3, dc11#3 = nguyên văn (Tỷ-kheo → tỳ-khưu,
  Kālāma), chú giải ghi công; **`approved`** (PO duyệt thẳng), index **v19**: 152 `peer_reviewed` + 2 `approved`, 154/154 KHỚP.
  Ghi công trong `NOTICE`, màn hình Nguồn và giấy phép, thư xin phép bản dịch và thư VRI (`HUB-SUA-VONG5.md`, D39 bổ sung).
  Audio dc2#3, dc11#3 cần thu lại (đợt thu lại sau vòng 5).
- 2026-12-11 · HUB · **Phát hành** PR #45 (HUB → `main`, rebase-merge) theo lệnh Thầy ("Phát hành sau đó thu"): `main` = `f9b91a3`.
  Gồm D39 (`bb14271`), #43 (THƯ-19, `8f71190`), #44 (THƯ-20, `015f398`), nghiệm thu vòng 5 (`73d7153`), gói nội dung v19 với
  **154/154 đã duyệt** (`f9b91a3`). HUB đồng bộ theo `main` (§6b), các SHA trong sổ đã đổi sang SHA trên `main`. Việc tiếp:
  thu lại 47 câu audio tiếng Việt đã cũ.
- 2026-12-11 · HUB · Thu lại audio sau vòng 5 (lệnh Thầy, giọng `voice-01` như 203 câu cũ): lô 1–9 (26 câu, gồm dc2#3 và
  dc11#3) xong, cắt câu bằng `audio_kit.py split`, sai số căn ≤ 0,17. Còn **21 câu cũ** (lô 10–17), làm ở lượt sau
  (giới hạn 10 lần thu mỗi lượt).
- 2026-12-11 · HUB · Thu lại audio xong: lô 10–17 (21 câu), giọng `voice-01`, sai số căn ≤ 0,16. `audio_kit.py status`:
  **203/203 câu tiếng Việt khớp chữ hiện tại** (49 tên + 154 sự thật), 0 câu cũ. Phần Pali giọng người (98 clip) vẫn chờ (D25).
- 2026-12-11 · HUB · Thầy: “Được hãy làm như khuyến nghị”. Mở **THƯ-21** (`CONTENT-021-THUAT-NGU-AB`, 67 dòng) và **THƯ-22**
  (`CONTENT-022-THUAT-NGU-CD`, 85 dòng): rà thuật ngữ theo nguyên văn bản HT. Thích Minh Châu (`suttacentral/sc-data`), chỉ đề
  xuất; công cụ kiểm `tool/kiem_thuat_ngu.py`. Điền người gửi vào 3 thư xin phép: Pabhassara Citto (tên đời Phan Đình Thái),
  Thiền viện Na Uyana, Sri Lanka; còn thiếu email liên lạc và ngày gửi.
- 2026-12-11 · HUB · **Phát hành** PR #46 (HUB → `main`, rebase-merge): `main` = `d49a112`. Gồm audio thu lại lô 1–9
  (`2f4ce0c`) và lô 10–17 (`ef68337`) → 203/203 câu tiếng Việt khớp chữ v19; mở THƯ-21/22 + điền người gửi thư xin phép
  (`d49a112`); sổ phát hành #45 (`fcd9f77`). HUB đồng bộ theo `main` (§6b).
- 2026-12-11 · HUB · Thầy xác nhận tên thiền viện **Na Uyana** (Na Uyana Forest Monastery), cho địa chỉ trả lời
  `Pabhassaracitto@gmail.com` và ngày gửi là hôm nay. Điền xong cả 3 thư xin phép (`VRI_en.md`, `VRI_vi.md`,
  `BAN_DICH_MINH_CHAU_vi.md`): ngày 11/12/2026, không còn chỗ trống. Thư Minh Châu vẫn cần xác minh đơn vị giữ quyền
  trước khi gửi. Thầy ra lệnh “Phát hành”.
- 2026-12-11 · HUB · **Phát hành** PR #47 (HUB → `main`, rebase-merge) theo lệnh Thầy: `main` = `5bf53cc`. Gồm sổ phát
  hành #46 (`90bb5f6`) và 3 thư xin phép đã điền đủ (`5bf53cc`). HUB đồng bộ theo `main` (§6b). Việc tiếp: Thầy gửi thư
  VRI (`VRI_en.md` → `help@tipitaka.org`); giao THƯ-21/22 cho 2 phiên.
- 2026-12-11 · HUB · Thầy: “Nghiệm thu”. Land #48 (THƯ-21, `CONTENT-021-THUAT-NGU-AB`, `10a4477`) và #49 (THƯ-22,
  `CONTENT-022-THUAT-NGU-CD`, `349b734`) bằng rebase-merge vào HUB. `kiem_thuat_ngu.py`: 67/67 và 85/85, 0 lỗi; CI xanh.
  HUB kiểm lại 14 đề xuất ĐỔI (bản Minh Châu, `fact_vi` v19, Pali và chú giải CST): 9 nên duyệt; 3 Thầy chọn (snp2.4#10,
  dn16#1, dn31#3: chú giải CST ủng hộ chữ đang dùng); 1 không nên duyệt (an3.65#1: CST ghi “kesamuttaṃ”, D36); 1 loại
  (mn118#3: cụm không có trong thẻ). Tổng hợp: `docs/review/thuat_ngu/HUB-TONG-HOP-THUAT-NGU.md`. Chưa sửa dữ liệu.
- 2026-12-11 · HUB · Thầy: “Mình tin tưởng Pali gốc hơn là bản dịch …”. Ghi **D40**: Pali CST là chuẩn, chú giải CST khi
  chữ nhiều nghĩa, các bản dịch my/th/si/vi (`suttacentral/sc-data`) chỉ để tham khảo nghĩa; thay phần “ưu tiên Minh Châu”
  của D39. Sửa tiêu chí Hội đồng (`HOI_DONG_AI.md`). Xét lại 14 đề xuất của #48 (THƯ-21) + #49 (THƯ-22) và dc2#3, dc11#3
  theo D40: **6 đề xuất đổi** (A1 dn16#3, A2 dn31#1, A3 mn7#1, A4 mn2#2, A5 dc9#1, A6 dc11#3); các đề xuất còn lại giữ
  chữ cũ vì sát Pali hơn. Chờ Thầy duyệt; chưa sửa dữ liệu.
- 2026-12-12 · HUB · Thầy: “Hãy chỉnh lại theo khuyến nghị. nhưng nhớ có lưu vết …”. **Áp D40 A1–A6**: dn16#3 (“có tánh hoại
  diệt; hãy thành tựu bằng sự không phóng dật”), dn31#1 (“nghiệp phiền não”), mn7#1 (“cõi ác … cõi thiện”), mn2#2 (bỏ
  “(chánh kiến)”), dc9#1 (“tư”, “có chủ ý rồi”), dc11#3 (an ổn 1, 3, 4 theo Pali + Mp). Pali không đổi, máy kiểm 154/154 KHỚP.
  6 dòng về `self_checked` (D38) → gói **v20**: 147 `peer_reviewed` + 1 `approved` + 6 `self_checked`. Thu lại 6 clip tiếng Việt
  (voice-01) → 203/203 khớp chữ. dc11#3 đổi ghi công “dựa theo bản dịch HT. Thích Minh Châu, sửa theo Pali” (thẻ, `NOTICE`, màn
  hình Nguồn, thư xin phép, `KIEM_TRA_GIAY_PHEP_v1.md`). **Vết sửa:** `docs/review/sua_doi/HUB-SUA-D40.md` (chữ cũ nguyên văn,
  căn cứ, cách hoàn lại); commit trước khi sửa `087a859`, commit áp `f187684`. Mở **THƯ-23** (`CONTENT-023-HOIDONG-V6A`) và **THƯ-24**
  (`CONTENT-024-HOIDONG-V6B`): Hội đồng vòng 6 chấm 6 dòng (`docs/review/vong6_danh_sach.txt`).
- 2026-12-12 · HUB · Thầy gửi danh sách “nên duyệt” của bảng cũ D39 (snp2.1#1–3, dn16#3, mn2#2, mn10#1, dc13#3 theo Minh Châu). HUB hỏi
  lại vì ngược bản D40 đã áp; Thầy chọn **giữ bản D40**: “ưu tiên gốc pali. như đã thống nhất cãy tôi nhầm”. Không đổi dữ liệu; ghi vào
  `docs/review/sua_doi/HUB-SUA-D40.md`.
- 2026-12-13 · HUB · Thầy: “Nghiệm thu => Phát hành => Thêm nhiều nhiều thư giao việc.” Land **#50** (THƯ-23 · `CONTENT-023-HOIDONG-V6A`,
  `d799225`) và **#51** (THƯ-24 · `CONTENT-024-HOIDONG-V6B`, `19d07b3`) bằng rebase-merge. `gop` + import: dn16#3, dn31#1, dc9#1 2 ĐẠT →
  `peer_reviewed`. mn2#2, mn7#1: cả hai cùng SỬA theo D36 với cùng một câu → HUB áp (bỏ “(các căn)”, “(đúng mức)”; bỏ câu tấm vải sạch nằm
  trong phần Pali đã lược). dc11#3: ai_1 SỬA câu chú giải (Mp: *yañca karotopi na karīyati*), HUB đối chiếu đúng → sửa chú giải. Ba dòng về
  `self_checked`, gói **v21**: 150 `peer_reviewed` + 1 `approved` + 3 `self_checked`; 154/154 KHỚP; thu lại 2 clip. Vết sửa:
  `docs/review/sua_doi/HUB-SUA-VONG6.md`. Hai phiên vòng 6 cũng là hai phiên vòng 5 (phiếu không loại trừ) — vòng 7 sẽ loại trừ.
- 2026-12-13 · HUB · **Phát hành PR #52** (HUB → `main`, rebase-merge theo §6b): D40, #48 (THƯ-21), #49 (THƯ-22), #50 (THƯ-23), #51 (THƯ-24),
  nghiệm thu vòng 6; gói v21. `main` = **`391d3dd`**; HUB rebase lên `main`, `--force-with-lease`. Đổi mã (HUB cũ → `main`): `16df95c`→`c40593f`,
  `8d0d4e0`→`10a4477`, `bae1e03`→`349b734`, `d422120`→`430fff9`, `cbe1c05`→`087a859`, `aebb7cf`→`f187684`, `c4cf78c`→`09d637e`,
  `790b422`→`5919bfe`, `86bfa20`→`d799225`, `900244b`→`19d07b3`, `8b114d1`→`391d3dd`; đã thay trong sổ, HUB-SUA-D40, HUB-SUA-VONG6, bảng tổng hợp thuật ngữ.
- 2026-12-13 · HUB · Mở 10 thư theo lệnh Thầy (“Thêm nhiều nhiều thư giao việc”): **THƯ-25/26** Hội đồng vòng 7 (`CONTENT-025-HOIDONG-V7A`,
  `CONTENT-026-HOIDONG-V7B`, 3 dòng mn2#2, mn7#1, dc11#3; loại trừ `arena/13e57b0c`, `arena/d8fd26a5`); **THƯ-27** `CONTENT-027-VERIFIED-V2`
  (tiêu chí #5); **THƯ-28** `CONTENT-028-TEN-VIET-D40` (Plan 0.5); **THƯ-29** `CONTENT-029-NHAT-QUAN-VI`; **THƯ-30** `CONTENT-030-GOI-DUYET-PO`
  (tiêu chí #2, #4); **THƯ-31** `TEST-003-CI-CONG-NOI-DUNG`; **THƯ-32** `APP-005-DON-ANALYZE`; **THƯ-33** `WEB-005-WEBKIT-SW-FLAKE`;
  **THƯ-34** `TEST-004-CHECKLIST-THIET-BI` (Plan 3.3, 3.4). Mỗi thư một vùng file riêng, nhận song song được.
- 2026-12-13 · HUB · Thầy: “Nghiệm thu!” Land bằng rebase-merge 7 PR: **#53** (THƯ-25 · `CONTENT-025-HOIDONG-V7A`, `9379bb3`), **#54** (THƯ-27 ·
  `CONTENT-027-VERIFIED-V2`, `be1a0a7`), **#55** (THƯ-28 · `CONTENT-028-TEN-VIET-D40`, `99ee322`), **#56** (THƯ-29 · `CONTENT-029-NHAT-QUAN-VI`,
  `2c3ec10`), **#57** (THƯ-31 · `TEST-003-CI-CONG-NOI-DUNG`, `8b990d3`), **#60** (THƯ-34 · `TEST-004-CHECKLIST-THIET-BI`, `affa3ac`), **#61**
  (THƯ-30 · `CONTENT-030-GOI-DUYET-PO`, `d6265b7`). HUB kiểm: test từng PR chạy lại xanh; PDF v2 mở được, 78 trang, dấu Pali đúng, 154 ô ký;
  `audio_kit.py status --kiem` 0 cũ. `gop` #53 → mn2#2, mn7#1, dc11#3 có 1 ĐẠT (ai_1), giữ `self_checked` chờ THƯ-26. Ghi chú: PDF v2 ghi
  commit xuất `67c2fd7` (trước rebase), nay là `9c67269`; dữ liệu không đổi. #58 (THƯ-32), #59 (THƯ-33) còn nháp. Chờ Thầy: duyệt 17 tên (#55),
  quyết `sanh`→`sinh` (sửa `fact_vi` — D38 coi là đổi chữ Việt, HUB đề nghị Thầy xác nhận coi là sửa cơ học), duyệt gói PO (#61), ký PDF (#54), đo máy thật (#60).
- 2026-12-13 · HUB · Thầy: “Nghiệm thu” #58 (THƯ-32 · `APP-005-DON-ANALYZE`) → rebase-merge, `eaaf7e9` + `f782f05`. HUB kiểm diff: 1 dòng import thừa
  + bỏ `--no-fatal-warnings`; bước “Fail if analyze or tests failed” sẵn có nên warning giờ chặn CI thật. CI PR `557572c`: mọi check pass (cả offline-webkit).
  Còn mở: #59 (THƯ-33, nháp), THƯ-26 chưa ai nhận.
- 2026-12-13 · HUB · Thầy: “Nghiệm thu. Dù là nháp nhưng nếu phù hợp … thì nghiệm thu. Lấy ‘sanh’ nhé.”
  • #59 (THƯ-33 · `WEB-005-WEBKIT-SW-FLAKE`) **chưa đạt, không land**. Probe của PR: trước 1/30 đỏ, sau (`6db5575`) 6/30 đỏ (tệ hơn).
    E2E `e35f509` offline-webkit đỏ; probe-sau `30587ae` treo hơn 50 phút. Chẩn đoán: worker mới kẹt `installing` 90 s.
    Nghi `install` trong `web/sw.js` fetch tuần tự không có thời hạn. HUB đã comment hướng sửa và điều kiện land lên PR. Vẫn nháp.
  • THƯ-29 (#56): Thầy chọn **giữ “sanh”** ở sn35.28#2, sn56.11#3, không đổi dữ liệu. Lưu tại `docs/review/nhat_quan/QUYET-DINH-PO.md`.
    Chờ Thầy: thống nhất toàn gói về “sanh” không (~72 chỗ), và mn28#2.
- 2026-12-24 · HUB · **Đổi nhánh HUB → `arena/6b629a34-microgems`** (phiên mới của Thầy; nhánh từ main `391d3dd`). Đã fast-forward lên tip
  HUB cũ `f5fe6f0` (giữ nguyên lịch sử), đổi tên nhánh trong AGENTS.md, PR template, `tool/hop_thu.py`, `tool/don_nhanh.py`, MAILBOX,
  lanes/README, MA-VIEC-KHOP-LENH, HUB-MAILBOX, D35. Bản ghi lịch sử giữ tên cũ. Đổi base PR #62, #59 sang nhánh mới (`gh api PATCH`).
- 2026-12-24 · HUB · Thầy: “A trước mắt chỉ đổi 2 dòng này. B để là v.v. C giữ Kālāma, Niệm Xứ, Thánh Cầu, Thi-ca-la-việt; còn lại theo CST.
  D/E/F để sau. G check nếu có thì nghiệm thu. H hoàn thiện rồi phát hành.”
  • **#62** (THƯ-26 · `CONTENT-026-HOIDONG-V7B`, `f41377c`): 3 ĐẠT → vòng 7 khép: **153 `peer_reviewed` + 1 `approved`**.
  • **#59** (THƯ-33 · `WEB-005-WEBKIT-SW-FLAKE`, `b27e6ca`): bản sửa mới (sau lần HUB từ chối) — probe 0/30 ×2, E2E 3 trình duyệt xanh, đã gỡ probe.
    Ghi nhận: ca kiểm nay kích hoạt bản mới bằng `skipWaiting` qua tin nhắn test; đường “đóng hết tab → tự kích hoạt” không còn được kiểm
    tự động. Nguồn đỏ khác `no-page-errors` (~1/30, font ngoài + offline) chưa xử lý — đề xuất `WEB-006` khi Thầy muốn.
  • D41 tên Việt: đổi 13 tên theo CST, giữ 4; mn28#2 “gan, v.v.”; “sanh” giữ 2 dòng, không thống nhất gói. Gói **v22**; thu lại 13 clip tên
    (voice-01); +4 cách đọc `phat_am.json`. Sinh lại gói PO (153 dòng, D1/D2) và Verified_Citations_v2 (v22). Vết: `HUB-SUA-TEN-D41.md`.
- 2026-12-24 · HUB · **Phát hành PR #63** (HUB → `main`, rebase-merge theo §6b) theo lệnh Thầy mục H: THƯ-25..34 — #53 (THƯ-25), #62 (THƯ-26),
  #54 (THƯ-27), #55 (THƯ-28), #56 (THƯ-29), #61 (THƯ-30), #57 (THƯ-31), #58 (THƯ-32), #59 (THƯ-33), #60 (THƯ-34); D41; gói v22.
  `main` = **`778bac4`**; HUB rebase lên `main`, `--force-with-lease` (cả `arena/6b629a34-microgems` và nhánh cũ `arena/fbcf9af0-microgems`).
  CI trên tip trước phát hành xanh cả 7. Đổi mã (HUB cũ → `main`): `fada649`→`8fe9da8`, `9277ea1`→`9379bb3`, `88c6a27`→`c1c6290`, `22def74`→`9c67269`, `dddf8e3`→`be1a0a7`, `d089c90`→`6189235`, `51d6d15`→`d119afb`, `7d527f8`→`8b990d3`, `e3ec770`→`d6265b7`, `388b504`→`99ee322`, `f1a4943`→`6222b50`, `78a2c35`→`2c3ec10`, `54601e0`→`affa3ac`, `f08c951`→`6c56409`, `332e900`→`eaaf7e9`, `43e76e9`→`f782f05`, `2324e1d`→`a3210aa`, `5da4082`→`f5fe6f0`, `c081ea7`→`f41377c`, `d1ebd47`→`b27e6ca`, `ee7a5c7`→`cc5bf91`, `83f8fd7`→`778bac4`;
  đã thay trong sổ, CONTENT-028, HUB-SUA-TEN-D41 §6. `Verified_Citations_v2.{md,pdf}` giữ dòng “commit đã xuất `d1ebd47`” (= `b27e6ca`) để md khớp pdf.
