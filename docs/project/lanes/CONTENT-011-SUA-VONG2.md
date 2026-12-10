# CONTENT-011-SUA-VONG2 — Sửa 22 dòng Hội đồng vòng 2 còn SỬA

## Mục tiêu

Hội đồng AI vòng 2 (`CONTENT-006` cột `ai_1`, `CONTENT-007` cột `ai_2`) đã chấm lại 69 dòng.
Sau khi HUB gộp: **132/154 dòng ĐẠT kép** (`peer_reviewed`), **22 dòng còn ít nhất một SỬA**,
0 SAI. Phiếu này sửa 22 dòng đó để vòng 3 đưa chúng lên `peer_reviewed`. Đây là đường găng
tới tiêu chí #2 và #4 của Launch Criteria v2.1.

**Quyền đặc biệt:** trong thời gian giữ việc, lane này được sửa `assets/data/**` và
`docs/review/review_nhom_*.csv` (bình thường chỉ HUB sửa). HUB **không** chạy `hoi_dong.py gop`
hay `content_sheet.py import` song song.

## 22 dòng

```
snp2.4#10 sn56.11#3 sn35.28#1 an3.65#2 an10.60#3 dn16#1 dn22#3 dn31#3 mn2#3 mn7#3 mn21#3
mn26#3 mn86#2 dc2#3 dc3#1 dc4#3 dc6#2 dc6#3 dc11#3 dc12#1 dc13#2 dc14#1
```

Lệnh `python3 tool/hoi_dong.py tinh-trang` phải báo đúng 22 dòng SỬA trước khi bắt đầu.
Đề xuất chi tiết của hai thành viên nằm ở:

- `docs/review/hoi_dong/CONTENT-006-HOIDONG-V2A.md` (cột ai_1)
- `docs/review/hoi_dong/CONTENT-007-HOIDONG-V2B.md` (cột ai_2)

Một số dòng chỉ một thành viên nêu SỬA. Vẫn xét đề xuất đó: nếu đúng thì sửa.

## Việc

1. **Với từng dòng**, cân nhắc đề xuất của cả hai thành viên rồi sửa `assets/data/<bit>.json`
   (`fact_vi`, `fact_pali`, `citation`, `citation_full`, `source_note`, `chu_giai_vi`, `chu_giai_nguon`):
   - **D36 §3 là lỗi phổ biến nhất vòng này:** `fact_vi` nói điều mà `fact_pali` không có
     (bối cảnh, người nghe, nơi chốn, "theo lời Đức Phật dạy", liệt kê chưa có Pali…).
     Có hai cách sửa, chọn cách đúng hơn cho từng dòng:
     (a) bổ sung đoạn Pali CST tương ứng vào `fact_pali` (dùng dấu `…` khi lược), hoặc
     (b) rút `fact_vi` về đúng đoạn trích, chuyển phần còn lại sang `chu_giai_vi` + `chu_giai_nguon`.
   - Ngược lại, nếu `fact_pali` có ý mà `fact_vi` bỏ (ví dụ `tapo` ở snp2.4#10, câu
     `Bhavissanti dhammassa aññātāro` và hai câu kệ cuối ở mn26#3) thì thêm ý vào `fact_vi`
     hoặc lược Pali cho khớp.
   - Tiếng Việt là **diễn ý** sát đoạn Pali (D29), ngắn đủ cho một thẻ. Không sao bản HT. Thích Minh Châu.
   - Pali **chỉ sửa theo CST**: đối chiếu `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`),
     lấy từng file, không clone cả repo.
   - Đề xuất nào sai hoặc không kiểm được thì **không áp dụng**, và ghi lý do.
   - Giữ các quyết định đã chốt: số kinh theo D36 §2, AN 10.60 `anicchāsaññā` (D36 §1).
   - `chu_giai_nguon` **không bịa**. Chưa tra được thì ghi `"Chú giải, cần dẫn cụ thể"`.
2. **Đặt lại trạng thái** cho dòng đã đổi chữ:
   - JSON: `qa_status` của level đó = `self_checked`, xoá `reviewed_by`; sửa `qa_status` của Bit
     cho nhất quán theo cách `content_sheet.py` đang làm.
   - CSV: cập nhật các cột nội dung, rồi **xoá trắng** `ai_1`, `ai_2`, `ai_3`, `po_xac_nhan`
     của dòng đó. **Không đụng** 132 dòng ĐẠT kép.
   - Dòng con quyết **không đổi** (đề xuất sai): giữ nguyên chữ và cột `ai_*`, ghi lý do vào nhật ký.
3. **Nhật ký** `docs/review/sua_doi/CONTENT-011-SUA-VONG2.md`: một dòng cho mỗi dòng trong 22 dòng,
   gồm `bit#level` · đã sửa gì (cũ → mới, rút gọn) · theo đề xuất của ai · hoặc lý do không sửa.
4. Tăng `"version"` trong `assets/data/index.json` thêm 1.
5. **Không** đụng `assets/audio/**`, `docs/audio/**`. HUB đọc lại clip bằng `voice-01` sau vòng 3.

## Tự kiểm

```bash
python3 tool/hoi_dong.py tinh-trang      # ≥2 ĐẠT vẫn = 132, các dòng đã sửa có ai_* trống
python3 tool/content_sheet.py export /tmp/x.csv && echo ok   # JSON đọc được
git diff --stat -- assets/audio docs/audio   # phải rỗng
```

CI `Web preview build` chạy `flutter test` (có ContentValidator) và phải xanh.

## File được chạm

`assets/data/**` · `docs/review/review_nhom_*.csv` · `docs/review/sua_doi/CONTENT-011-SUA-VONG2.md` (mới).

## Nghiệm thu

1. Đủ 22/22 dòng trong nhật ký. CI xanh (ghi số run). `tinh-trang` vẫn 132 ĐẠT kép.
2. PR ghi: số dòng đã sửa, số dòng không sửa (kèm lý do), các dòng thêm Pali và các dòng
   chuyển sang chú giải, các dòng cần Thầy (PO) quyết thêm.
