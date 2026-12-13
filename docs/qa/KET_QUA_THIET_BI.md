# KẾT QUẢ đo máy thật — mẫu ghi (`TEST-004-CHECKLIST-THIET-BI`)

> **Trạng thái hiện tại: chưa đo — chưa kiểm máy thật.**
> File này là **mẫu trống**: Thầy điền số theo mục 1 rồi gửi cho agent/HUB; HUB chép
> kết quả vào mục 2 khi nhận. Cách đo: [`CHECKLIST_THIET_BI.md`](CHECKLIST_THIET_BI.md).
> Chỗ chưa đo được → ghi **"chưa đo được"**, **không chấm đạt** (D18). Số emulator/CI
> không dùng để chấm (DO_HIEU_NANG §5).

---

## 1. Câu trả lời mẫu — Thầy chỉ cần điền số (copy đoạn này gửi đi)

**Máy 1 — Samsung A52** (Android `____`, APK run CI `#____`, đo ngày `____`):

1. Khởi động lạnh — trung bình 5 lần: `____ s` (≤ 2,0 s) → ĐẠT ☐ / KHÔNG ĐẠT ☐ / chưa đo được ☐
2. Khởi động ấm — trung bình 5 lần: `____ ms` (≤ 500 ms) → ĐẠT ☐ / KHÔNG ĐẠT ☐ / chưa đo được ☐
3. Chuyển thẻ 60 FPS: thanh GPU dưới vạch ☐ / có khung vượt (ảnh đính kèm) ☐ —
   số chính thức (nếu có máy tính): build p99 `____ ms`, raster p99 `____ ms`,
   khung >16 ms `____%` → ĐẠT ☐ / KHÔNG ☐
4. Trễ audio: `____ ms` → ĐẠT ☐ / KHÔNG ☐ / **chưa đo được** ☐
5. Web tải lần đầu 4G — trung bình 3 lần: `____ s` (≤ 5 s) → ĐẠT ☐ / KHÔNG ☐ / chưa đo được ☐
6. Offline máy bay (49 Bit): mở được `____/49`, audio kiểm được `____` Bit →
   đủ 49 ☐ / thiếu ☐ (Bit thiếu: `____`)
7. Tải tiếp gói web: được ☐ / không ☐ — lúc dừng `____/____` tệp → xong `____ tệp · ____ MB`
8. Dung lượng: app `____ MB` · gói web `____ MB` → ≤ 150 MB ☐ / vượt ☐
   Ghi chú / ảnh: `____`

**Máy 2 — Redmi Note 10** (Android `____`, APK run CI `#____`, đo ngày `____`):

1. Khởi động lạnh — trung bình 5 lần: `____ s` → ĐẠT ☐ / KHÔNG ĐẠT ☐ / chưa đo được ☐
2. Khởi động ấm — trung bình 5 lần: `____ ms` → ĐẠT ☐ / KHÔNG ĐẠT ☐ / chưa đo được ☐
3. Chuyển thẻ 60 FPS: thanh GPU dưới vạch ☐ / có khung vượt ☐ — số chính thức
   (nếu có máy tính): build p99 `____ ms`, raster p99 `____ ms`, khung >16 ms `____%`
   → ĐẠT ☐ / KHÔNG ☐
4. Trễ audio: `____ ms` → ĐẠT ☐ / KHÔNG ☐ / **chưa đo được** ☐
5. Web tải lần đầu 4G — trung bình 3 lần: `____ s` → ĐẠT ☐ / KHÔNG ☐ / chưa đo được ☐
6. Offline máy bay (49 Bit): mở được `____/49`, audio kiểm được `____` Bit →
   đủ 49 ☐ / thiếu ☐ (Bit thiếu: `____`)
7. Tải tiếp gói web: được ☐ / không ☐ — lúc dừng `____/____` tệp → xong `____ tệp · ____ MB`
8. Dung lượng: app `____ MB` · gói web `____ MB` → ≤ 150 MB ☐ / vượt ☐
   Ghi chú / ảnh: `____`

**Phát hiện lạ / lỗi gặp (nếu có):** `____`

*(Danh sách 49 Bit đánh dấu từng Bit: điền trực tiếp vào CHECKLIST mục 8.5 rồi gửi kèm.)*

---

## 2. Bảng chép cho HUB (HUB điền khi Thầy gửi kết quả)

| # | Chỉ số | Ngưỡng | Samsung A52 | Đạt? | Redmi Note 10 | Đạt? | Ghi chú |
|---|---|---|---|---|---|---|---|
| 0 | Android · APK (run CI, ngày) | — | | | | | |
| 1 | Cold start TB (5 lần) | ≤ 2,0 s | | ☐/☐ | | ☐/☐ | |
| 2 | Warm start TB (5 lần) | ≤ 500 ms | | ☐/☐ | | ☐/☐ | |
| 3a | Chuyển thẻ — thanh GPU (offline) | không rột khung | | ☐/☐ | | ☐/☐ | |
| 3b | Chuyển thẻ — p99 build/raster, khung>16 ms | < 16,7 ms & ≤ 5% | | ☐/☐ | | ☐/☐ | |
| 4 | Trễ audio | ≤ 50 ms | | ☐/☐ | | ☐/☐ | |
| 5 | Web tải lần đầu 4G TB (3 lần) | ≤ 5 s | | ☐/☐ | | ☐/☐ | |
| 6 | Offline máy bay — 49 Bit | 49/49 | | ☐/☐ | | ☐/☐ | |
| 7 | Tải tiếp (resume) | tiếp tục được | | ☐/☐ | | ☐/☐ | |
| 8a | Dung lượng app | ≤ 150 MB | | ☐/☐ | | ☐/☐ | |
| 8b | Dung lượng gói web | ≤ 150 MB | | ☐/☐ | | ☐/☐ | |

- **Kết luận Plan 3.3 (D27):** chưa kiểm máy thật
- **Kết luận Plan 3.4:** chưa kiểm máy thật *(phần web — offline reload, resume,
  Range 206 — đã kiểm bằng Chromium headless trong CI `web-e2e.yml`; phần máy thật
  còn thiếu: Android chế độ máy bay, Safari iOS)*
- Người đo: Thầy · Phiếu: [`CHECKLIST_THIET_BI.md`](CHECKLIST_THIET_BI.md) ·
  Cập nhật lần cuối: ____ / ____ / 2026

---

## 3. Ghi chú cho HUB

- Giữ nguyên **"chưa kiểm máy thật"** cho mọi dòng chưa có số đo; không suy diễn từ
  số emulator/CI hay từ cảm giác (D18, DO_HIEU_NANG §5).
- Số **bản debug** (APK CI) chỉ là ước lượng; dòng 1–2 chỉ chốt ĐẠT/KHÔNG bằng số
  **release** (cách có máy tính, CHECKLIST mục 3.2/4.2).
- Đề xuất cho HUB (xem CHECKLIST mục 9): artifact APK bật cờ xem trước; APK release
  trong CI; Safari iOS khi có máy iPhone.
