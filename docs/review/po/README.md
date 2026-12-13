# Gói duyệt PO — MicroGems

Mục tiêu: đưa **150 dòng `peer_reviewed` → `approved`** để đạt tiêu chí launch #2 và #4 (D24, D26). Gói hiện tại dựa trên `assets/data/index.json` v21.

## Tiến độ

| Nhóm | File | Dòng đủ điều kiện | Đã PO x trong gói | Còn lại |
|---|---|---:|---:|---:|
| A | `GOI_DUYET_A.md` | 37 | 0 | 37 |
| B | `GOI_DUYET_B.md` | 30 | 0 | 30 |
| C | `GOI_DUYET_C1.md`, `GOI_DUYET_C2.md` | 43 | 0 | 43 |
| D | `GOI_DUYET_D.md` | 40 | 0 | 40 |
| **Tổng** | | **150** | **0** | **150** |

Ngoài ra, `dc2#3` (nhóm D) đã `approved` từ trước và không nằm trong 150 dòng này. Các dòng chỉ có `self_checked`, chưa có kết luận Hội đồng (`mn2#2`, `mn7#1`, `dc11#3`) đang chờ vòng 7, không vào gói.

## Thứ tự nên duyệt

1. **Nhóm A** — `GOI_DUYET_A.md`; bắt đầu với `snp2.4#1` … `snp2.4#10` (Bit mẫu Mangala, đủ 10 level — D24), rồi các Bit còn lại trong A.
2. **Nhóm B** — `GOI_DUYET_B.md`.
3. **Nhóm C** — `GOI_DUYET_C1.md` (22 dòng) rồi `GOI_DUYET_C2.md` (21 dòng); chia 2 file để mỗi file ≤ 40 dòng.
4. **Nhóm D** — `GOI_DUYET_D.md`.

## Cách trả lời

Một câu, ví dụ:

- `duyệt hết A` — duyệt cả nhóm A.
- `duyệt hết A trừ snp2.4#7, sn56.11#2` — duyệt A trừ hai dòng đó.
- `duyệt hết A, B` — duyệt cả hai nhóm.
- `duyệt hết` — duyệt tất cả.

Tool chuyển câu trả lời thành `docs/review/po/danh_sach_po.txt`; HUB chạy `python3 tool/hoi_dong.py po` sau khi Thầy duyệt.

## Ghi chú

- Tool chỉ đọc `docs/review/review_nhom_*.csv` và `assets/data/**`; không sửa CSV hay dữ liệu nội dung.
- Không chạy `hoi_dong.py po` từ agent: tool chỉ sinh danh sách, HUB mới chạy.
- `po` chỉ đánh `x` cho dòng ≥ 2 ĐẠT sạch (D32); dòng SỬA/SAI không vào gói.
