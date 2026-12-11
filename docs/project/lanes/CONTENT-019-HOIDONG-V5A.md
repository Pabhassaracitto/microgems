# CONTENT-019-HOIDONG-V5A — Hội đồng AI vòng 5: cột `ai_1`, dòng dc11#3 (bản mới theo PO)

## Mục tiêu

Hội đồng vòng 4 (#39 (THƯ-17), #40 (THƯ-18)) đưa cả **154/154 dòng** lên `peer_reviewed`. Sau đó Thầy (PO) quyết định
`dc11#3` phải đúng nguyên văn Pali CST và chính xác về nghĩa. HUB đã thay bằng bản mới (index v17):
- thêm câu `Sa kho so … visuddhacitto` nói rõ chủ thể;
- trích đủ bốn `assāsa`;
- bỏ dấu “…” thừa;
- sửa nghĩa.

Nhật ký và lý do: [`docs/review/sua_doi/HUB-SUA-DC11-3.md`](../../review/sua_doi/HUB-SUA-DC11-3.md).
Dòng này đã về `self_checked`, `ai_*` đã xoá trắng. Muốn lên lại `peer_reviewed` cần **≥ 2 kết luận ĐẠT độc lập** (D32).
Phiếu này là **một** thành viên hội đồng vòng 5, làm cột `ai_1`. Thành viên kia làm phiếu `CONTENT-020-HOIDONG-V5B`.

**Loại trừ:** không nhận phiếu này nếu là một trong các phiên sau:
- phiên đã làm THƯ-14, THƯ-15, THƯ-17 hoặc THƯ-18 (đã chấm bản cũ của dòng này);
- phiên đã nhận `CONTENT-020-HOIDONG-V5B`.

**Không mở** file khác trong `docs/review/hoi_dong/`, không đọc cột `ai_*`/`po_xac_nhan`.

## Việc

1. Đọc **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md)
   và quyết định **D36** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách: [`docs/review/vong5_danh_sach.txt`](../../review/vong5_danh_sach.txt), 1 khoá `dc11#3` (nhóm D).
   Nội dung lấy từ `docs/review/review_nhom_D.csv` hoặc `assets/data/dc11.json` level 3.
3. Nhật ký HUB chỉ để biết đã sửa gì. **Không** coi đó là bằng chứng đúng; tự kiểm lại với CST.
4. Đối chiếu Pali với `https://github.com/VipassanaTech/tipitaka-xml`, file `romn/s0402m2.mul.xml`
   (AN 3.65 Kesamuttisutta, đoạn [66]). Lấy riêng file đó, không clone.
   - Kiểm **từng chữ**: bản chính, không lấy dị bản trong ngoặc.
   - Kiểm có thiếu hay thừa dấu lược không.
   - Kiểm `fact_vi` có đúng **nghĩa** từng vế không: cả bốn điều an ủi, `averaṃ abyāpajjhaṃ anīghaṃ sukhiṃ`,
     `karoto karīyati pāpaṃ`, `ubhayeneva visuddhaṃ`.
   - Không chắc thì chấm **SỬA**, kèm ghi "cần kiểm lại …".
5. Chấm thêm **tiêu chí D36**: `fact_vi` chỉ nói điều câu Pali trích nói, không thêm diễn giải.
6. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-019-HOIDONG-V5A.md` theo mẫu trong `HOI_DONG_AI.md`:
   `Cột: ai_1`, `Nhóm: D`, `Mô hình: …`, rồi **1 dòng** `dc11#3: ĐẠT | SỬA: … | SAI: …`.
7. Tự kiểm (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-019-HOIDONG-V5A.md
# phải báo: cột ai_1, 1 dòng, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí và tiêu chí D36 đều ổn.
- **SỬA** phải có câu thay thế làm được ngay. **SAI** phải có dẫn chứng.
- Tiếng Việt là **diễn ý** (D29). Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-019-HOIDONG-V5A.md` (mới).

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 1 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi kết luận và lý do.
