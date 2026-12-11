# CONTENT-016-SUA-TRICH-DAN — Xử lý 7 dòng lệch trích dẫn + 22 lệch định dạng D36 §2

## Vì sao

`CONTENT-008` (PR #23) đã land máy kiểm `tool/kiem_trich_dan.py`. HUB chạy lại trên dữ liệu v12:
**147 KHỚP · 3 MỘT PHẦN · 4 KHÔNG KHỚP**, cộng **23 dòng lệch định dạng** D36 §2
([báo cáo](../../review/kiem_trich_dan/Verified_Citations_v1.md)). Tiêu chí launch #5
(Verified_Citations) cần 154/154 KHỚP. HUB đã xem sơ bộ:

| Dòng | Nhận định sơ bộ của HUB (phải tự kiểm lại) |
|---|---|
| `mn131#3`, `mn86#3`, `dc5#3`, `snp2.4#10` | Nhiều khả năng **máy báo nhầm**: CST viết dính `…’ti`/`…’nti` (ví dụ `maṅgalamuttama’nti`, `sammāsamādhī’ti`), còn `fact_pali` tách thành `…aṃ”ti`/`…i”ti` |
| `snp1.8#1` | Nhiều khả năng **lỗi chép thật**: `sūvaco` ↔ CST `suvaco` |
| `mn63#1` | Nhiều khả năng **lỗi chép thật**: `kālaṃ kareyya` ↔ CST `kālaṅkareyya` |
| `dn13#2` | Chưa rõ: `brahmamavhayāmā’ti` ↔ CST `brahmamavhayāma …` (có thể lược sai chỗ) |

## Việc

1. **Máy kiểm:** sửa chuẩn hoá trong `tool/kiem_trich_dan.py` để nhận `’ti`/`’nti`/`”ti` (sandhi
   iti) mà **không** nới lỏng đến mức che lỗi chép thật. Thêm ca test khoá cho cả hai chiều
   (sandhi phải KHỚP; `sūvaco`/`suvaco` vẫn phải lệch) vào `tool/test_kiem_trich_dan.py`.
2. **Dữ liệu — chỉ sửa cho khớp nguyên văn CST (D38):** mở file CST, sửa `fact_pali` các dòng lỗi
   chép thật. Nếu dòng nào cần đổi ý nghĩa đoạn trích (không chỉ chính tả) thì **không** sửa, ghi
   vào PR cho HUB.
3. **Định dạng D36 §2:** thêm nhãn `(CST)` và số kệ theo CST vào `citation_full` của các dòng kệ
   bị báo (Khp 1, Sn 1.1, 1.6, 1.8, 2.1, 2.4). Giữ nguyên `citation`. Số kệ lấy từ file CST, không đoán.
4. **Chừa 22 dòng vòng 3** (`docs/review/vong3_danh_sach.txt`, trong đó có `snp2.4#10`): **không sửa**
   các dòng này vì Hội đồng vòng 3 đang chấm. Ghi đề xuất cho chúng vào PR; HUB áp dụng sau vòng 3.
5. Nếu CSV nhóm có cột trùng trường đã sửa thì cập nhật CSV cho khớp (`content_sheet.py`);
   **không** xoá `ai_*` (D38: sửa cơ học giữ trạng thái). Tăng `version` trong `assets/data/index.json`.
6. Chạy lại `python3 tool/kiem_trich_dan.py` để ghi báo cáo mới. Ghi nhật ký
   `docs/review/sua_doi/CONTENT-016-SUA-TRICH-DAN.md`: mỗi dòng đã sửa, cũ → mới, đoạn CST.

## File được chạm

`tool/kiem_trich_dan.py`, `tool/test_kiem_trich_dan.py`, `tool/fixtures/kiem_trich_dan/**`,
`assets/data/**` (chỉ `fact_pali`, `citation_full`, `source_note` của dòng được nêu + `index.json`),
`docs/review/review_nhom_*.csv` (chỉ cột tương ứng), `docs/review/kiem_trich_dan/**`,
`docs/review/sua_doi/CONTENT-016-SUA-TRICH-DAN.md`. Không đụng `fact_vi`, audio, 22 dòng vòng 3.

## Nghiệm thu

1. Báo cáo mới: **KHỚP ≥ 153/154** (chỉ còn `snp2.4#10` nếu nó là lỗi thật, chờ vòng 3); lệch định
   dạng chỉ còn dòng thuộc vòng 3.
2. `python3 tool/test_kiem_trich_dan.py` xanh, có ca test mới; `hoi_dong.py tinh-trang` không đổi
   (132 ĐẠT kép); CI `Web preview build` xanh.
3. PR có bảng: dòng · máy báo nhầm hay lỗi thật · đã sửa gì · đoạn CST.
