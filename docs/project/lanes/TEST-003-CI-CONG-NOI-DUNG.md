# TEST-003-CI-CONG-NOI-DUNG — Đưa máy kiểm nội dung vào CI (trích dẫn CST, thuật ngữ, audio cũ)

## Mục tiêu

Các cổng nội dung hiện chỉ chạy tay ở HUB: `tool/kiem_trich_dan.py` (154/154 KHỚP CST), `tool/test_kiem_trich_dan.py`,
`tool/test_kiem_thuat_ngu.py`, `tool/audio_kit.py status` (clip tiếng Việt cũ so với chữ). CI hiện có (`.github/workflows/`)
chỉ chạy `ma_viec_guard`, `hoi_dong`, `hop_thu`. Một lần sửa chữ quên thu lại audio, hay chép sai một chữ Pali, sẽ lọt qua.
Phiếu này thêm **một workflow mới** chạy các cổng ấy.

## Việc

1. Đọc `docs/project/MA-VIEC-KHOP-LENH.md` §7 (cổng máy), `.github/workflows/web-preview.yml` (bước “Cổng mã việc”).
2. Tạo `.github/workflows/cong-noi-dung.yml`, chạy trên push/PR khi đổi `assets/data/**`, `assets/audio/**`, `docs/review/**`,
   `docs/audio/**`, `tool/**`:
   - `python3 tool/test_kiem_trich_dan.py`, `python3 tool/test_kiem_thuat_ngu.py`;
   - `python3 tool/kiem_trich_dan.py --khong-ghi` — cần `gh api` tới `VipassanaTech/tipitaka-xml`: dùng `GH_TOKEN: ${{ github.token }}`,
     cache XML bằng `actions/cache` (khoá theo danh sách file CST), **đỏ** nếu có dòng không KHỚP;
   - kiểm audio: đỏ nếu `audio_kit.py status` báo clip tiếng Việt **cũ** (stale) hoặc thiếu so với `fact_vi`. Nếu `status` chưa
     có mã thoát khác 0 khi có clip cũ, thêm cờ `--kiem` (mã thoát 1) vào `tool/audio_kit.py` mà không đổi hành vi cũ, kèm test.
3. Thử phá trước (D35: cổng chỉ xanh trên bản sạch là cổng chưa được kiểm): trên nhánh của mình, đổi tạm một chữ Pali và một chữ
   `fact_vi` → chứng minh workflow đỏ (ghi số run), rồi trả lại → xanh.
4. Cập nhật §7 `MA-VIEC-KHOP-LENH.md`: thêm dòng mô tả workflow mới.

## File được chạm

`.github/workflows/cong-noi-dung.yml` (mới), `tool/audio_kit.py` + test (chỉ nếu cần cờ `--kiem`),
`docs/project/MA-VIEC-KHOP-LENH.md` (§7). **Không** sửa dữ liệu nội dung.

## Nghiệm thu

1. PR ghi số run đỏ khi phá và số run xanh khi sạch.
2. Thời gian workflow ≤ 3 phút khi có cache. CI hiện có vẫn xanh.
