# Pre-Deployment Audit — Spec v2.0 so với code thực tế

> **Ngày:** 2026-12-03 · **Branch:** `arena/fbcf9af0-microgems` · **Commit kiểm tra:** `8834085`
> **Phạm vi:** Đối chiếu [`SPEC_v2.0_DEPLOYMENT.md`](./SPEC_v2.0_DEPLOYMENT.md) với code trong repo `microgems`.
> **Nguyên tắc:** Không thêm feature (D21). Không chấm điểm. Chỉ liệt kê những gì đã kiểm chứng được và những gì chưa.
>
> ✅ **Cập nhật 2026-12-03:** Toàn bộ điểm mở (S1–S3, AC-57, U1, #9) đã được giải trong [`DECISIONS_v2.1.md`](./DECISIONS_v2.1.md). 1.3 và 1.4a đã sửa trong code.

---

## 1. Tóm tắt

| Câu hỏi | Trả lời |
|---|---|
| Spec có làm được ngay không? | Phần **Dev setup / Architecture** — được. Phần **Content** — chưa, đúng như Spec nói (chờ Phase 0). |
| Code hiện tại đạt Phase 1 tới đâu? | 1.5 Offline ✅ phần lớn · 1.1, 1.4 một phần · 1.2 chưa có · 1.3 **đang vi phạm Spec** (xem §3) |
| Launch Criteria đạt bao nhiêu? | **0/9.** Không tiêu chí nào đạt (điều này bình thường ở giai đoạn trước Phase 0). |
| Có lỗi chặn trong Spec không? | Có **4 mâu thuẫn nội bộ** cần Product Owner quyết trước khi lập backlog nội dung (§2). |

---

## 2. Mâu thuẫn nội bộ trong Spec (cần quyết định trước khi code)

| # | Mức | Mâu thuẫn | Tại sao quan trọng | Đề xuất |
|---|---|---|---|---|
| S1 | **HIGH** | Bit mẫu ưu tiên là **Mangala Sutta (Sn 2.4)**, thuộc *Sutta Nipāta* (Tiểu Bộ). Nhưng MVP = **34 Trường Bộ + 15 Trung Bộ**, nên Mangala **không nằm trong 49 Bits** | Bit mẫu, audio pilot và verify học thuật (0.1, 0.2, 2.2) đều làm trên Bit không tính vào tiêu chí launch | Hoặc tính Mangala thành Bit thứ 50 (ngoài 49), hoặc đổi Bit mẫu sang 1 kinh Trường Bộ |
| S2 | **HIGH** | Batch 1+2+3 = 1 + 10 + 5 = **16 Bits**, nhưng launch cần **49 Bits**. Còn **24 kinh Trường Bộ + 15 kinh Trung Bộ = 39 Bits** chưa có batch hay timeline. Đồng thời 5 Dhamma Bits (Batch 3) không tính vào 49 | Với lịch hiện tại, tiêu chí #1 không thể đạt ở Tuần 18 | Thêm Batch 4 (24 DN) + Batch 5 (15 MN) có timeline, hoặc chỉnh lại tiêu chí #1 |
| S3 | MED | Audio 2.5 ghi "15 Bits × 10 levels = 150 clips", nhưng Batch 1–3 có 16 Bits. Tiêu chí #3 chỉ yêu cầu audio **theo Bit**; 2.5 lại yêu cầu audio **theo level**. Với 49 Bits × 10 levels × 2 ngôn ngữ = **980 clips** | Sai lệch khối lượng thu âm khoảng 6 lần | Chốt: audio theo Bit (98 clips) hay theo level (980 clips) |
| S4 | MED | Tiêu đề "Ngày 1 đến Tuần 8", nhưng checklist chạy tới **Tuần 18** | Gây hiểu nhầm về ngày launch | Đổi tiêu đề thành "Tuần 1 đến Tuần 18" |
| S5 | LOW | Spec dùng mã AC-06/07/08/52/53/56/58; code chỉ có AC theo PRD v4.0 (AC-01…AC-57). Không có bảng AC đầy đủ trong repo | Không verify được 1.2/1.3/1.4 có đúng AC hay không | Đưa danh sách AC của PRD v4.0 vào `docs/` |

---

## 3. Phase 1 — Spec so với code

| Task | Spec yêu cầu | Code hiện có | Trạng thái |
|---|---|---|---|
| **1.1 Schema** | `realm`, `citations[]` mỗi level, `qa_status` ∈ {draft, approved, disputed}, đúng **10** IP levels, audio vi + pali | Có `id`, `bit_type`, `pitaka`, `nikaya`, `collection`, `category_id`, IP list (level, fact_vi/pali, citation, citation_full, qa_status, reviewed_by, dispute_note), audio vi/pali. **Thiếu `realm`**. Mỗi level chỉ có **1** citation (không phải mảng). **Không kiểm tra đủ 10 levels**. Dữ liệu mẫu `sn1.1.json` có **1 level** | ⚠️ Một phần |
| **1.2 IP Renderer** | Parent-view text level · Child-view ảnh toàn màn hình + audio · mở khóa level theo 30 views · 500–2000ms | Timing 500–2000ms ✅. Model có `currentIntelligenceLevel` + `reintroduce()` ✅. **`IntelligenceProgramScreen` là placeholder** ("Tính năng đang phát triển"). Child-view chỉ hiện **chữ**, không có ảnh (file ảnh không tồn tại) | ❌ Chưa làm → ✅ **đã làm 2026-12-03** (`88e2bdd`, D32) |
| **1.3 Citation Panel** | Tab riêng cho cha mẹ, **KHÔNG hiển thị trong child session** · `citation_full` + `reviewed_by` + `qa_status` | `ParentIPPanel` đang **hiển thị ngay trong `SessionScreen`** (dưới thẻ của bé). Chỉ hiện fact + citation; không có `reviewed_by`, `qa_status` | ❌ **Vi phạm Spec** |
| **1.4 QA Gate** | Chặn nếu `qa_status != "approved"` · Admin panel đổi `qa_status` | `isProductionReady` và `QAGateService.canRelease` cho qua **cả `peerReviewed`**. Enum có 5 trạng thái (draft, selfChecked, peerReviewed, disputed, approved). **Không có admin panel**. QA gate chỉ kiểm tra ở cấp Bit; các level chưa approved vẫn có thể hiển thị | ⚠️ **Lỏng hơn Spec** |
| **1.5 Offline** | Hive · tích hợp MicroView · starter pack 49 Bits, 80–120MB | Hive 4 box + seed từ assets ✅. Starter pack: **1 Bit**. Chưa tích hợp MicroView | ⚠️ Hạ tầng ✅, nội dung ❌ |

### Ghi chú về 1.4 (cần quyết định)

PRD v4.0 (ghi trong code là AC-57) cho phép `peerReviewed` **hoặc** `approved`. Spec v2.0 (cũng ghi AC-57) chỉ cho `approved`. Hai tài liệu mâu thuẫn trên cùng một mã AC. Theo D-chain, Spec v2.0 mới hơn nên nhiều khả năng là bản đúng. Tuy vậy, việc siết gate sẽ làm thẻ mẫu đang `approved` vẫn chạy được, còn mọi thẻ `peerReviewed` sẽ bị chặn. **Chưa sửa code, chờ xác nhận.**

---

## 4. Launch Criteria — trạng thái thực tế

| # | Tiêu chí | Trạng thái | Bằng chứng |
|---|---|---|---|
| 1 | 49 Bits (34 DN + 15 MN) | ❌ | `assets/data/index.json` có 1 Bit (Sn 1.1 — không phải DN/MN) |
| 2 | 10 IP levels mỗi Bit | ❌ | `sn1.1.json` có 1 level |
| 3 | audio_pali + audio_vi | ❌ | `assets/audio/` chỉ có `abc.mp3` 0 byte |
| 4 | qa_status = approved | ⚠️ | Thẻ mẫu `approved`, nhưng chưa qua QA thật |
| 5 | Verified_Citations_v2.pdf | ❌ | Chưa có (Phase 0.1/3.2) |
| 6 | ≥60FPS offline | ⏳ | Chưa đo. Offline chạy được về kỹ thuật |
| 7 | Cold start < 200ms | ⏳ **Rủi ro** | Chưa đo. Xem §5 |
| 8 | 5 gia đình, completion ≥80% | ❌ | Phase 3.1 |
| 9 | Tích hợp MicroView PRD v4.0 | ❓ | Repo `microview` tách riêng; chưa có quyết định tích hợp |

---

## 5. Những điểm trong Spec mà AI không nên xác nhận "✅"

| # | Điểm | Lý do |
|---|---|---|
| U1 | **Cold start < 200ms** | Với Flutter, chỉ riêng khởi tạo engine trên Android tầm trung thường đã vượt mức này, và Flutter Web còn chậm hơn nhiều. Cần định nghĩa rõ: đo **time-to-first-frame**, **warm start**, hay cold start thật? Nếu là cold start thật, tiêu chí #7 rất có thể không đạt và sẽ chặn launch theo D19 |
| U2 | **"PTS 1913 = public domain ✅"** | Tùy từng nước. Tại Mỹ, sách xuất bản trước 1929 là public domain. Theo luật "đời tác giả + 70 năm" (Anh/EU), thời hạn tính theo năm mất của đồng tác giả cuối cùng — cần học giả/luật sư xác nhận. Đây đúng là việc của task 0.3, không nên đánh dấu ✅ trước |
| U3 | **80–120MB starter pack** | Chưa có file thật để đo. Với Flutter Web, đóng gói 100MB vào assets sẽ khiến lần tải đầu rất nặng, cần chiến lược tải dần |
| U4 | Citation, số kệ, số trang (3 điểm UNVERIFIED của Spec) | Đồng ý với Spec: chỉ học giả Pali mới đóng được |

---

## 6. Việc code nằm trong phạm vi Spec (không phải feature mới)

Các việc dưới đây **thực thi Spec đã lock**, không mở rộng phạm vi. Chưa thực hiện, chờ Product Owner xác nhận:

1. **1.3** — Gỡ `ParentIPPanel` khỏi child session; tạo tab Citation riêng cho cha mẹ (`citation_full` + `reviewed_by` + `qa_status`).
2. **1.4** — Siết gate chỉ cho `approved` (sau khi chốt mâu thuẫn AC-57); lọc thêm theo `qa_status` của từng level.
3. **1.1** — Thêm `realm` vào model/JSON (HiveField mới, tương thích ngược); bổ sung kiểm tra đủ 10 levels khi import.
4. **1.2** — Thay placeholder `IntelligenceProgramScreen` bằng renderer thật. ✅ *(xong 2026-12-03)*
5. **S4** — Sửa tiêu đề Spec (chỉ là tài liệu).

---

## 7. Kết luận

- Spec v2.0 **đủ tốt để bắt đầu Phase 0** (human tasks). Đồng ý với kết luận handoff của Spec.
- Trước khi lập backlog nội dung, cần chốt **S1, S2** (HIGH) vì chúng quyết định tiêu chí #1 có đạt được hay không.
- Code hiện tại là MVP prototype. Sau M0, app build và chạy được trên web, nhưng **có 1 điểm vi phạm Spec (1.3)** và **1 điểm lỏng hơn Spec (1.4)** cần sửa trong Phase 1.
- Tiêu chí #7 (cold start < 200ms) cần định nghĩa lại trước khi chấp nhận D19, nếu không launch có thể bị chặn vĩnh viễn bởi một chỉ số không khả thi.
