# HUB — Hội đồng vòng 6: gộp kết quả và sửa theo kết luận SỬA (2026-12-13)

Lệnh Thầy (PO), 2026-12-13: *“Nghiệm thu => Phát hành => Thêm nhiều nhiều thư giao việc.”*

## Kết quả vòng 6 (6 dòng đổi theo D40, xem [`HUB-SUA-D40.md`](HUB-SUA-D40.md))

| Khoá | ai_1 — #50 (THƯ-23) | ai_2 — #51 (THƯ-24) | Sau khi gộp |
|---|---|---|---|
| dn16#3 | ĐẠT | ĐẠT | `peer_reviewed` |
| dn31#1 | ĐẠT | ĐẠT | `peer_reviewed` |
| dc9#1 | ĐẠT | ĐẠT | `peer_reviewed` |
| mn2#2 | SỬA (D36) | SỬA (D36) | HUB sửa → `self_checked`, vòng 7 |
| mn7#1 | SỬA (D36) | SỬA (D36) | HUB sửa → `self_checked`, vòng 7 |
| dc11#3 | SỬA (câu chú giải) | ĐẠT | HUB sửa chú giải → `self_checked`, vòng 7 |

- Kết luận: `docs/review/hoi_dong/CONTENT-023-HOIDONG-V6A.md`, `docs/review/hoi_dong/CONTENT-024-HOIDONG-V6B.md` (land bằng rebase-merge).
- Gộp: `python3 tool/hoi_dong.py gop …` rồi `content_sheet.py import` nhóm B, C, D. Sau khi sửa: **150 `peer_reviewed` + 1 `approved` (dc2#3) + 3 `self_checked`**. Gói **v21**.
- Pali không đổi; máy kiểm trích dẫn 154/154 KHỚP. Thu lại 2 clip tiếng Việt (`mn2_l2_vi`, `mn7_l1_vi`, voice-01).
- Ghi chú độc lập: hai phiên vòng 6 (`arena/13e57b0c`, `arena/d8fd26a5`) cũng là hai phiên đã chấm vòng 5 (dc2#3, dc11#3). Phiếu vòng 6 không
  loại trừ họ; #50 tự báo. Vòng 7 loại trừ cả hai phiên này.

## Sửa — chữ cũ nguyên văn để hoàn lại

### mn2#2 — MN 2 Sabbāsavasutta · `assets/data/mn2.json` → `intelligence_programs[1].fact_vi`

Cả hai thành viên cùng đề xuất một câu: “(các căn)”, “(đúng mức)” là giải thích lấy từ phần sau của kinh, không có trong danh sách Pali trích
(*Atthi, bhikkhave, āsavā dassanā pahātabbā, atthi āsavā saṃvarā pahātabbā, … paṭisevanā …*). D36: `fact_vi` chỉ nói điều câu Pali trích nói.

- Cũ: Có bảy cách đoạn trừ lậu hoặc: có lậu hoặc đoạn trừ nhờ thấy, nhờ phòng hộ (các căn), nhờ thọ dụng (đúng mức), nhờ kham nhẫn, nhờ tránh xa, nhờ trừ diệt và nhờ tu tập.
- Mới: Có bảy cách đoạn trừ lậu hoặc: có lậu hoặc đoạn trừ nhờ thấy, nhờ phòng hộ, nhờ thọ dụng, nhờ kham nhẫn, nhờ tránh xa, nhờ trừ diệt và nhờ tu tập.

### mn7#1 — MN 7 Vatthasutta · `assets/data/mn7.json` → `intelligence_programs[0].fact_vi`

Cả hai thành viên cùng đề xuất: câu tấm vải sạch nằm trong phần `fact_pali` đã lược bằng “…”, nên bỏ khỏi `fact_vi` (D36).

- Cũ: Tấm vải dơ bẩn, dù thợ nhuộm nhúng vào màu xanh, vàng, đỏ hay hồng, màu vẫn xấu, không trong — vì vải không sạch. Cũng vậy, khi tâm bị ô nhiễm, cõi ác có thể chờ đợi. Tấm vải sạch thì nhuộm màu nào cũng đẹp, trong; khi tâm không ô nhiễm, cõi thiện có thể chờ đợi.
- Mới: Tấm vải dơ bẩn, dù thợ nhuộm nhúng vào màu xanh, vàng, đỏ hay hồng, màu vẫn xấu, không trong — vì vải không sạch. Cũng vậy, khi tâm bị ô nhiễm, cõi ác có thể chờ đợi; khi tâm không ô nhiễm, cõi thiện có thể chờ đợi.

### dc11#3 — AN 3.65 · `assets/data/dc11.json` → `intelligence_programs[2].chu_giai_vi` (câu học `fact_vi` KHÔNG đổi)

ai_1: câu chú giải “ác cũng không đến với người không làm” không đúng Mp. Mp (CST `s0402a.att`): *yañca pāpaṃ na karomi, yañca karotopi na
karīyati, iminā ubhayenāpi visuddhaṃ* — “điều ác ta không làm, và [theo giả định] ngay cả người làm cũng không gặp ác; vì cả hai lẽ ấy, ta thanh
tịnh”. HUB đối chiếu lại: ai_1 đúng.

- Cũ: Câu trên dựa theo bản dịch của HT. Thích Minh Châu (Tăng Chi Bộ, Chương Ba Pháp, kinh 65 “Các Vị Ở Kesaputta”), sửa theo Pali (D40) ở an ổn thứ nhất, thứ ba và thứ tư. An ổn thứ tư theo Chú giải: ác ta không làm, ác cũng không đến với người không làm — nên cả hai phương diện ta đều thanh tịnh.
- Mới: Câu trên dựa theo bản dịch của HT. Thích Minh Châu (Tăng Chi Bộ, Chương Ba Pháp, kinh 65 “Các Vị Ở Kesaputta”), sửa theo Pali (D40) ở an ổn thứ nhất, thứ ba và thứ tư. An ổn thứ tư theo Chú giải: điều ác ta không làm, và theo giả định ấy ngay cả người làm ác cũng không gặp điều ác — vì cả hai lẽ đó, ta thanh tịnh.

## Cách hoàn lại

- Commit gộp + sửa: tiêu đề `…(HUB-001-ORCHESTRATE): nghiệm thu #50 (THƯ-23) + #51 (THƯ-24) …` (`git log --oneline -- docs/review/sua_doi/HUB-SUA-VONG6.md`).
- **Commit áp vòng 6:** `391d3dd` trên `main` (phát hành PR #52, 2026-12-13; trên HUB trước phát hành là `8b114d1`). Xem: `git show 391d3dd --stat`;
  hoàn lại cả 3 dòng: `git revert 391d3dd` rồi tăng `index.json` và chạy `python3 tool/audio_kit.py status`.
- Hoàn lại một dòng: chép “Cũ” vào CSV nhóm (C cho mn2, mn7; chú giải dc11 sửa thẳng trong `assets/data/dc11.json`), `content_sheet.py import`,
  tăng `index.json`, `audio_kit.py status` để thu lại clip.
