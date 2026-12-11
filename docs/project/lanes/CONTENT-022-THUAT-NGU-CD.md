# CONTENT-022-THUAT-NGU-CD — Rà thuật ngữ tiếng Việt theo HT. Thích Minh Châu: nhóm C, D (85 dòng)

## Mục tiêu

Thầy (PO) quyết **D39**: tiếng Việt của thẻ ưu tiên thuật ngữ và cách hiểu của bản dịch HT. Thích Minh Châu, và giữ
“tỳ-khưu”. Gói nội dung v19 đã có **154/154 dòng được duyệt**, nhưng phần lớn được soạn trước D39. Phiếu này **rà và đề
xuất** chỗ thuật ngữ lệch bản dịch của Ngài cho nhóm C, D (MN và các Bit tổng hợp dc*; không gồm dc2#3, dc11#3 đã theo nguyên văn). **Không sửa dữ liệu**: HUB tổng hợp, Thầy duyệt
từng đề xuất, dòng nào đổi ý mới phải chấm lại (D32).

Phiếu song song: `CONTENT-021-THUAT-NGU-AB` (nhóm còn lại). Hai phiếu độc lập, có thể do hai phiên khác nhau làm cùng lúc.

## Nguồn (bắt buộc dùng nguyên văn, không dựa vào trí nhớ)

- Bản dịch của Ngài: kho `suttacentral/sc-data`, thư mục `html_text/vi/pli/sutta/<dn|mn|sn|an|kn>/…`. Ví dụ:
  ```bash
  gh api repos/suttacentral/sc-data/contents/html_text/vi/pli/sutta/an/an8/an8.39.html -H "Accept: application/vnd.github.raw"
  gh api repos/suttacentral/sc-data/contents/html_text/vi/pli/sutta/sn/sn56 --jq '.[].name'   # liệt kê file
  ```
  Kiểm thẻ `<meta name='author' content='Thích Minh Châu'>`. File không phải của Ngài (ví dụ một số bộ trong `kn/`) thì
  ghi `KHÔNG CÓ BẢN MC`. Không clone cả kho.
- Số đoạn: các đoạn trong file có mốc `TTC <n>`; ghi số đó vào `nguồn:`.
- Câu Pali (để biết đoạn nào): `assets/data/<bit>.json` → `fact_pali`, `citation`.

## Việc

1. Đọc **D29, D36, D39** trong [`docs/DECISIONS_v2.1.md`](../../DECISIONS_v2.1.md).
2. Danh sách: [`docs/review/thuat_ngu/danh_sach_CD.txt`](../../review/thuat_ngu/danh_sach_CD.txt), 85 khoá.
   Câu tiếng Việt hiện tại: `docs/review/review_nhom_<X>.csv` cột `fact_vi` (hoặc `assets/data/<bit>.json`).
3. Với mỗi dòng, mở đúng đoạn tương ứng trong bản dịch của Ngài và so **thuật ngữ** (tên pháp, tên quả, tên cõi, tính từ
   then chốt), không so từng chữ:
   - **GIỮ** nếu thuật ngữ đã khớp, hoặc khác nhưng cùng nghĩa và dễ hiểu hơn cho thẻ ngắn (ghi lý do).
   - **ĐỔI** nếu thuật ngữ lệch bản Ngài mà không có lý do, hoặc sai nghĩa. Chỉ đề xuất **cụm cần thay**, không viết lại
     cả câu, không chuyển diễn ý thành trích nguyên văn (D29).
   - **KHÔNG CÓ BẢN MC** nếu không có bản của Ngài cho đoạn đó.
4. Giữ các quy ước của Thầy: “tỳ-khưu” (không đổi thành “Tỷ-kheo”); “sa-môn, bà-la-môn” viết thường; tên riêng theo Pali có
   dấu như bộ dữ liệu. Không đề xuất đổi Pali, trích dẫn hay chú giải.
5. Viết **đúng một file** `docs/review/thuat_ngu/CONTENT-022-THUAT-NGU-CD.md`:
   - đầu file: `Mã: CONTENT-022-THUAT-NGU-CD`, `Mô hình: …`, ghi chú nguồn đã mở được;
   - rồi **đủ 85 dòng**, mỗi dòng một trong ba dạng:
     ```
     <bit>#<level>: GIỮ — <lý do ngắn>
     <bit>#<level>: ĐỔI: “cụm cũ” → “cụm mới” | nguồn: <file sc-data>, đoạn <n> | <lý do>
     <bit>#<level>: KHÔNG CÓ BẢN MC — <lý do>
     ```
6. Tự kiểm (HUB chạy lại đúng lệnh này):

```bash
python3 tool/kiem_thuat_ngu.py docs/review/thuat_ngu/CONTENT-022-THUAT-NGU-CD.md docs/review/thuat_ngu/danh_sach_CD.txt
# phải báo: 85/85 dòng, 0 lỗi
```

## Tiêu chuẩn (D18)

- Mỗi `ĐỔI` phải trích được cụm của Ngài từ file nguồn (đúng chữ). Không mở được nguồn thì không đề xuất.
- Không chắc thì `GIỮ` và ghi “cần Thầy xem: …”. Không đoán.

## File được chạm

**Chỉ** `docs/review/thuat_ngu/CONTENT-022-THUAT-NGU-CD.md` (mới).

## Nghiệm thu

1. `kiem_thuat_ngu.py` đủ 85/85 dòng, 0 lỗi. CI `Web preview build` xanh (ghi số run).
2. PR ghi số GIỮ / ĐỔI / KHÔNG CÓ BẢN MC và 3–5 đề xuất quan trọng nhất.
