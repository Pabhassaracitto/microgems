# CONTENT-029 — Báo cáo nhất quán chữ Việt (chỉ đề xuất)

Sinh bởi `python3 tool/kiem_nhat_quan.py` (chỉ đọc, không sửa `assets/data/**`).

## 1. Bảng đếm biến thể

**sinh/sanh**: `sinh` 72, `sanh` 4

**Niết-bàn/Niết bàn**: `niết-bàn` 7

**tỳ-khưu/tỷ-kheo/tỳ kheo**: `tỳ-khưu` 28

**Như Lai/Như-lai**: `như lai` 9

**Đức Phật/đức Phật**: `Đức Phật` 27

**Thế Tôn/Thế-Tôn**: `thế tôn` 5

**sa-môn/sa môn**: `sa-môn` 14

**bà-la-môn/bà la môn**: `bà-la-môn` 20

**Dấu câu và ngoặc:** “ ” (ngoặc kép cong) 110, … (U+2026) 6, ... (ba chấm) 0, " (ngoặc kép thẳng) 0

## 2. Chỗ lệch (không tính dòng đang chấm vòng 7)

| Dòng | Trường | Hiện tại → Đề xuất | Loại | Lý do |
|---|---|---|---|---|
| dc10#2 | fact_vi | `…` → `GIỮ` | GIỮ | fact_pali có chỗ lược tương ứng |
| dc8#3 | fact_vi | `…` → `GIỮ` | GIỮ | fact_pali có chỗ lược tương ứng |
| dn22#2 | fact_vi | `…` → `GIỮ` | GIỮ | fact_pali có chỗ lược tương ứng |
| mn28#2 | chu_giai_vi | `…` → `XEM TAY` | ĐỔI Ý? | không thấy chỗ lược trong Pali, cần người viết câu thay |
| mn63#1 | fact_vi | `…` → `GIỮ` | GIỮ | fact_pali có chỗ lược tương ứng |
| sn35.28#2 | fact_vi | `sanh` → `sinh` | CƠ HỌC | chính tả, nhóm sinh/sanh, dạng đa số “sinh” |
| sn35.28#3 | fact_vi | `…` → `GIỮ` | GIỮ | fact_pali có chỗ lược tương ứng |
| sn56.11#3 | fact_vi | `sanh` → `sinh` | CƠ HỌC | chính tả, nhóm sinh/sanh, dạng đa số “sinh” |

## 3. Dòng chừa (đang chấm vòng 7, D38)



Dòng trích nguyên văn bản HT. Thích Minh Châu (D39), giữ chính tả của bản trích, không đề xuất: dc11#3, dc2#3.
## 4. Tổng

- Chỗ lệch cần xem (không tính chừa): 8
- Theo loại: GIỮ: 5, CƠ HỌC: 2, ĐỔI Ý?: 1

## 5. Đề xuất chi tiết (chỉ đề xuất, không sửa dữ liệu)

Ghi theo mẫu phiếu: `bit#level · trường · chữ hiện tại → đề xuất · lý do`.

### 5a. Sửa cơ học (chính tả, giữ `qa_status` và cột `ai_*` theo D38)

| Mục | Chữ hiện tại → đề xuất | Lý do |
|---|---|---|
| sn35.28#2 · fact_vi | `sanh` → `sinh` | Dạng đa số trong gói là “sinh” (72 so với 4). Câu “cháy bởi sanh, già, chết…” không đổi nghĩa. |
| sn56.11#3 · fact_vi | `sanh` → `sinh` | Như trên. Câu “Khổ — sanh, già, bệnh, chết…” không đổi nghĩa. |

Hai dòng này `peer_reviewed`, nên theo D38 vẫn giữ `qa_status`. Nhật ký: `sanh` → `sinh` ở `fact_vi`, Pali không đổi.

### 5b. Dấu “…” ở 5 dòng `fact_vi`: đề xuất GIỮ

Cả 5 dòng đều có chỗ lược thật trong `fact_pali` (`…pe…` hoặc `…` của CST), nên “…” khớp với chỗ Pali bị lược. Không cần viết câu thay.

| Dòng | Đoạn Pali có chỗ lược | Đề xuất |
|---|---|---|
| sn35.28#3 | “…Nibbindaṃ virajjati…” và “…bhikkhusahassassa…” (lược danh sách) | GIỮ |
| dc8#3 | “…jātinirodhā…” (lược chuỗi duyên khởi ở giữa) | GIỮ |
| dc10#2 | “…pe…” và “… Katamā ca…” (lược giữa ba học) | GIỮ |
| mn63#1 | “…abyākatame…” (lược trong lời người bị tên) | GIỮ |
| dn22#2 | “Rūpā loke …pe… dhammavicāro…” (lược các trần) | GIỮ |

Không có dòng nào đổi ý. Kết luận cho Thầy: giữ 5 dấu “…”.

### 5c. Ngoài 5 dòng: một dấu “…” trong chú giải

| Mục | Chữ hiện tại → đề xuất | Lý do |
|---|---|---|
| mn28#2 · chu_giai_vi | `…gan…` → `gan, v.v.` | Chú giải liệt kê “tóc, lông, … gan…” ở cuối là “và các phần khác”. Đổi thành “v.v.” giữ nguyên nghĩa, chỉ đổi dấu câu. Phân loại: CƠ HỌC (dấu). Nếu Thầy muốn giữ “…” thì bỏ qua. |

### 5d. Dòng chừa: không đề xuất (D38, đang chấm vòng 7)

- **mn2#2, mn7#1:** không có chỗ lệch nào trong nhóm chữ Việt. Chỉ ghi nhận.
- **dc11#3:** `fact_vi` có “sanh”, nhưng là bản trích nguyên văn bản dịch HT. Thích Minh Châu (D39). Chỉ ghi nhận, sẽ đề xuất sau khi hết vòng 7.

### 5e. Dòng trích nguyên văn bản Minh Châu: giữ chính tả của bản trích

- **dc2#3 · chu_giai_vi:** “…từ bỏ sát sanh…” là câu trích nguyên văn bản dịch HT. Thích Minh Châu (AN 8.39). D39 cho phép giữ nguyên văn và Thầy đã duyệt thẳng dòng này. Vì vậy **không** đổi “sanh” thành “sinh”. Đây là điểm công cụ phải tránh (đã loại trừ trong `NGUYEN_VAN_MC`).

### 5f. Các mục đã kiểm, không lệch

- Niết-bàn: 7 lần, cùng một dạng. Như Lai: 9 lần. Thế Tôn: 5 lần. sa-môn: 14 lần. bà-la-môn: 20 lần. tỳ-khưu: 28 lần, không có “tỷ-kheo” hay “tỳ kheo”, đúng D39.
- Đức Phật: 27 lần, luôn viết hoa. Không có “đức Phật” viết thường.
- Ngoặc kép: 110 lần đều là “ ” cong. Không có ngoặc thẳng ".
- “...” ba chấm: 0 lần.

### 5g. Tổng và cách kiểm lại

- Tổng chỗ cần xem (không tính dòng chừa): **8** = 5 GIỮ + 2 CƠ HỌC (sinh/sanh) + 1 chú giải mn28#2 (CƠ HỌC, dấu).
- Phân loại: **sửa cơ học 3** (sn35.28#2, sn56.11#3, mn28#2), **giữ nguyên 5**, **đổi ý 0**.
- Chạy lại: `python3 tool/kiem_nhat_quan.py --bao-cao docs/review/nhat_quan/CONTENT-029-NHAT-QUAN-VI.md`
- Test: `python3 tool/test_kiem_nhat_quan.py`
