# CONTENT-005-SUA-HOIDONG — Sửa 69 dòng Hội đồng AI yêu cầu SỬA + tách chú giải (D36)

## Mục tiêu

Hội đồng AI đã chấm đủ 2 cột cho 154 sự thật: **85 dòng ĐẠT kép** (`peer_reviewed`),
**69 dòng có ít nhất một SỬA**, 0 SAI. Phiếu này sửa 69 dòng đó cho đúng, để vòng chấm
lại đưa chúng lên `peer_reviewed`. Phiếu cũng áp dụng **D36** (`docs/DECISIONS_v2.1.md`):
tách câu chú giải ra trường riêng.

**Quyền đặc biệt:** trong thời gian giữ việc, lane này được sửa `assets/data/**` và
`docs/review/review_nhom_*.csv` (bình thường chỉ HUB sửa). HUB **không** sửa song song các
file này.

## Việc

1. **Liệt kê** các dòng có SỬA: đọc `docs/review/review_nhom_{A,B,C,D}.csv`, lấy dòng có cột
   `ai_1` hoặc `ai_2` bắt đầu bằng `SỬA`. Phải ra đúng **69 dòng**. Đề xuất chi tiết nằm
   trong `docs/review/hoi_dong/CONTENT-00{1,2,3,4}-*.md`.
2. **Với từng dòng**, cân nhắc đề xuất của cả hai thành viên rồi sửa `assets/data/<bit>.json`
   (`fact_vi`, `fact_pali`, `citation`, `citation_full`, `source_note`):
   - Tiếng Việt là **diễn ý** sát đoạn Pali (D29), ngắn đủ cho một thẻ. Đừng sao bản HT. Thích Minh Châu.
   - Pali **chỉ sửa theo CST**: đối chiếu `https://github.com/VipassanaTech/tipitaka-xml` (`romn/`).
   - Đề xuất nào sai hoặc không kiểm được thì **không áp dụng**, và ghi lý do.
   - Đánh số theo D36 §2: kinh văn xuôi dùng số SuttaCentral, kệ dùng số CST có nhãn.
     AN 3.89 và Bv 2 **đã đúng**, không sửa số.
   - AN 10.60 giữ `anicchāsaññā` (D36 §1). Ghi dị bản PTS vào trường chú giải.
3. **Tách chú giải (D36 §3):** câu nào trong `fact_vi` không có trong đoạn Pali trích (diễn
   giải theo Chú giải, truyền thống, ngữ cảnh ngoài đoạn) thì chuyển sang:
   - `"chu_giai_vi"`: câu giải thích ngắn;
   - `"chu_giai_nguon"`: nguồn cụ thể. **Không bịa.** Chưa tra được thì ghi `"Chú giải, cần dẫn cụ thể"`.
   Ít nhất phải xử lý: `dc6#2`, `dc6#3`, `dc13#2`, `an10.60#2` (dị bản), `dn2#3`, `dn13#1`,
   `dn26#1`, cùng mọi dòng Hội đồng nêu "ngoài đoạn trích".
4. **Đặt lại trạng thái** cho dòng đã đổi chữ:
   - JSON: `qa_status` của level đó = `self_checked`, xoá `reviewed_by`. Nếu Bit có level
     không còn `peer_reviewed` thì sửa `qa_status` của Bit cho nhất quán, theo cách
     `content_sheet.py` đang làm.
   - CSV: cập nhật các cột nội dung, rồi **xoá trắng** `ai_1`, `ai_2`, `ai_3`, `po_xac_nhan`
     của dòng đó. **Không đụng** các dòng không đổi, nhất là 85 dòng ĐẠT kép.
   - Dòng có SỬA mà con quyết **không đổi** (đề xuất sai): giữ nguyên chữ và cột `ai_*`,
     chỉ ghi lý do vào nhật ký.
5. **Nhật ký** `docs/review/sua_doi/CONTENT-005-SUA-HOIDONG.md`: một dòng cho mỗi dòng trong
   69 dòng, gồm `bit#level` · đã sửa gì (cũ → mới, rút gọn) · theo đề xuất của ai · hoặc lý do không sửa.
6. Tăng `"version"` trong `assets/data/index.json` thêm 1.
7. **Không** đụng `assets/audio/**`, `docs/audio/**`. Clip của câu đã đổi sẽ bị
   `audio_kit.py status` báo "cũ", HUB đọc lại bằng `voice-01`.

## Tự kiểm

```bash
python3 tool/hoi_dong.py tinh-trang      # ≥2 ĐẠT vẫn = 85, các dòng đã sửa có ai_* trống
python3 tool/content_sheet.py export /tmp/x.csv && echo ok   # JSON đọc được
git diff --stat -- assets/audio docs/audio   # phải rỗng
```

CI `Web preview build` chạy `flutter test` (có test nội dung/ContentValidator) và phải xanh.

## File được chạm

`assets/data/**` · `docs/review/review_nhom_*.csv` · `docs/review/author_notes.json` (cập nhật
ghi chú đã giải quyết) · `docs/review/sua_doi/CONTENT-005-SUA-HOIDONG.md` (mới).

## Nghiệm thu

1. Đủ 69/69 dòng trong nhật ký. CI xanh (ghi số run). `tinh-trang` vẫn 85 ĐẠT kép.
2. PR ghi: số dòng đã sửa, số dòng không sửa (kèm lý do), danh sách dòng có chú giải mới, và
   các dòng cần Thầy (PO) quyết thêm.
