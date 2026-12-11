# CONTENT-020-HOIDONG-V5B — Hội đồng AI vòng 5: cột `ai_2`, 2 dòng dc2#3 + dc11#3 (theo quyết định PO)

## Mục tiêu

Hội đồng vòng 4 (#39 (THƯ-17), #40 (THƯ-18)) đưa cả **154/154 dòng** lên `peer_reviewed`. Sau đó Thầy (PO) quyết định
`dc11#3` phải đúng nguyên văn Pali CST và chính xác về nghĩa. HUB đã thay bằng bản mới (index v17):
- thêm câu `Sa kho so … visuddhacitto` nói rõ chủ thể;
- trích đủ bốn `assāsa`;
- bỏ dấu “…” thừa;
- sửa nghĩa.

Nhật ký và lý do: [`docs/review/sua_doi/HUB-SUA-DC11-3.md`](../../review/sua_doi/HUB-SUA-DC11-3.md).

Cùng ngày, Thầy quyết **D39**: tiếng Việt ưu tiên thuật ngữ của HT. Thích Minh Châu. HUB chỉnh lại thuật ngữ dc11#3 cho
đúng D39, và sửa `dc2#3` (`aggaññāni` → “được biết là tối sơ”, `rattaññāni` → “được biết là lâu ngày”, đủ 4 vế
`asaṃkiṇṇa…`), index v18. Nhật ký: [`docs/review/sua_doi/HUB-SUA-VONG5.md`](../../review/sua_doi/HUB-SUA-VONG5.md).
Cả hai dòng đã về `self_checked`, `ai_*` đã xoá trắng. Muốn lên lại `peer_reviewed` cần **≥ 2 kết luận ĐẠT độc lập** (D32).
Phiếu này là **một** thành viên hội đồng vòng 5, làm cột `ai_2` cho cả 2 dòng. Thành viên kia làm phiếu `CONTENT-019-HOIDONG-V5A`.

**Loại trừ:** không nhận phiếu này nếu là một trong các phiên sau:
- phiên đã làm THƯ-14, THƯ-15, THƯ-17 hoặc THƯ-18 (đã chấm bản cũ của hai dòng này);
- phiên đã nhận `CONTENT-019-HOIDONG-V5A`.

**Không mở** file khác trong `docs/review/hoi_dong/`, không đọc cột `ai_*`/`po_xac_nhan`.

## Việc

1. Đọc **lời nhắc 5 tiêu chí** trong [`docs/review/HOI_DONG_AI.md`](../../review/HOI_DONG_AI.md)
   và quyết định **D36**, **D39** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách: [`docs/review/vong5_danh_sach.txt`](../../review/vong5_danh_sach.txt), 2 khoá `dc2#3`, `dc11#3` (nhóm D).
   Nội dung lấy từ `docs/review/review_nhom_D.csv` hoặc `assets/data/<bit>.json` level 3. Chú giải dc2#3
   (`chu_giai_vi`, `chu_giai_nguon`) đọc trong `assets/data/dc2.json`.
3. Nhật ký HUB chỉ để biết đã sửa gì. **Không** coi đó là bằng chứng đúng; tự kiểm lại với CST.
4. Đối chiếu Pali với `https://github.com/VipassanaTech/tipitaka-xml`: `romn/s0402m2.mul.xml`
   (AN 3.65 Kesamuttisutta, đoạn [66]) và `romn/s0404m1.mul.xml` (AN 8.39 Abhisandasutta). Lấy riêng từng file, không clone.
   - Kiểm **từng chữ**: bản chính, không lấy dị bản trong ngoặc.
   - Kiểm có thiếu hay thừa dấu lược không.
   - Kiểm `fact_vi` có đúng **nghĩa** từng vế không: cả bốn điều an ủi, `averaṃ abyāpajjhaṃ anīghaṃ sukhiṃ`,
     `karoto karīyati pāpaṃ`, `ubhayeneva visuddhaṃ`.
   - dc2#3: kiểm đủ các tính từ `aggaññāni rattaññāni vaṃsaññāni porāṇāni asaṃkiṇṇāni asaṃkiṇṇapubbāni,
     na saṃkiyanti na saṃkiyissanti, appaṭikuṭṭhāni`.
   - **D39:** đối chiếu thuật ngữ với bản dịch HT. Thích Minh Châu (opentipitaka.org hoặc bản in), nếu mở được.
     HUB **không** mở được nguồn này trong sandbox; thuật ngữ HUB dùng là theo trí nhớ và theo ghi chú của Hội đồng
     vòng 4, nên phải kiểm. Không mở được thì ghi rõ trong kết luận.
   - Không chắc thì chấm **SỬA**, kèm ghi "cần kiểm lại …".
5. Chấm thêm **tiêu chí D36**: `fact_vi` chỉ nói điều câu Pali trích nói, không thêm diễn giải.
6. Viết **đúng một file** `docs/review/hoi_dong/CONTENT-020-HOIDONG-V5B.md` theo mẫu trong `HOI_DONG_AI.md`:
   `Cột: ai_2`, `Nhóm: D`, `Mô hình: …`, rồi **đủ 2 dòng** `<bit_id>#<level>: ĐẠT | SỬA: … | SAI: …`.
7. Tự kiểm (HUB sẽ chạy lại đúng lệnh này):

```bash
python3 tool/hoi_dong.py gop --thu docs/review/hoi_dong/CONTENT-020-HOIDONG-V5B.md
# phải báo: cột ai_2, 2 dòng, 0 lỗi
```

## Tiêu chuẩn chấm (không được nương tay — D18)

- **ĐẠT** chỉ khi cả 5 tiêu chí và tiêu chí D36 đều ổn.
- **SỬA** phải có câu thay thế làm được ngay. **SAI** phải có dẫn chứng.
- Tiếng Việt là **diễn ý** (D29). Chỉ bắt lỗi khi sai ý, thêm ý, hoặc bỏ ý quan trọng.

## File được chạm

**Chỉ** `docs/review/hoi_dong/CONTENT-020-HOIDONG-V5B.md` (mới).

## Nghiệm thu

1. `hoi_dong.py gop --thu` đủ 2 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi kết luận và lý do.
