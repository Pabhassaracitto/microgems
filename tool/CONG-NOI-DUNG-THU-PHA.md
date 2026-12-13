# Cổng nội dung trong CI — bằng chứng thử phá (TEST-003, D35)

> Ghi lại lần **thử phá trước** khi tin cổng (D35): cổng chỉ xanh trên bản sạch là
> cổng **chưa** được kiểm. Số liệu dưới đây lấy từ chính các run GitHub Actions của
> PR `TEST-003-CI-CONG-NOI-DUNG` (nhánh `arena/5d998f33-microgems`), ngày 2026-12-13.

## Cách thử phá

Trên nhánh của mình, sửa **hai chỗ trong cùng một file** `assets/data/mn2.json`:

| Chỗ phá | Trước | Sau | Cổng phải bắt |
|---|---|---|---|
| 1 chữ Pali (`fact_pali`, level 1) | `…anuppannā ceva āsavā **uppajjanti**, uppannā ca…` | `…anuppannā ceva āsavā **uppajjanto**, uppannā ca…` | job **Trích dẫn Pali ↔ CST** |
| 1 chữ Việt (`fact_vi`, level 1) | `…đã sinh thì **tăng trưởng**; tác ý như lý…` | `…đã sinh thì **tăng trưởng mạnh**; tác ý như lý…` | job **Thuật ngữ · audio tiếng Việt** (clip `mn2_l1_vi` thành cũ) |

Sau khi ghi nhận run đỏ, **trả lại đúng nguyên văn** (commit kế tiếp). Cả hai job đều
làm việc độc lập nên một chữ Pali sai **không che mất** chuyện audio cũ, và ngược lại.

## Kết quả

| Trạng thái | Run | Kết quả | Chi tiết |
|---|---|---|---|
| **PHÁ** (bản cũ, 1 job) | `49143552867` | 🔴 đỏ | Chỉ báo "1 dòng KHÔNG KHỚP CST" — **không nêu dòng**, nên đã sửa annotation |
| **PHÁ** (bản tách 2 job) | `49143644320` | 🔴 **cả hai job đỏ** | Job CST: `KHÔNG KHỚP · MN 2 · s0201m · 0/1 đoạn · … fact '…āsavā uppajjanto…' / file '…āsavā uppajjanti…'`. Job audio: `mn2_l1_vi` cũ |
| **SẠCH** (trả lại nguyên văn) | `49143705330` | 🟢 **xanh** | 154/154 KHỚP · 0 lệch định dạng · 0 clip cũ · 0 file lạ |

Annotation của run đỏ **nêu đúng `bit#level`** và hai chuỗi lệch nhau, ví dụ:

```
::error title=Trích dẫn CST (mn2#1)::KHÔNG KHỚP · MN 2 · s0201m · 0/1 đoạn
  · không tìm thấy đoạn nào — lệch sau 242/371:
    fact '…va āsavā uppajjanto uppannā ca āsavā pavaḍḍhanti y'
  / file '…va āsavā uppajjanti uppannā ca āsavā pavaḍḍhanti y'
```

## Thời gian

| Lần chạy | Có cache XML CST | Thời gian workflow |
|---|---|---|
| Run xanh `49143705330` | có (cache hit, 12 MB) | **13 giây** (tạo 17:57:31 → xong 17:57:44) |
| Run đỏ `49143644320` | có | 16 giây (job CST 16 s, job audio 7 s) |

Nghĩa là ≤ 3 phút **rất xa** ngưỡng của phiếu, kể cả khi hai job chạy song song trên
máy ảo của GitHub. Lần chạy đầu (chưa có cache) tải 20 file XML ~12 MB qua `gh api`.

## Vì sao cổng audio không đỏ vì bộ Pali chưa thu

Hiện `assets/audio/` có **203 clip** (49 `name_vi` + 154 `fact_vi`), còn **98 clip Pali
chưa thu** (49 `name_pi` + 49 `fact_pi`) — việc của launch (D25), chờ người đọc. Nếu cổng
tính cả "thiếu" thì **mọi PR đều đỏ oan** ngay từ hôm nay. Vì vậy `status --kiem` chỉ đỏ
khi audio **lệch với chữ hiện tại**:

- **cũ**: clip đã thu mà `sha` câu chữ đã đổi (phải làm lại);
- **mất**: có dòng trong `audio_manifest.json` mà file `.mp3` không còn;
- **thiếu sót**: loại clip **đã thu một phần** mà còn clip chưa thu (bộ audio không đều);
- **file lạ**: `.mp3` không thuộc kịch bản.

Clip của loại **chưa thu lần nào** vẫn được đếm ở cột "thiếu" của bảng `status` (để HUB
theo dõi tiến độ launch) nhưng **không** làm cờ `--kiem` đỏ.

## Chạy tay

```bash
python3 tool/test_kiem_trich_dan.py      # test offline máy kiểm trích dẫn
python3 tool/kiem_trich_dan.py --khong-ghi   # cần GH_TOKEN + `gh` (tải XML CST, có cache)
python3 tool/test_kiem_thuat_ngu.py
python3 tool/kiem_thuat_ngu.py docs/review/thuat_ngu/CONTENT-021-THUAT-NGU-AB.md \
    docs/review/thuat_ngu/danh_sach_AB.txt
python3 tool/test_audio_kiem.py          # test thử phá cổng audio (repo tạm)
python3 tool/audio_kit.py status --kiem  # 0 = khớp chữ hiện tại, 1 = có clip cũ/mất/lạ
```
