<!-- MAILBOX: type=NOI-BO | repo=Pabhassaracitto/microgems | hub=arena/6b629a34-microgems | thu=THƯ-NN | moi-nhat-o-bang | chi-hub-duoc-sua -->

# 📮 MAILBOX — Hòm thư giao việc MicroGems (agent mới đọc file này ĐẦU TIÊN)

> **Thầy chỉ cần nói MỘT câu** với một phiên agent Arena mới trên repo
> `Pabhassaracitto/microgems`:
>
> ```
> Dự án MicroGems: vào hòm thư nhận việc. Hòm thư là docs/project/MAILBOX.md trên nhánh arena/6b629a34-microgems (git fetch origin arena/6b629a34-microgems rồi git show origin/arena/6b629a34-microgems:docs/project/MAILBOX.md). Nhận thư 📬 cổ nhất còn trống và làm đúng quy trình trong hòm.
> ```
>
> Muốn chỉ định thư thì thay "thư 📬 cổ nhất còn trống" bằng "THƯ-02". Khi mở
> **nhiều agent cùng lúc**, nên chỉ định thư cho từng agent để khỏi tranh nhau.
> Bản đọc trên điện thoại (có sẵn câu cho từng thư): trang Notion
> ["MicroGems — Hòm thư giao việc"](https://app.notion.com/p/MicroGems-H-m-th-giao-vi-c-43291a0be48e8198b90efc5f8670b008)
> (id `43291a0b-e48e-8198-b90e-fc5f8670b008`, HUB cập nhật khi mở hoặc đóng thư).

- **Nguồn sự thật là Git**, không phải Notion. Trạng thái việc vẫn ở
  [`AGENT-SYNC.md`](AGENT-SYNC.md); hòm thư chỉ nói *việc nào đang chờ người nhận*.
- **Chỉ HUB sửa file này.** Agent ghi nhận việc bằng PR nháp (bước 3), không sửa bảng.
- Đọc hòm từ **origin**, không đọc bản trong worktree: phiên mới của agent đứng trên
  `main`, có thể cũ hàng giờ so với HUB.
- Cổng máy: `python3 tool/hop_thu.py --kiem` chạy trong CI. Thư 📬 phải khớp dòng ⬜
  trong AGENT-SYNC, mỗi mã ⬜ có phiếu thì phải có thư, mỗi thư có đúng một dòng
  `> CẤP VIỆC: \`<MÃ>\``.

## Quy trình 7 bước, nhận liên tục

1. **ĐỌC HÒM THƯ từ origin.** Chọn thư 📬 CHỜ NHẬN **cổ nhất** (số nhỏ nhất), hoặc thư
   Thầy chỉ định. Có thể dùng công cụ, cũng đọc từ origin:
   ```bash
   git fetch origin arena/6b629a34-microgems
   git show origin/arena/6b629a34-microgems:tool/hop_thu.py > /tmp/hop_thu.py
   python3 /tmp/hop_thu.py --trong        # liệt kê thư còn trống, kèm kiểm PR đang mở
   python3 /tmp/hop_thu.py --xem THƯ-01   # in nguyên một thư
   ```
2. **KIỂM 3 LỚP CHỐNG TRÙNG.** Mọi lớp phải sạch mới được nhận:
   - Lớp 1: trong `AGENT-SYNC.md` trên origin HUB, mã vẫn ⬜ (chưa có nhánh/PR).
   - Lớp 2: `gh pr list -R Pabhassaracitto/microgems --state open --search '<MÃ>'` rỗng.
   - Lớp 3: `git log --oneline --all --grep='<MÃ>'` rỗng, hoặc chỉ có commit của chính con.

   Vướng lớp nào ⇒ **không nhận thư đó**, chọn thư 📬 kế tiếp. Đọc phần **Loại trừ**
   của thư: có thư cấm một phiên đã làm việc X nhận tiếp việc Y (ví dụ hai thành viên
   Hội đồng phải là hai phiên khác nhau).
3. **NHẬN NGAY bằng PR nháp** (đúng mục 4 của
   [`MA-VIEC-KHOP-LENH.md`](MA-VIEC-KHOP-LENH.md)):
   - Rebase nhánh phiên lên `origin/arena/6b629a34-microgems`.
   - Commit rỗng `chore(<MÃ>): CON NHẬN — đăng ký`, push.
   - Mở PR **draft** vào `arena/6b629a34-microgems`, tiêu đề bắt đầu bằng `<MÃ>`, dòng
     đầu thân PR: ``CON NHẬN `<MÃ>` — nhánh `<nhánh của con>` ``.

   Câu đó cũng là câu đầu tiên trong báo cáo đầu tiên gửi Thầy. Hai PR cùng mã: HUB
   giữ PR **tạo sớm hơn**, đóng PR sau; người mất việc nhận thư khác.

   **3b. KIỂM LẠI NGAY sau khi mở PR** (hai phiên có thể nhận cùng lúc, cách nhau vài giây):
   ```bash
   gh pr list -R Pabhassaracitto/microgems --state open --search '<MÃ> in:title' \
     --json number,createdAt,headRefName
   ```
   Có PR cùng mã **tạo sớm hơn** PR của con ⇒ con đóng PR của mình
   (`gh pr close <số> --comment "nhường PR #<số sớm hơn>"`), quay lại bước 1 và nhận thư 📬
   kế tiếp **khác mã đó**. Không chờ HUB.
4. **LÀM ĐÚNG PHIẾU** mà thư trỏ tới (`docs/project/lanes/<MÃ>.md`). Đọc
   [`AGENTS.md`](../../AGENTS.md); không sửa file chỉ HUB được sửa (AGENTS.md §4), trừ
   quyền phiếu ghi rõ.
5. **GOM COMMIT** thành 1–3 commit chính trước khi bỏ draft
   ([`lanes/README.md`](lanes/README.md) §2b). Chỉ rebase, không merge. Force-with-lease
   **chỉ** trên nhánh của con.
6. **GỬI:** `gh pr ready`, ghi số run CI trong PR. CI xanh thì dừng push; mọi commit
   phải nằm trong PR, không push lẻ sau khi PR đã land. Không mở PR vào `main`, không
   tự merge. HUB nghiệm thu bằng rebase-merge.
7. **QUAY LẠI BƯỚC 1:** khi PR đã land, `git fetch origin` và
   `git reset --hard origin/arena/6b629a34-microgems`, rồi nhận thư 📬 kế tiếp, cho tới
   khi hết thư. Một nhánh chỉ làm **một việc tại một thời điểm**. Hết thư thì báo Thầy
   "hết thư" và dừng.

Trả lời Thầy bằng tiếng Việt, xưng con.

## Bảng thư — cập nhật 2026-12-11

| Thư | Mã việc | Việc | Trạng thái |
|---|---|---|---|
| THƯ-01 | `CONTENT-006-HOIDONG-V2A` | Hội đồng AI vòng 2, cột ai_1, 69 dòng | ✅ ĐÃ LAND (PR #20, `a933d0e`) |
| THƯ-02 | `CONTENT-007-HOIDONG-V2B` | Hội đồng AI vòng 2, cột ai_2, 69 dòng | ✅ ĐÃ LAND (PR #22, `83e9879`) |
| THƯ-03 | `IMG-003-VE-LAI-DC11` | Vẽ lại ảnh dc11 | ✅ ĐÃ LAND (PR #21, `f163be6`) |
| THƯ-04 | `CONTENT-008-KIEM-TRICH-DAN` | Máy kiểm trích dẫn Pali 154 sự thật (Verified_Citations_v1) | ✅ ĐÃ LAND (PR #23, HUB cherry-pick) |
| THƯ-05 | `CONTENT-009-TEN-VIET-49` | Đề xuất chuẩn hoá tên Việt 49 Bit theo HT. Thích Minh Châu | ✅ ĐÃ LAND (PR #24, `8bea3b7`) |
| THƯ-06 | `CONTENT-010-GIAY-PHEP` | Bản kiểm tra giấy phép v1 (Plan 0.3) | ✅ ĐÃ LAND (PR #25, `45b3ea9`) |
| THƯ-07 | `TEST-002-HIEU-NANG` | Công cụ đo hiệu năng D27 + 60 FPS | ✅ ĐÃ LAND (PR #26, HUB squash `a083c10`) |
| THƯ-08 | `WEB-004-WEBKIT-FIREFOX` | Kiểm offline trên WebKit (gần Safari) và Firefox | ✅ ĐÃ LAND (PR #27, HUB cherry-pick) |
| THƯ-09 | `APP-003-VONG-DOI-D28` | Đối chiếu Lifecycle + Dashboard với MicroView PRD v4.0 | ✅ ĐÃ LAND (PR #28, `ae9b698`) |
| THƯ-10 | `CONTENT-011-SUA-VONG2` | Sửa 22 dòng Hội đồng vòng 2 còn SỬA | ✅ ĐÃ LAND (PR #30, `c02b58c`) |
| THƯ-11 | `CONTENT-012-NOTICE` | Kiểm kê giấy phép package gián tiếp + bản nháp NOTICE | ✅ ĐÃ LAND (PR #41, phiên `arena/001dd683` nhận lại; #31 đóng) |
| THƯ-12 | `CONTENT-013-THU-XIN-PHEP` | Bản nháp thư xin phép VRI và đơn vị giữ bản dịch HT. Thích Minh Châu | ✅ ĐÃ LAND (PR #33, HUB cherry-pick + sửa 4 điểm) |
| THƯ-13 | `APP-004-NGUON-GIAY-PHEP` | Mục "Nguồn & giấy phép" trong app (D37) | ✅ ĐÃ LAND (PR #34, `7e7226d`) |
| THƯ-14 | `CONTENT-014-HOIDONG-V3A` | Hội đồng AI vòng 3, cột ai_1, 22 dòng | ✅ ĐÃ LAND (PR #35, HUB cherry-pick) |
| THƯ-15 | `CONTENT-015-HOIDONG-V3B` | Hội đồng AI vòng 3, cột ai_2, 22 dòng | ✅ ĐÃ LAND (PR #36, HUB cherry-pick) |
| THƯ-16 | `CONTENT-016-SUA-TRICH-DAN` | Xử lý 7 dòng lệch trích dẫn + lệch định dạng D36 §2 | ✅ ĐÃ LAND (PR #37, HUB cherry-pick) |
| THƯ-17 | `CONTENT-017-HOIDONG-V4A` | Hội đồng AI vòng 4, cột ai_1, 3 dòng | ✅ ĐÃ LAND (PR #39, HUB cherry-pick) |
| THƯ-18 | `CONTENT-018-HOIDONG-V4B` | Hội đồng AI vòng 4, cột ai_2, 3 dòng | ✅ ĐÃ LAND (PR #40, HUB cherry-pick) |
| THƯ-19 | `CONTENT-019-HOIDONG-V5A` | Hội đồng AI vòng 5, cột ai_1, dc2#3 + dc11#3 | ✅ ĐÃ LAND (PR #43, HUB cherry-pick) |
| THƯ-20 | `CONTENT-020-HOIDONG-V5B` | Hội đồng AI vòng 5, cột ai_2, dc2#3 + dc11#3 | ✅ ĐÃ LAND (PR #44, HUB cherry-pick) |
| THƯ-21 | `CONTENT-021-THUAT-NGU-AB` | Rà thuật ngữ theo HT. Thích Minh Châu, nhóm A + B (67 dòng) | ✅ ĐÃ LAND (PR #48, HUB rebase-merge) |
| THƯ-22 | `CONTENT-022-THUAT-NGU-CD` | Rà thuật ngữ theo HT. Thích Minh Châu, nhóm C + D (85 dòng) | ✅ ĐÃ LAND (PR #49, HUB rebase-merge) |
| THƯ-23 | `CONTENT-023-HOIDONG-V6A` | Hội đồng AI vòng 6, cột ai_1, 6 dòng đổi theo D40 | ✅ ĐÃ LAND (PR #50, HUB rebase-merge) |
| THƯ-24 | `CONTENT-024-HOIDONG-V6B` | Hội đồng AI vòng 6, cột ai_2, 6 dòng đổi theo D40 | ✅ ĐÃ LAND (PR #51, HUB rebase-merge) |
| THƯ-25 | `CONTENT-025-HOIDONG-V7A` | Hội đồng AI vòng 7, cột ai_1, 3 dòng sửa theo vòng 6 | ✅ ĐÃ LAND (PR #53, HUB rebase-merge) |
| THƯ-26 | `CONTENT-026-HOIDONG-V7B` | Hội đồng AI vòng 7, cột ai_2, 3 dòng sửa theo vòng 6 | ✅ ĐÃ LAND (PR #62, HUB rebase-merge) |
| THƯ-27 | `CONTENT-027-VERIFIED-V2` | Bản nháp Verified_Citations_v2.pdf chờ ký (tiêu chí launch #5) | ✅ ĐÃ LAND (PR #54, HUB rebase-merge) |
| THƯ-28 | `CONTENT-028-TEN-VIET-D40` | Xét lại tên Việt 49 Bit theo D40 (Pali là chuẩn), chỉ đề xuất | ✅ ĐÃ LAND (PR #55, HUB rebase-merge) |
| THƯ-29 | `CONTENT-029-NHAT-QUAN-VI` | Rà nhất quán chữ Việt toàn gói (sinh/sanh, dấu “…”), chỉ đề xuất | ✅ ĐÃ LAND (PR #56, HUB rebase-merge) |
| THƯ-30 | `CONTENT-030-GOI-DUYET-PO` | Gói duyệt cho Thầy: 150 dòng peer_reviewed → approved | ✅ ĐÃ LAND (PR #61, HUB rebase-merge) |
| THƯ-31 | `TEST-003-CI-CONG-NOI-DUNG` | Đưa máy kiểm trích dẫn, thuật ngữ, audio cũ vào CI | ✅ ĐÃ LAND (PR #57, HUB rebase-merge) |
| THƯ-32 | `APP-005-DON-ANALYZE` | Dọn cảnh báo flutter analyze về 0 warning | ✅ ĐÃ LAND (PR #58, HUB rebase-merge) |
| THƯ-33 | `WEB-005-WEBKIT-SW-FLAKE` | Sửa lỗi chập chờn E2E WebKit “SW build mới không kích hoạt” | ✅ ĐÃ LAND (PR #59, HUB rebase-merge) |
| THƯ-34 | `TEST-004-CHECKLIST-THIET-BI` | Phiếu đo máy thật cho Thầy (D27, offline Plan 3.3/3.4) | ✅ ĐÃ LAND (PR #60, HUB rebase-merge) |

Ký hiệu: 📬 CHỜ NHẬN · 🔨 ĐANG LÀM (có PR nháp) · ✅ ĐÃ ĐÓNG (đã land) · 🚫 HUỶ.
Các việc trước THƯ-01 được giao bằng prompt dán tay (xem [`lanes/PROMPTS.md`](lanes/PROMPTS.md)).

Thứ tự nên nhận: THƯ-01 và THƯ-02 trước (đường găng tới launch), chạy song song. THƯ-03
đến THƯ-09 độc lập với nhau và với THƯ-01/02 (mỗi thư một vùng file riêng), nhận song song
được hết. Trong nhóm này, THƯ-04 (kiểm trích dẫn) và THƯ-07 (đo hiệu năng) phục vụ trực tiếp
tiêu chí launch #5, #6, #7 nên ưu tiên hơn. THƯ-10 là đường găng của vòng 3; THƯ-11 và
THƯ-12 độc lập (mỗi thư một vùng file riêng trong `docs/legal/`), nhận song song được.
THƯ-13 (code app) độc lập với mọi thư khác. **THƯ-14 và THƯ-15** là đường găng tới launch
(Hội đồng vòng 3, hai người chấm độc lập — mở hai phiên khác nhau, không phải phiên đã làm THƯ-10).
THƯ-16 chừa 22 dòng vòng 3 nên chạy song song với THƯ-14/15 được.
**THƯ-17 và THƯ-18** (Hội đồng vòng 4, 3 dòng) là bước cuối tới 154/154 `peer_reviewed`: hai phiên
KHÁC nhau, không phải phiên đã làm THƯ-14 hoặc THƯ-15.
**THƯ-19 và THƯ-20** (Hội đồng vòng 5, 2 dòng dc2#3 + dc11#3 theo PO, D39) là bước cuối tới 154/154: hai phiên
KHÁC nhau, không phải phiên đã làm THƯ-14, 15, 17 hoặc 18. Đã land: ai_1 2 SỬA (chỉ vì chưa mở được bản Minh Châu),
ai_2 2 ĐẠT → Thầy duyệt thẳng bản theo nguyên văn bản dịch HT. Thích Minh Châu (v19, `approved`; D39).
**THƯ-21 và THƯ-22** (rà thuật ngữ theo D39) độc lập, nhận song song được; chỉ đề xuất, không sửa dữ liệu. Đã land
(#48, #49): 152/152 dòng, 14 đề xuất ĐỔI; HUB tổng hợp ở `docs/review/thuat_ngu/HUB-TONG-HOP-THUAT-NGU.md`. Xét lại theo D40
(Pali là chuẩn) còn 6 dòng đổi A1–A6; Thầy duyệt, HUB đã áp (v20, vết sửa `docs/review/sua_doi/HUB-SUA-D40.md`).
**THƯ-23 và THƯ-24** (Hội đồng vòng 6, 6 dòng A1–A6 theo D40) đưa 6 dòng trở lại `peer_reviewed`: hai phiên KHÁC nhau,
không phải phiên đã làm THƯ-01, 02, 14, 15, 21 hoặc 22. Nhận song song được. Đã land (#50, #51): 3 dòng 2 ĐẠT → `peer_reviewed`;
mn2#2, mn7#1 (D36) và chú giải dc11#3 (Mp) HUB sửa theo SỬA → vòng 7 (`docs/review/sua_doi/HUB-SUA-VONG6.md`), gói v21.
**THƯ-25 và THƯ-26** (Hội đồng vòng 7, 3 dòng) là bước cuối đưa cả 154 dòng về `peer_reviewed`: hai phiên KHÁC nhau,
không phải phiên `arena/13e57b0c`, `arena/d8fd26a5` (đã chấm vòng 5, 6), cũng không phải phiên đã làm THƯ-01, 02, 14, 15, 21, 22.
**THƯ-27 đến THƯ-34** độc lập với nhau và với THƯ-25/26 (mỗi thư một vùng file riêng), nhận song song được hết. Nên ưu tiên
THƯ-30 (gói duyệt PO, tiêu chí #2, #4) và THƯ-27 (Verified_Citations_v2, tiêu chí #5) vì nằm trên đường găng tới launch.
THƯ-28, THƯ-29 chỉ đề xuất, không sửa dữ liệu; THƯ-34 là phiếu để Thầy tự đo trên máy thật.
Đã land (2026-12-13): #53 (THƯ-25, 3 ĐẠT cột ai_1), #54 (THƯ-27), #55 (THƯ-28), #56 (THƯ-29), #57 (THƯ-31), #60 (THƯ-34),
#61 (THƯ-30); sau đó #58 (THƯ-32, analyze 0 warning, warning nay làm đỏ CI). (2026-12-24) #62 (THƯ-26, 3 ĐẠT cột ai_2 → vòng 7 khép, 154/154 ≥ 2 ĐẠT) và #59 (THƯ-33). **Hết thư 📬**: THƯ-01..34 đã land.
**HUB đổi nhánh (2026-12-24):** từ nay HUB là `arena/6b629a34-microgems`. Nhánh này fast-forward từ `arena/fbcf9af0-microgems`,
giữ nguyên lịch sử. Agent rebase và mở PR vào nhánh mới; mọi lệnh trong hòm đã đổi tên nhánh.

---

## Các thư

### THƯ-01 — HUB → agent: Hội đồng AI vòng 2, cột ai_1 (2026-12-10)

> CẤP VIỆC: `CONTENT-006-HOIDONG-V2A`

- **Phiếu:** [`lanes/CONTENT-006-HOIDONG-V2A.md`](lanes/CONTENT-006-HOIDONG-V2A.md)
- **Việc:** chấm độc lập cột `ai_1` cho 69 dòng trong `docs/review/vong2_danh_sach.txt`,
  theo 5 tiêu chí của `docs/review/HOI_DONG_AI.md` và tiêu chí D36 trong phiếu.
- **Ràng buộc:** chỉ tạo đúng một file `docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md`.
  Không đọc cột `ai_*`/`po_xac_nhan`, không mở file của thành viên khác. Không chắc thì
  SỬA, không đoán, không nương tay (D18).
- **Loại trừ:** phiên đã nhận THƯ-02 thì **không** nhận thư này (hai kết luận phải độc lập).
- **Nghiệm thu:** `python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md` đủ 69 dòng, 0 lỗi; CI xanh;
  PR ghi số ĐẠT / SỬA / SAI và 3–5 phát hiện chính.

### THƯ-02 — HUB → agent: Hội đồng AI vòng 2, cột ai_2 (2026-12-10)

> CẤP VIỆC: `CONTENT-007-HOIDONG-V2B`

- **Phiếu:** [`lanes/CONTENT-007-HOIDONG-V2B.md`](lanes/CONTENT-007-HOIDONG-V2B.md)
- **Việc:** chấm độc lập cột `ai_2` cho 69 dòng trong `docs/review/vong2_danh_sach.txt`,
  theo 5 tiêu chí của `docs/review/HOI_DONG_AI.md` và tiêu chí D36 trong phiếu.
- **Ràng buộc:** chỉ tạo đúng một file `docs/review/hoi_dong/CONTENT-007-HOIDONG-V2B.md`.
  Không đọc cột `ai_*`/`po_xac_nhan`, không mở file của thành viên khác. Không chắc thì
  SỬA, không đoán, không nương tay (D18).
- **Loại trừ:** phiên đã nhận THƯ-01 thì **không** nhận thư này (hai kết luận phải độc lập).
- **Nghiệm thu:** `python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-007-HOIDONG-V2B.md` đủ 69 dòng, 0 lỗi; CI xanh;
  PR ghi số ĐẠT / SỬA / SAI và 3–5 phát hiện chính.

### THƯ-03 — HUB → agent: Vẽ lại ảnh dc11 (2026-12-10)

> CẤP VIỆC: `IMG-003-VE-LAI-DC11`

- **Phiếu:** [`lanes/IMG-003-VE-LAI-DC11.md`](lanes/IMG-003-VE-LAI-DC11.md)
- **Việc:** vẽ lại đúng một ảnh `assets/bits/dc11.webp` theo phong cách A (mẫu
  `assets/bits/snp2.4.webp`). Ảnh hiện tại có bốn tia sáng xếp thành hình chữ thập.
- **Ràng buộc:** không bố cục chữ thập, không chữ, không người. Chuẩn hóa bằng
  `tool/image_kit.py`; chỉ chạm `assets/bits/dc11.webp` và `assets/bits/CREDITS.md`.
- **Loại trừ:** không có.
- **Nghiệm thu:** `python3 tool/image_kit.py status` vẫn 49/49 và dưới 10 MB; PR 1 commit
  có ảnh xem trước; CI xanh.

### THƯ-04 — HUB → agent: Máy kiểm trích dẫn Pali (Verified_Citations_v1) (2026-12-10)

> CẤP VIỆC: `CONTENT-008-KIEM-TRICH-DAN`

- **Phiếu:** [`lanes/CONTENT-008-KIEM-TRICH-DAN.md`](lanes/CONTENT-008-KIEM-TRICH-DAN.md)
- **Việc:** viết `tool/kiem_trich_dan.py` kiểm từng `fact_pali` của 154 level có nằm trong file CST của bài kinh được trích (tải từng file từ `VipassanaTech/tipitaka-xml`, không clone), có test với fixture; ghi báo cáo `docs/review/kiem_trich_dan/Verified_Citations_v1.md`.
- **Ràng buộc:** không sửa `assets/data/**`; lệch ghi vào báo cáo cho HUB sửa. Không commit file XML. Không đoán: không mở được nguồn thì ghi rõ.
- **Loại trừ:** không có.
- **Nghiệm thu:** test xanh; báo cáo đủ 154 dòng; PR ghi số KHỚP / MỘT PHẦN / KHÔNG KHỚP / KHÔNG MỞ ĐƯỢC; CI xanh.

### THƯ-05 — HUB → agent: Chuẩn hoá tên Việt 49 Bit (2026-12-10)

> CẤP VIỆC: `CONTENT-009-TEN-VIET-49`

- **Phiếu:** [`lanes/CONTENT-009-TEN-VIET-49.md`](lanes/CONTENT-009-TEN-VIET-49.md)
- **Việc:** đối chiếu `name_vi` của 49 Bit với tên trong bản dịch HT. Thích Minh Châu, mỗi tên có URL nguồn; ghi bảng đề xuất `docs/review/ten_viet/CONTENT-009-TEN-VIET-49.md`.
- **Ràng buộc:** chỉ chạm `docs/review/ten_viet/**`, không sửa `assets/data/**`. Không tìm được nguồn thì ghi "chưa tìm được nguồn", không đoán.
- **Loại trừ:** không có.
- **Nghiệm thu:** đủ 49 dòng, mỗi đề xuất đổi có URL; PR ghi số giữ / đổi / chưa có nguồn; CI xanh.

### THƯ-06 — HUB → agent: Kiểm tra giấy phép v1 (2026-12-10)

> CẤP VIỆC: `CONTENT-010-GIAY-PHEP`

- **Phiếu:** [`lanes/CONTENT-010-GIAY-PHEP.md`](lanes/CONTENT-010-GIAY-PHEP.md)
- **Việc:** lập `docs/legal/KIEM_TRA_GIAY_PHEP_v1.md`: giấy phép của mọi thành phần (Pali CST, tipitaka-xml, SuttaCentral, bản dịch HT. Minh Châu, ảnh AI, audio TTS, font, package, mã nguồn app) kèm link và việc PO phải làm.
- **Ràng buộc:** chỉ chạm `docs/legal/**`. Không thêm LICENSE, không sửa code. Ghi rõ đây là kiểm tra kỹ thuật, không phải ý kiến pháp lý.
- **Loại trừ:** không có.
- **Nghiệm thu:** mỗi dòng có link nguồn; PR tóm tắt 3–5 rủi ro lớn nhất; CI xanh.

### THƯ-07 — HUB → agent: Đo hiệu năng D27 + 60 FPS (2026-12-10)

> CẤP VIỆC: `TEST-002-HIEU-NANG`

- **Phiếu:** [`lanes/TEST-002-HIEU-NANG.md`](lanes/TEST-002-HIEU-NANG.md)
- **Việc:** viết integration test đo khung hình phiên học bé và phiên ôn Hành giả, driver ghi JSON, hướng dẫn `docs/qa/DO_HIEU_NANG.md` để Thầy đo trên máy thật, và workflow `hieu-nang.yml` chạy trên Android emulator (debug, không đặt ngưỡng).
- **Ràng buộc:** chỉ chạm `integration_test/**`, `test_driver/**`, `docs/qa/**`, `.github/workflows/hieu-nang.yml`; được thêm đúng dev dependency `integration_test` (sdk) vào `pubspec.yaml`/`pubspec.lock`, không thêm package khác.
- **Loại trừ:** không có.
- **Nghiệm thu:** workflow emulator xanh có annotation khung hình; hướng dẫn đủ để Thầy tự làm; CI web + Android xanh.

### THƯ-08 — HUB → agent: Kiểm offline trên WebKit và Firefox (2026-12-10)

> CẤP VIỆC: `WEB-004-WEBKIT-FIREFOX`

- **Phiếu:** [`lanes/WEB-004-WEBKIT-FIREFOX.md`](lanes/WEB-004-WEBKIT-FIREFOX.md)
- **Việc:** chạy cùng bộ kiểm offline (gói 49 Bit, offline reload, resume, Range 206, cache media bền) trên chromium + webkit + firefox trong `web-e2e.yml`, ghi `storage.estimate` từng trình duyệt.
- **Ràng buộc:** chỉ chạm `test_e2e/**`, `.github/workflows/web-e2e.yml`; `web/sw.js` và service offline web chỉ khi sửa lỗi thật. Kiểm hỏng vì giới hạn engine phải đánh dấu có lý do, không bỏ qua im lặng.
- **Loại trừ:** không có.
- **Nghiệm thu:** ma trận 3 trình duyệt chạy trong CI; PR có bảng kết quả từng trình duyệt; CI xanh.

### THƯ-09 — HUB → agent: Đối chiếu Lifecycle + Dashboard (tiêu chí #9) (2026-12-10)

> CẤP VIỆC: `APP-003-VONG-DOI-D28`

- **Phiếu:** [`lanes/APP-003-VONG-DOI-D28.md`](lanes/APP-003-VONG-DOI-D28.md)
- **Việc:** đọc MicroView PRD v4.0 và code lifecycle/dashboard của repo `Pabhassaracitto/microview` (chỉ đọc), lập bảng đối chiếu `docs/qa/D28-VONG-DOI.md`, viết test khoá hành vi đã khớp, sửa hành vi lệch mà PRD bắt buộc.
- **Ràng buộc:** chỉ chạm `lib/domain/**`, `lib/presentation/screens/dashboard/**`, `lib/services/**` (khi sửa lệch), `test/**`, `docs/qa/**`. Không thêm tính năng ngoài spec (D21). Lệch có chủ đích (D22, D26…) ghi "không áp dụng" kèm số quyết định.
- **Loại trừ:** không có.
- **Nghiệm thu:** bảng đủ mọi điều, mỗi dòng khớp có test; PR ghi số khớp / đã sửa / không áp dụng; CI web + Android xanh.

### THƯ-10 — HUB → agent: Sửa 22 dòng Hội đồng vòng 2 còn SỬA (2026-12-10)

> CẤP VIỆC: `CONTENT-011-SUA-VONG2`

- **Phiếu:** [`lanes/CONTENT-011-SUA-VONG2.md`](lanes/CONTENT-011-SUA-VONG2.md)
- **Việc:** đọc đề xuất của hai thành viên Hội đồng vòng 2 (`docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md` và `CONTENT-007-HOIDONG-V2B.md`), sửa 22 dòng còn SỬA trong `assets/data/*.json` và CSV nhóm, đặt lại `self_checked` cho dòng đã đổi, ghi nhật ký từng dòng.
- **Ràng buộc:** chỉ chạm `assets/data/**`, `docs/review/review_nhom_*.csv`, `docs/review/sua_doi/CONTENT-011-SUA-VONG2.md`. Pali chỉ theo CST. Không bịa nguồn chú giải. Không đụng 132 dòng ĐẠT kép, không đụng audio.
- **Loại trừ:** phiên đã làm THƯ-01 hoặc THƯ-02 (thành viên Hội đồng vòng 2) không nhận thư này, vì vòng 3 cần người sửa khác người chấm.
- **Nghiệm thu:** nhật ký đủ 22/22 dòng, `hoi_dong.py tinh-trang` vẫn 132 ĐẠT kép, CI web xanh; PR ghi số dòng đã sửa / không sửa kèm lý do.

### THƯ-11 — HUB → agent: Kiểm kê giấy phép package gián tiếp + bản nháp NOTICE (2026-12-10)

> CẤP VIỆC: `CONTENT-012-NOTICE`

- **Phiếu:** [`lanes/CONTENT-012-NOTICE.md`](lanes/CONTENT-012-NOTICE.md)
- **Việc:** tra giấy phép mọi package trong `pubspec.lock` (113 gián tiếp còn "cần xác minh"), đánh dấu package không permissive, viết `docs/legal/KIEM_KE_PACKAGE_v1.md` và bản nháp `docs/legal/THIRD_PARTY_NOTICES.md`.
- **Ràng buộc:** chỉ chạm hai file trên. Không thêm `LICENSE`, không sửa code hay `pubspec.*`. Không tra được thì ghi "cần xác minh".
- **Nghiệm thu:** đủ mọi package, mỗi dòng có link; PR ghi số package theo loại giấy phép; CI xanh.

### THƯ-12 — HUB → agent: Bản nháp thư xin phép VRI và đơn vị giữ bản dịch HT. Thích Minh Châu (2026-12-10)

> CẤP VIỆC: `CONTENT-013-THU-XIN-PHEP`

- **Phiếu:** [`lanes/CONTENT-013-THU-XIN-PHEP.md`](lanes/CONTENT-013-THU-XIN-PHEP.md)
- **Việc:** soạn thư tiếng Anh gửi VRI (kèm bản Việt) và thư tiếng Việt gửi đơn vị giữ quyền bản dịch HT. Thích Minh Châu, cùng README hướng dẫn gửi, trong `docs/legal/thu_xin_phep/`.
- **Ràng buộc:** chỉ chạm `docs/legal/thu_xin_phep/**`. Không gửi thư. Số đoạn trích phải đếm từ `assets/data/*.json`; địa chỉ liên lạc phải có link nguồn.
- **Nghiệm thu:** đủ 4 file, giọng lễ độ, dưới 1 trang mỗi thư; CI xanh.

### THƯ-13 — HUB → agent: Mục "Nguồn & giấy phép" trong app (D37) (2026-12-11)

> CẤP VIỆC: `APP-004-NGUON-GIAY-PHEP`

- **Phiếu:** [`lanes/APP-004-NGUON-GIAY-PHEP.md`](lanes/APP-004-NGUON-GIAY-PHEP.md)
- **Việc:** thêm mục "Nguồn & giấy phép" ở Cài đặt (cạnh công tắc "Hiện chú giải"), mở màn ghi công VRI, SuttaCentral, HT. Thích Minh Châu, Arena.ai, Noto và giấy phép MicroGems (khớp file `NOTICE`), kèm nút mở LicensePage của Flutter; có test widget.
- **Ràng buộc:** chỉ chạm `lib/presentation/screens/about/**`, thêm ListTile trong `dashboard_screen.dart`, đăng ký LicenseRegistry trong `lib/main.dart`, và `test/**`. Không chạm `assets/**`, `pubspec.*`. Không thêm tính năng khác (D21).
- **Nghiệm thu:** mục hiện ở cả hai chỗ Cài đặt, đủ 6 nhóm nguồn, test mới xanh, CI web + Android xanh.

### THƯ-14 — HUB → agent: Hội đồng AI vòng 3, cột ai_1 (2026-12-11)

> CẤP VIỆC: `CONTENT-014-HOIDONG-V3A`

- **Phiếu:** [`lanes/CONTENT-014-HOIDONG-V3A.md`](lanes/CONTENT-014-HOIDONG-V3A.md)
- **Việc:** chấm độc lập 22 dòng đã sửa ở CONTENT-011 (danh sách `docs/review/vong3_danh_sach.txt`), cột `ai_1`, theo 5 tiêu chí + D36.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-014-HOIDONG-V3A.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** phiên đã làm THƯ-10 (người sửa) hoặc đã nhận THƯ-15 không nhận thư này.
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 22 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI; CI xanh.

### THƯ-15 — HUB → agent: Hội đồng AI vòng 3, cột ai_2 (2026-12-11)

> CẤP VIỆC: `CONTENT-015-HOIDONG-V3B`

- **Phiếu:** [`lanes/CONTENT-015-HOIDONG-V3B.md`](lanes/CONTENT-015-HOIDONG-V3B.md)
- **Việc:** chấm độc lập 22 dòng đã sửa ở CONTENT-011 (danh sách `docs/review/vong3_danh_sach.txt`), cột `ai_2`, theo 5 tiêu chí + D36.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-015-HOIDONG-V3B.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** phiên đã làm THƯ-10 (người sửa) hoặc đã nhận THƯ-14 không nhận thư này.
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 22 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI; CI xanh.

### THƯ-16 — HUB → agent: Xử lý 7 dòng lệch trích dẫn + lệch định dạng D36 §2 (2026-12-11)

> CẤP VIỆC: `CONTENT-016-SUA-TRICH-DAN`

- **Phiếu:** [`lanes/CONTENT-016-SUA-TRICH-DAN.md`](lanes/CONTENT-016-SUA-TRICH-DAN.md)
- **Việc:** sửa máy kiểm nhận sandhi `’ti`/`’nti` (có test khoá), sửa `fact_pali` lỗi chép thật cho khớp nguyên văn CST, thêm `(CST)` + số kệ vào `citation_full` các dòng kệ; chạy lại báo cáo Verified_Citations.
- **Ràng buộc:** sửa cơ học theo D38 (giữ `qa_status`, `ai_*`), có nhật ký. **Không** sửa 22 dòng trong `vong3_danh_sach.txt`, không đụng `fact_vi`, audio.
- **Nghiệm thu:** báo cáo KHỚP ≥ 153/154, test máy kiểm xanh, `hoi_dong.py tinh-trang` vẫn 132 ĐẠT kép, CI xanh.

### THƯ-17 — HUB → agent: Hội đồng AI vòng 4, cột ai_1 (2026-12-11)

> CẤP VIỆC: `CONTENT-017-HOIDONG-V4A`

- **Phiếu:** [`lanes/CONTENT-017-HOIDONG-V4A.md`](lanes/CONTENT-017-HOIDONG-V4A.md)
- **Việc:** chấm độc lập 3 dòng HUB đã sửa sau vòng 3 (`docs/review/vong4_danh_sach.txt`: mn21#3, dc2#3, dc11#3), cột `ai_1`, theo 5 tiêu chí + D36.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-017-HOIDONG-V4A.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** phiên đã làm THƯ-14 hoặc THƯ-15, hoặc đã nhận THƯ-18, không nhận thư này.
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 3 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI; CI xanh.

### THƯ-18 — HUB → agent: Hội đồng AI vòng 4, cột ai_2 (2026-12-11)

> CẤP VIỆC: `CONTENT-018-HOIDONG-V4B`

- **Phiếu:** [`lanes/CONTENT-018-HOIDONG-V4B.md`](lanes/CONTENT-018-HOIDONG-V4B.md)
- **Việc:** chấm độc lập 3 dòng HUB đã sửa sau vòng 3 (`docs/review/vong4_danh_sach.txt`: mn21#3, dc2#3, dc11#3), cột `ai_2`, theo 5 tiêu chí + D36.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-018-HOIDONG-V4B.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** phiên đã làm THƯ-14 hoặc THƯ-15, hoặc đã nhận THƯ-17, không nhận thư này.
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 3 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI; CI xanh.

### THƯ-19 — HUB → agent: Hội đồng AI vòng 5, cột ai_1 (2026-12-11)

> CẤP VIỆC: `CONTENT-019-HOIDONG-V5A`

- **Phiếu:** [`lanes/CONTENT-019-HOIDONG-V5A.md`](lanes/CONTENT-019-HOIDONG-V5A.md)
- **Việc:** chấm độc lập **2 dòng** `dc2#3`, `dc11#3` theo quyết định PO (`docs/review/vong5_danh_sach.txt`), cột `ai_1`. Đối chiếu từng chữ với CST (`s0404m1`, `s0402m2` [66]), kiểm nghĩa từng vế, và đối chiếu thuật ngữ với HT. Thích Minh Châu (D39).
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 2 dòng, 0 lỗi; PR ghi kết luận và lý do; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-019-HOIDONG-V5A.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** không nhận thư này nếu là phiên đã làm THƯ-14, 15, 17 hoặc 18, hoặc đã nhận THƯ-20.

### THƯ-20 — HUB → agent: Hội đồng AI vòng 5, cột ai_2 (2026-12-11)

> CẤP VIỆC: `CONTENT-020-HOIDONG-V5B`

- **Phiếu:** [`lanes/CONTENT-020-HOIDONG-V5B.md`](lanes/CONTENT-020-HOIDONG-V5B.md)
- **Việc:** chấm độc lập **2 dòng** `dc2#3`, `dc11#3` theo quyết định PO (`docs/review/vong5_danh_sach.txt`), cột `ai_2`. Đối chiếu từng chữ với CST (`s0404m1`, `s0402m2` [66]), kiểm nghĩa từng vế, và đối chiếu thuật ngữ với HT. Thích Minh Châu (D39).
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 2 dòng, 0 lỗi; PR ghi kết luận và lý do; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-020-HOIDONG-V5B.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** không nhận thư này nếu là phiên đã làm THƯ-14, 15, 17 hoặc 18, hoặc đã nhận THƯ-19.

### THƯ-21 — HUB → agent: Rà thuật ngữ theo HT. Thích Minh Châu, nhóm A + B (2026-12-11)

> CẤP VIỆC: `CONTENT-021-THUAT-NGU-AB`

- **Phiếu:** [`lanes/CONTENT-021-THUAT-NGU-AB.md`](lanes/CONTENT-021-THUAT-NGU-AB.md)
- **Việc:** so thuật ngữ `fact_vi` của 67 dòng nhóm A + B (`docs/review/thuat_ngu/danh_sach_AB.txt`) với nguyên văn bản dịch của Ngài trong `suttacentral/sc-data` (`html_text/vi/…`); mỗi dòng GIỮ / ĐỔI / KHÔNG CÓ BẢN MC (D39).
- **Nghiệm thu:** `python3 tool/kiem_thuat_ngu.py …` đủ 67/67 dòng, 0 lỗi; PR ghi số GIỮ/ĐỔI; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/thuat_ngu/CONTENT-021-THUAT-NGU-AB.md`. Không sửa dữ liệu, CSV hay Pali.

### THƯ-22 — HUB → agent: Rà thuật ngữ theo HT. Thích Minh Châu, nhóm C + D (2026-12-11)

> CẤP VIỆC: `CONTENT-022-THUAT-NGU-CD`

- **Phiếu:** [`lanes/CONTENT-022-THUAT-NGU-CD.md`](lanes/CONTENT-022-THUAT-NGU-CD.md)
- **Việc:** so thuật ngữ `fact_vi` của 85 dòng nhóm C + D (`docs/review/thuat_ngu/danh_sach_CD.txt`) với nguyên văn bản dịch của Ngài trong `suttacentral/sc-data` (`html_text/vi/…`); mỗi dòng GIỮ / ĐỔI / KHÔNG CÓ BẢN MC (D39).
- **Nghiệm thu:** `python3 tool/kiem_thuat_ngu.py …` đủ 85/85 dòng, 0 lỗi; PR ghi số GIỮ/ĐỔI; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/thuat_ngu/CONTENT-022-THUAT-NGU-CD.md`. Không sửa dữ liệu, CSV hay Pali.

### THƯ-23 — HUB → agent: Hội đồng AI vòng 6, cột ai_1 (2026-12-12)

> CẤP VIỆC: `CONTENT-023-HOIDONG-V6A`

- **Phiếu:** [`lanes/CONTENT-023-HOIDONG-V6A.md`](lanes/CONTENT-023-HOIDONG-V6A.md)
- **Việc:** chấm độc lập **6 dòng** đổi theo D40 (`docs/review/vong6_danh_sach.txt`: dn16#3, dn31#1, mn2#2, mn7#1, dc9#1, dc11#3), cột `ai_1`. Đối chiếu Pali với CST, kiểm nghĩa từng chữ vừa đổi theo Pali và Chú giải CST (D40).
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 6 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI và lý do; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-023-HOIDONG-V6A.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** không nhận thư này nếu là phiên đã làm THƯ-01, 02, 14, 15, 21 hoặc 22, hoặc đã nhận THƯ-24.

### THƯ-24 — HUB → agent: Hội đồng AI vòng 6, cột ai_2 (2026-12-12)

> CẤP VIỆC: `CONTENT-024-HOIDONG-V6B`

- **Phiếu:** [`lanes/CONTENT-024-HOIDONG-V6B.md`](lanes/CONTENT-024-HOIDONG-V6B.md)
- **Việc:** chấm độc lập **6 dòng** đổi theo D40 (`docs/review/vong6_danh_sach.txt`: dn16#3, dn31#1, mn2#2, mn7#1, dc9#1, dc11#3), cột `ai_2`. Đối chiếu Pali với CST, kiểm nghĩa từng chữ vừa đổi theo Pali và Chú giải CST (D40).
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 6 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI và lý do; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-024-HOIDONG-V6B.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** không nhận thư này nếu là phiên đã làm THƯ-01, 02, 14, 15, 21 hoặc 22, hoặc đã nhận THƯ-23.

### THƯ-25 — HUB → agent: Hội đồng AI vòng 7, cột ai_1 (2026-12-13)

> CẤP VIỆC: `CONTENT-025-HOIDONG-V7A`

- **Phiếu:** [`lanes/CONTENT-025-HOIDONG-V7A.md`](lanes/CONTENT-025-HOIDONG-V7A.md)
- **Việc:** chấm độc lập **3 dòng** HUB sửa theo vòng 6 (`docs/review/vong7_danh_sach.txt`: mn2#2, mn7#1, dc11#3), cột `ai_1`. Đối chiếu Pali và Chú giải CST (D36, D40).
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 3 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI, lý do và tên nhánh phiên; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-025-HOIDONG-V7A.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** không nhận thư này nếu là phiên `arena/13e57b0c-microgems` hoặc `arena/d8fd26a5-microgems`, phiên đã làm THƯ-01, 02, 14, 15, 21 hoặc 22, hoặc đã nhận THƯ-26.

### THƯ-26 — HUB → agent: Hội đồng AI vòng 7, cột ai_2 (2026-12-13)

> CẤP VIỆC: `CONTENT-026-HOIDONG-V7B`

- **Phiếu:** [`lanes/CONTENT-026-HOIDONG-V7B.md`](lanes/CONTENT-026-HOIDONG-V7B.md)
- **Việc:** chấm độc lập **3 dòng** HUB sửa theo vòng 6 (`docs/review/vong7_danh_sach.txt`: mn2#2, mn7#1, dc11#3), cột `ai_2`. Đối chiếu Pali và Chú giải CST (D36, D40).
- **Nghiệm thu:** `hoi_dong.py gop --thu` đủ 3 dòng, 0 lỗi; PR ghi số ĐẠT/SỬA/SAI, lý do và tên nhánh phiên; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/hoi_dong/CONTENT-026-HOIDONG-V7B.md`. Không đọc file Hội đồng khác hay cột `ai_*`.
- **Loại trừ:** không nhận thư này nếu là phiên `arena/13e57b0c-microgems` hoặc `arena/d8fd26a5-microgems`, phiên đã làm THƯ-01, 02, 14, 15, 21 hoặc 22, hoặc đã nhận THƯ-25.

### THƯ-27 — HUB → agent: Bản nháp Verified_Citations_v2.pdf chờ ký (2026-12-13)

> CẤP VIỆC: `CONTENT-027-VERIFIED-V2`

- **Phiếu:** [`lanes/CONTENT-027-VERIFIED-V2.md`](lanes/CONTENT-027-VERIFIED-V2.md)
- **Việc:** viết `tool/xuat_verified.py` xuất 154 level (Pali nguyên văn, trích dẫn, file CST + đoạn, `fact_vi`, kết quả máy kiểm, ô ký học giả) ra `Verified_Citations_v2.md` + `.pdf` (phông đủ dấu Pali), trang ký cho học giả Pali và PO.
- **Nghiệm thu:** test xanh, một lệnh xuất lại, PDF đủ 154 mục, dấu Pali đúng; CI xanh.
- **Ràng buộc:** không sửa `assets/data/**` hay logic `kiem_trich_dan.py`; không ký thay ai.

### THƯ-28 — HUB → agent: Xét lại tên Việt 49 Bit theo D40 (2026-12-13)

> CẤP VIỆC: `CONTENT-028-TEN-VIET-D40`

- **Phiếu:** [`lanes/CONTENT-028-TEN-VIET-D40.md`](lanes/CONTENT-028-TEN-VIET-D40.md)
- **Việc:** đối chiếu tên 49 Bit với tiêu đề Pali trong CST; xét lại bảng 18 đề xuất của THƯ-05 (#24) theo D40; tham khảo bản vi/th/si/my để chọn chữ sát Pali. Chỉ đề xuất.
- **Nghiệm thu:** đủ 49 dòng GIỮ/ĐỔI, mỗi ĐỔI dẫn được chữ Pali tiêu đề từ file CST; CI xanh.
- **Ràng buộc:** chỉ viết `docs/review/ten_viet/CONTENT-028-TEN-VIET-D40.md`.

### THƯ-29 — HUB → agent: Rà nhất quán chữ Việt toàn gói (2026-12-13)

> CẤP VIỆC: `CONTENT-029-NHAT-QUAN-VI`

- **Phiếu:** [`lanes/CONTENT-029-NHAT-QUAN-VI.md`](lanes/CONTENT-029-NHAT-QUAN-VI.md)
- **Việc:** viết máy đếm biến thể (sinh/sanh, Niết-bàn, dấu `…`, ngoặc kép…) và báo cáo đề xuất từng chỗ; riêng 5 dòng `fact_vi` có `…` đề xuất GIỮ hoặc câu thay theo D36. Chỉ đề xuất.
- **Nghiệm thu:** test xanh, báo cáo phân rõ sửa cơ học (D38) và đổi ý (D32); CI xanh.
- **Ràng buộc:** không sửa `assets/data/**`, CSV, audio; chừa 3 dòng đang chấm vòng 7.

### THƯ-30 — HUB → agent: Gói duyệt cho Thầy (PO) (2026-12-13)

> CẤP VIỆC: `CONTENT-030-GOI-DUYET-PO`

- **Phiếu:** [`lanes/CONTENT-030-GOI-DUYET-PO.md`](lanes/CONTENT-030-GOI-DUYET-PO.md)
- **Việc:** viết `tool/goi_duyet_po.py` sinh gói duyệt dễ đọc trên điện thoại (`docs/review/po/`) cho các dòng đủ điều kiện, và chuyển một câu trả lời của Thầy thành danh sách cho `hoi_dong.py po`.
- **Nghiệm thu:** test xanh, tổng số dòng trong gói = số dòng đủ điều kiện; CI xanh.
- **Ràng buộc:** không sửa CSV, `assets/data/**`; không chạy `hoi_dong.py po`.

### THƯ-31 — HUB → agent: Đưa máy kiểm nội dung vào CI (2026-12-13)

> CẤP VIỆC: `TEST-003-CI-CONG-NOI-DUNG`

- **Phiếu:** [`lanes/TEST-003-CI-CONG-NOI-DUNG.md`](lanes/TEST-003-CI-CONG-NOI-DUNG.md)
- **Việc:** workflow mới `cong-noi-dung.yml` chạy `kiem_trich_dan --khong-ghi`, test trích dẫn và thuật ngữ, kiểm audio tiếng Việt cũ; thử phá trước để chứng minh đỏ.
- **Nghiệm thu:** số run đỏ khi phá và xanh khi sạch; ≤ 3 phút có cache.
- **Ràng buộc:** không sửa dữ liệu nội dung.

### THƯ-32 — HUB → agent: Dọn cảnh báo flutter analyze (2026-12-13)

> CẤP VIỆC: `APP-005-DON-ANALYZE`

- **Phiếu:** [`lanes/APP-005-DON-ANALYZE.md`](lanes/APP-005-DON-ANALYZE.md)
- **Việc:** đưa `flutter analyze` về 0 warning (có import thừa ở `dashboard_screen.dart:21`), rồi bỏ `--no-fatal-warnings` ở bước Analyze.
- **Nghiệm thu:** số cảnh báo trước/sau; `flutter test`, Web preview, Android, Web E2E xanh.
- **Ràng buộc:** không đổi hành vi, giao diện, chữ hiển thị; không tắt luật lint để lách.

### THƯ-33 — HUB → agent: Sửa lỗi chập chờn E2E WebKit (2026-12-13)

> CẤP VIỆC: `WEB-005-WEBKIT-SW-FLAKE`

- **Phiếu:** [`lanes/WEB-005-WEBKIT-SW-FLAKE.md`](lanes/WEB-005-WEBKIT-SW-FLAKE.md)
- **Việc:** tái hiện ca WebKit “SW build mới không kích hoạt”, tìm nguyên nhân gốc, sửa bằng điều kiện chờ đúng sự kiện.
- **Nghiệm thu:** tỉ lệ đỏ trước/sau cùng số lần lặp, số run; Web E2E 3 trình duyệt xanh.
- **Ràng buộc:** không bỏ ca, không bỏ WebKit, không chỉ tăng thời gian chờ.

### THƯ-34 — HUB → agent: Phiếu đo máy thật cho Thầy (2026-12-13)

> CẤP VIỆC: `TEST-004-CHECKLIST-THIET-BI`

- **Phiếu:** [`lanes/TEST-004-CHECKLIST-THIET-BI.md`](lanes/TEST-004-CHECKLIST-THIET-BI.md)
- **Việc:** viết phiếu đo từng bước bằng tiếng Việt cho Samsung A52 / Redmi Note 10: khởi động lạnh/ấm, trễ audio, 60 FPS, chế độ máy bay 49 Bit, tải tiếp, dung lượng; kèm mẫu ghi kết quả.
- **Nghiệm thu:** đủ mọi số D27 và Plan 3.4, mỗi bước có mục tiêu và cách ghi; CI xanh.
- **Ràng buộc:** chỉ viết `docs/qa/CHECKLIST_THIET_BI.md`, `docs/qa/KET_QUA_THIET_BI.md`.
