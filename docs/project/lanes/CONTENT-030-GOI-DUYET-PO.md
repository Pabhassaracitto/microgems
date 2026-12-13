# CONTENT-030-GOI-DUYET-PO — Gói duyệt cho Thầy (PO): đưa 150 dòng `peer_reviewed` tới `approved`

## Mục tiêu

Tiêu chí launch #2 và #4 cần **mọi level hiển thị `approved`** (D26). Gói v21 có 150 `peer_reviewed` + 1 `approved` +
3 `self_checked`. Bước còn lại là Thầy (PO) đánh `x` (D32), rồi HUB chạy `python3 tool/hoi_dong.py po <danh_sách>`.
Thầy đọc trên điện thoại nên cần một **gói duyệt dễ đọc**, chia nhỏ, có cách trả lời đơn giản. Phiếu này làm công cụ và gói.

## Việc

1. Đọc D24, D26, D32, D36, D40 trong `docs/DECISIONS_v2.1.md`; đọc `tool/hoi_dong.py` (lệnh `po`, định dạng danh sách) và
   `tool/content_sheet.py`.
2. Viết `tool/goi_duyet_po.py` (chỉ đọc dữ liệu): từ `docs/review/review_nhom_{A,B,C,D}.csv` (đọc `utf-8-sig`) và
   `assets/data/*.json`, xuất `docs/review/po/GOI_DUYET_<NHÓM>.md`, mỗi file ≤ 40 dòng duyệt, chỉ gồm dòng **đủ điều kiện**
   (≥ 2 ĐẠT, không SỬA/SAI, chưa `x`). Mỗi dòng: khoá `bit#level`, tên Bit, trích dẫn, `fact_pali`, `fact_vi`, chú giải (nếu có),
   tóm tắt kết luận Hội đồng (vòng nào, mấy ĐẠT), và một ô `[ ]`.
3. Đầu mỗi file: cách duyệt bằng **một câu trả lời** (ví dụ “duyệt hết A trừ snp2.4#7, sn56.11#2”); HUB chuyển thành danh
   sách cho `hoi_dong.py po`. Viết thêm `tool/goi_duyet_po.py --danh-sach "<câu trả lời>"` để sinh file danh sách đúng định dạng
   lệnh `po` (không chạy `po`).
4. `docs/review/po/README.md`: tiến độ (số dòng đủ điều kiện / đã `x` theo nhóm), thứ tự nên duyệt (Mangala snp2.4 10 level
   trước, vì là Bit mẫu, D24).
5. `tool/test_goi_duyet_po.py`: tổng số dòng trong gói = số dòng đủ điều kiện; không lọt dòng `self_checked`; câu trả lời mẫu
   sinh đúng danh sách.

## File được chạm

`tool/goi_duyet_po.py`, `tool/test_goi_duyet_po.py`, `docs/review/po/**` (mới). **Không** sửa CSV review, `assets/data/**`,
không chạy `hoi_dong.py po` (chỉ Thầy duyệt, HUB chạy).

## Nghiệm thu

1. Test xanh; một lệnh sinh lại gói (ghi trong PR). PR ghi số dòng đủ điều kiện theo nhóm.
2. CI `Web preview build` xanh (ghi số run).
