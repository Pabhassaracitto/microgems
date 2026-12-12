# CONTENT-023-HOIDONG-V6A — Hội đồng AI vòng 6: cột `ai_1`, 6 dòng đổi theo D40

## Mục tiêu

Thầy (PO) quyết **D40** (2026-12-12): **Pali CST là chuẩn**; Chú giải CST giúp hiểu nghĩa; bản dịch Myanmar, Thái,
Sri Lanka, Việt (HT. Thích Minh Châu) chỉ để tham khảo nghĩa, bản nào sát Pali thì lấy. HUB xét lại thuật ngữ theo D40
và Thầy duyệt **6 dòng đổi** (A1–A6), gói nội dung **v20**:

| Mã | Khoá | Đổi gì |
|---|---|---|
| A1 | `dn16#3` | `vayadhammā … appamādena sampādetha` → “có tánh hoại diệt; hãy thành tựu bằng sự không phóng dật” |
| A2 | `dn31#1` | `kammakilesā` → “nghiệp phiền não” |
| A3 | `mn7#1` | `duggati / sugati` → “cõi ác / cõi thiện” |
| A4 | `mn2#2` | bỏ “(chánh kiến)” sau “nhờ thấy” (`dassanā pahātabbā`) |
| A5 | `dc9#1` | `cetanā` → “tư”; `cetayitvā` → “có chủ ý rồi … mới” |
| A6 | `dc11#3` | an ổn 1 bỏ “cõi đời này”; an ổn 3, 4 dịch lại theo `karoto karīyati pāpaṃ` và Chú giải Mp |

Nhật ký, chữ cũ và căn cứ: [`docs/review/sua_doi/HUB-SUA-D40.md`](../../review/sua_doi/HUB-SUA-D40.md).
Cả 6 dòng đã về `self_checked` (D38), `ai_*` đã xoá trắng. Muốn lên lại `peer_reviewed` cần **≥ 2 kết luận ĐẠT độc lập** (D32).
Phiếu này là **một** thành viên hội đồng vòng 6, làm cột `ai_1` cho cả 6 dòng. Thành viên kia làm phiếu `CONTENT-024-HOIDONG-V6B`.

**Loại trừ:** không nhận phiếu này nếu là một trong các phiên sau:
- phiên đã làm THƯ-01, 02, 14, 15 (đã chấm bản cũ của các dòng này) hoặc THƯ-21, 22 (đã đề xuất thuật ngữ);
- phiên đã nhận `CONTENT-024-HOIDONG-V6B`.

**Không mở** file khác trong `docs/review/hoi_dong/`, không đọc cột `ai_*`/`po_xac_nhan`.

## Việc

1. Đọc **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md)
   và quyết định **D36**, **D40** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách: [`docs/review/vong6_danh_sach.txt`](../../review/vong6_danh_sach.txt), 6 khoá (nhóm B, C, D).
   Nội dung lấy từ `docs/review/review_nhom_<X>.csv` hoặc `assets/data/<bit>.json`. Chú giải dc11#3
   (`chu_giai_vi`, `chu_giai_nguon`) đọc trong `assets/data/dc11.json`.
3. Nhật ký HUB chỉ để biết đã sửa gì. **Không** coi đó là bằng chứng đúng; tự kiểm lại với CST.
4. Đối chiếu Pali với `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`): `s0102m.mul.xml` (DN 16 [218]),
   `s0103m.mul.xml` (DN 31), `s0201m.mul.xml` (MN 2, MN 7), `s0403m2.mul.xml` (AN 6.63), `s0402m2.mul.xml` (AN 3.65 [66]);
   chú giải `.att.xml` cùng tên khi cần (Sv `s0102a`, Ps `s0201a`, Mp `s0402a`). Lấy riêng từng file, không clone.
   - Kiểm **từng chữ** Pali (không đổi trong vòng này, nhưng vẫn phải khớp).
   - Kiểm `fact_vi` có đúng **nghĩa** Pali không, nhất là chữ vừa đổi. Bản dịch my/th/si/vi trong
     `suttacentral/sc-data` (`html_text/<lang>/pli/sutta/…`) chỉ để tham khảo nghĩa (D40).
   - Không chắc thì chấm **SỬA**, kèm ghi "cần kiểm lại …".
5. Chấm thêm **tiêu chí D36**: `fact_vi` chỉ nói điều câu Pali trích nói, không thêm diễn giải.
6. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-023-HOIDONG-V6A.md` theo mẫu trong `HOI_DONG_AI.md`:
   `Cột: ai_1`, `Nhóm: B, C, D`, `Mô hình: …`, rồi **đủ 6 dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`.
7. Tự kiểm (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-023-HOIDONG-V6A.md
# phải báo: cột ai_1, 6 dòng, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí và tiêu chí D36 đều ổn.
- **SỬA** phải có câu thay thế làm được ngay, và chỉ khi lệch nghĩa Pali (D40). **SAI** phải có dẫn chứng.
- Tiếng Việt là **diễn ý** (D29). Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-023-HOIDONG-V6A.md` (mới).

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 6 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi số ĐẠT/SỬA/SAI và lý do.
