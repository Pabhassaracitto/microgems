# CONTENT-026-HOIDONG-V7B — Hội đồng AI vòng 7: cột `ai_2`, 3 dòng HUB sửa theo vòng 6

## Mục tiêu

Hội đồng vòng 6 (#50, THƯ-23 và #51, THƯ-24) chấm 6 dòng đổi theo **D40** (Pali CST là chuẩn). 3 dòng đạt; 3 dòng có
kết luận SỬA. HUB đã đối chiếu CST và áp đúng đề xuất, gói nội dung **v21**:

| Khoá | Sửa gì (vòng 6) | Căn cứ |
|---|---|---|
| `mn2#2` | `fact_vi`: bỏ hai cụm chêm “(các căn)”, “(đúng mức)” không có trong câu Pali trích | D36 |
| `mn7#1` | `fact_vi`: bỏ câu “tấm vải sạch” — câu ấy nằm trong phần Pali đã lược (`…`), không ở đoạn trích | D36 |
| `dc11#3` | `chu_giai_vi`: viết lại theo Chú giải Mp (AN 3.65): *yañca pāpaṃ na karomi, yañca karotopi na karīyati* | D40 |

Chữ cũ, chữ mới, căn cứ, cách hoàn lại: [`docs/review/sua_doi/HUB-SUA-VONG6.md`](../../review/sua_doi/HUB-SUA-VONG6.md).
Cả 3 dòng đã về `self_checked` (D38), cột `ai_*` đã xoá trắng. Muốn lên lại `peer_reviewed` cần **≥ 2 kết luận ĐẠT độc lập** (D32).
Phiếu này là **một** thành viên hội đồng vòng 7, làm cột `ai_2` cho cả 3 dòng. Thành viên kia làm phiếu `CONTENT-025-HOIDONG-V7A`.

**Loại trừ (bắt buộc, vì hội đồng phải độc lập):** không nhận phiếu này nếu là một trong các phiên sau:
- phiên `arena/13e57b0c-microgems` hoặc `arena/d8fd26a5-microgems` (đã chấm vòng 5 và vòng 6);
- phiên đã làm THƯ-01, 02, 14, 15 (đã chấm bản cũ) hoặc THƯ-21, 22 (đã đề xuất thuật ngữ);
- phiên đã nhận `CONTENT-025-HOIDONG-V7A`.

**Không mở** file khác trong `docs/review/hoi_dong/`, không đọc cột `ai_*`/`po_xac_nhan`.

## Việc

1. Đọc **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md)
   và quyết định **D29, D36, D40** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách: [`docs/review/vong7_danh_sach.txt`](../../review/vong7_danh_sach.txt), 3 khoá (nhóm C, D).
   Nội dung: `docs/review/review_nhom_<X>.csv` (đọc bằng `encoding='utf-8-sig'`) hoặc `assets/data/<bit>.json`.
   Chú giải dc11#3 (`chu_giai_vi`, `chu_giai_nguon`) trong `assets/data/dc11.json`, level 3.
3. Vết sửa của HUB chỉ để biết đã sửa gì. **Không** coi đó là bằng chứng đúng; tự kiểm lại với CST.
4. Đối chiếu với `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`), lấy **từng file**, không clone:
   ```bash
   gh api repos/VipassanaTech/tipitaka-xml/contents/romn/s0201m.mul.xml -H "Accept: application/vnd.github.raw"   # MN 2, MN 7
   gh api repos/VipassanaTech/tipitaka-xml/contents/romn/s0402m2.mul.xml -H "Accept: application/vnd.github.raw"  # AN 3.65 (dc11)
   gh api repos/VipassanaTech/tipitaka-xml/contents/romn/s0402a.att.xml -H "Accept: application/vnd.github.raw"   # Mp
   gh api repos/VipassanaTech/tipitaka-xml/contents/romn/s0201a.att.xml -H "Accept: application/vnd.github.raw"   # Ps (khi cần)
   ```
   - Kiểm **từng chữ** Pali (không đổi trong vòng này, nhưng vẫn phải khớp CST).
   - `fact_vi` có nói **đúng và đủ** điều câu Pali trích nói, không thêm, không bớt ý chính (D36)?
   - dc11#3: câu chú giải có đúng ý Mp không (an ổn thứ 3 và 4 của AN 3.65)?
   - Bản dịch my/th/si/vi trong `suttacentral/sc-data` (`html_text/<lang>/pli/sutta/…`) chỉ để tham khảo nghĩa (D40).
   - Không chắc thì chấm **SỬA**, kèm ghi “cần kiểm lại …”.
5. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-026-HOIDONG-V7B.md` theo mẫu trong `HOI_DONG_AI.md`:
   `Cột: ai_2`, `Nhóm: C, D`, `Mô hình: …`, rồi **đủ 3 dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`.
6. Tự kiểm (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-026-HOIDONG-V7B.md
# phải báo: cột ai_2, 3 dòng, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí và tiêu chí D36 đều ổn.
- **SỬA** phải có câu thay thế làm được ngay, và chỉ khi lệch nghĩa Pali (D40). **SAI** phải có dẫn chứng (file CST, đoạn).
- Tiếng Việt là **diễn ý** (D29). Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng. Giữ “tỳ-khưu”.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-026-HOIDONG-V7B.md` (mới).

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 3 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi số ĐẠT/SỬA/SAI và lý do từng dòng, và ghi tên nhánh phiên (để HUB kiểm loại trừ).
