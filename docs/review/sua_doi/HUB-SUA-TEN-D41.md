# Vết sửa HUB — tên Việt theo D41, chú giải mn28#2, gộp Hội đồng vòng 7 (2026-12-24)

Lệnh của Thầy (PO), 2026-12-24, trả lời các mục chờ duyệt sau khi nghiệm thu THƯ-25..34:

> A, trước mắt chỉ đổi 2 dòng này. B, để là v.v. C, giữ kinh Kalama vì để tên kia sợ người dùng không nhận ra. Giữ tên Kinh Niệm
> Xứ để khỏi trùng, giữ kinh Thanh Cầu vì người dùng quen thuộc. Để là kinh giáo thọ Thi-ca-la-viet còn lại ưu tiên theo CST.
> D. Để sau tôi làm. E, để sau, F, để sau, G hãy check xem nếu có hãy nghiệm thu. H sau khi hoàn thiện hãy phát hành.

Gói nội dung: `index.json` **v21 → v22**. Pali không đổi; máy kiểm trích dẫn **154/154 KHỚP**.

## 1. Tên Việt (C), 13 Bit đổi theo tựa CST

Căn cứ từng dòng (file CST, số dòng, bản my/th/si/vi): [`../ten_viet/CONTENT-028-TEN-VIET-D40.md`](../ten_viet/CONTENT-028-TEN-VIET-D40.md) (PR #55).

| Bit | Tên cũ (nguyên văn) | Tên mới | Tựa CST |
|---|---|---|---|
| snp2.4 | Kinh Hạnh Phúc | Kinh Điềm Lành | Maṅgalasuttaṃ |
| sn35.28 | Kinh Lửa Cháy | Kinh Bị Bốc Cháy | Ādittasuttaṃ |
| snp2.1 | Kinh Châu Báu (Tam Bảo) | Kinh Châu Báu | Ratanasuttaṃ |
| snp1.8 | Kinh Từ Bi | Kinh Lòng Từ | Mettasuttaṃ |
| dc4 | Tứ Diệu Đế | Bốn Thánh Đế | catunnaṃ ariyasaccānaṃ (SN 56.21) |
| dc5 | Bát Chánh Đạo | Thánh Đạo Tám Ngành | ariyo aṭṭhaṅgiko maggo (SN 45.8) |
| dc8 | Thập Nhị Nhân Duyên | Duyên Khởi | Paṭiccasamuppādasuttaṃ (SN 12.1) |
| mn7 | Kinh Ví Dụ Tấm Vải | Kinh Tấm Vải | Vatthasuttaṃ |
| mn61 | Kinh Giáo Giới La-hầu-la ở Rừng Am-bà-la | Kinh Giáo Giới Rāhula ở Ambalaṭṭhikā | Ambalaṭṭhikarāhulovādasuttaṃ |
| mn63 | Tiểu Kinh Mālunkyāputta | Tiểu Kinh Mālukya | Cūḷamālukyasuttaṃ |
| dn11 | Kinh Kiên Cố | Kinh Kevaṭṭa | Kevaṭṭasuttaṃ |
| dn26 | Kinh Chuyển Luân Thánh Vương Sư Tử Hống | Kinh Chuyển Luân Vương | Cakkavattisuttaṃ |
| dn27 | Kinh Khởi Thế Nhân Bổn | Kinh Về Khởi Nguyên | Aggaññasuttaṃ |

**Giữ theo lệnh Thầy (D41):** an3.65 *Kinh Kālāma* (không đổi thành “Kinh Người Dân Kesamutta”), mn10 *Kinh Niệm Xứ* (không
đổi thành “Kinh Đại Niệm Xứ”, tránh trùng DN 22), mn26 *Kinh Thánh Cầu* (không đổi thành “Kinh Đống Bẫy”), dn31 *Kinh Giáo Thọ
Thi-ca-la-việt* (không đổi thành “Kinh Siṅgāla”). 32 tên GIỮ của phiếu cũng không đổi.

**Chỗ đã sửa:**
- `assets/data/<bit>.json` → `name_vi` của 13 Bit.
- Cột `name_vi` của `docs/review/review_nhom_{A..D}.csv`.
- Mô tả nhóm “Khái niệm Pháp học” trong `dashboard_screen.dart` và `web_preview/index.html`: “Tứ Diệu Đế, Bát Chánh Đạo...” →
  “Bốn Thánh Đế, Thánh Đạo Tám Ngành...”.
- Chú thích ảnh trong `assets/bits/CREDITS.md`.

**Audio:**
- Thu lại 13 clip `assets/audio/<bit>_name_vi.mp3` (voice-01, đọc một lô rồi `audio_kit.py split`, căn đúng 13 câu / 13 quãng lặng).
- Thêm 4 cách đọc vào `docs/audio/phat_am.json`: Rāhula → Ra-hu-la, Ambalaṭṭhikā → Am-ba-lát-thi-ka, Mālukya → Ma-lu-ki-a,
  Kevaṭṭa → Kê-vát-ta.
- Thêm cách đọc không làm cũ clip nào khác. `audio_kit.py status --kiem`: 0 clip cũ.

**`qa_status`:** không đổi. Tên hiển thị không phải nội dung level mà Hội đồng chấm (D38, D41).

## 2. Chú giải mn28#2 (B)

| Trường | Chữ cũ (nguyên văn) | Chữ mới |
|---|---|---|
| `mn28` level 2 · `chu_giai_vi` | “…tóc, lông, móng, răng, da, thịt, gân, xương, tủy, thận, tim, gan… (theo phần định nghĩa trước đó trong kinh).” | “…tim, **gan, v.v.** (theo phần định nghĩa trước đó trong kinh).” |

- Sửa dấu câu, nghĩa không đổi; theo phân loại của THƯ-29 (PR #56) là CƠ HỌC.
- `qa_status` giữ nguyên (D38).
- Chú giải không có clip audio.

## 3. “sanh” (A), không đổi dữ liệu

- sn35.28#2 và sn56.11#3 **giữ “sanh”** như Thầy chọn (“Lấy ‘sanh’ nhé”).
- “Trước mắt chỉ 2 dòng này”: **không** thống nhất 72 chỗ “sinh” còn lại trong gói về “sanh”.
- Xem [`../nhat_quan/QUYET-DINH-PO.md`](../nhat_quan/QUYET-DINH-PO.md).

## 4. Hội đồng vòng 7 khép lại

- PR #53 (THƯ-25, ai_1) và PR #62 (THƯ-26, ai_2) đều chấm **ĐẠT** cả ba dòng mn2#2, mn7#1, dc11#3.
- `hoi_dong.py gop`, rồi `content_sheet.py import`: ba dòng `self_checked` → **`peer_reviewed`**.
- Gói giờ là 153 `peer_reviewed` + 1 `approved` (dc2#3). Còn chờ Thầy duyệt PO (gói `docs/review/po/`, nay 153 dòng).

## 5. Tài liệu sinh lại theo v22

- `docs/review/po/` (`goi_duyet_po.py`): nhóm C 45, D 41, chia thành D1/D2. Bỏ `GOI_DUYET_D.md` cũ.
- `docs/review/kiem_trich_dan/Verified_Citations_v2.{md,pdf}` (`xuat_verified.py`): bản nháp ký mang tên mới, ghi v22.
- `tool/test_goi_duyet_po.py` không ghim cứng 150 dòng nữa. Test đếm độc lập từ CSV, vì số dòng giảm dần khi PO duyệt.

## 6. Hoàn lại

- **Cả đợt:** commit nghiệm thu trên `main` là **`cc5bf91`** (PR #63, phát hành 2026-12-24; trên HUB cũ là `ee7a5c7`).
  `git revert cc5bf91` hoàn lại cả 13 tên, mn28#2 và 13 clip; commit này cũng chứa sổ nghiệm thu #62/#59 — nếu chỉ muốn lùi tên thì
  dùng cách “Từng tên” dưới đây, hoặc `git checkout cc5bf91~1 -- assets/data assets/audio docs/audio` rồi chạy các cổng.
  Revert xong thì chạy `python3 tool/audio_kit.py status --kiem`: 13 clip tên sẽ trở lại bản cũ cùng commit.
- **Từng tên:** chép tên cũ ở bảng §1 vào `name_vi` (JSON + CSV). Thu lại `<bit>_name_vi` bằng `audio_kit.py batches name_vi`, rồi
  `split`. Tăng `index.json` version.
- **mn28#2:** thay “gan, v.v.” bằng “gan…”.
