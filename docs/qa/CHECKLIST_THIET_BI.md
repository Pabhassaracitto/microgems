# Phiếu đo trên máy thật — `TEST-004-CHECKLIST-THIET-BI` (Plan 3.3 + 3.4)

> **Ai làm:** Thầy — không cần biết lập trình. **Máy đo:** Samsung A52 và Redmi Note 10;
> mỗi máy làm **đủ** phiếu này, ghi kết quả riêng (mục 10).
> **Thời lượng ước tính:** ~15 phút chuẩn bị + **45–60 phút/máy** nếu làm bằng tay
> (không cần máy tính) ≈ **1,5–2 giờ cho cả hai máy**. Nếu có máy tính cài sẵn Flutter
> (số chính thức D27): thêm **~30–45 phút/máy**.
> **Dẫn đo chi tiết bằng máy tính:** [`DO_HIEU_NANG.md`](DO_HIEU_NANG.md) (TEST-002).
> Phiếu này viết **cách không cần máy tính trước**, cách có máy tính sau.
> **Nguyên tắc ghi số (D18):** đo được thì ghi số; không đo được thì ghi **"chưa đo được"**
> kèm lý do — **không tự chấm đạt** bằng cảm giác. Số chấm điểm phải từ **máy thật**;
> **không dùng số emulator/CI** (DO_HIEU_NANG §5).

---

## 1. Bảng mục tiêu — mọi con số cần đo

| # | Chỉ số | Mục tiêu | Nguồn |
|---|---|---|---|
| 1 | Khởi động lạnh (cold start) → khung hình đầu tiên | **≤ 2,0 s** (bản release) | D27 · Plan 3.3 |
| 2 | Khởi động ấm (warm start) | **≤ 500 ms** | D27 · Plan 3.3 |
| 3 | Chuyển thẻ | **60 FPS, không rột khung** (p99 < 16,7 ms; khung > 16 ms ≤ 5%) | D27 · Plan 3.3 · tiêu chí #6 (offline) |
| 4 | Trễ audio so với thẻ (gọi phát → đang phát) | **≤ 50 ms** | D27 · Plan 3.3 · AC-37 |
| 5 | Web — tải lần đầu, không kèm media | **≤ 5 s trên 4G**, media tải dần (Chrome Android) | D27 |
| 6 | Chế độ máy bay: mở đủ **49 Bit** | **49/49 Bit** mở được | Plan 3.4 |
| 7 | Tải tiếp (resume) gói web sau khi mất mạng | **tiếp tục được**, chỉ tải phần thiếu | Plan 3.4 |
| 8 | Dung lượng (app Android hoặc gói web) | **≤ 150 MB** (ngân sách web chặt hơn: 120 MB — WEB-001) | Plan 3.4 |

> Chưa có số đo máy thật → mọi dòng trên vẫn là **"chưa kiểm máy thật"** cho tới khi
> điền bảng kết quả ở mục 10.

---

## 2. Chuẩn bị (một lần, ~15 phút)

### 2.1 Tải APK từ CI — đường dẫn cụ thể

1. Mở: **https://github.com/Pabhassaracitto/microgems/actions/workflows/android-build.yml**
   (tên workflow: **Android debug build**).
2. Chọn **run xanh mới nhất** (nhánh `main` càng tốt) → vào trang run đó.
3. Kéo xuống mục **Artifacts** → tải **`microgems-android-debug-apk`**
   (giữ **7 ngày**; hết hạn thì bấm **Run workflow** → chọn nhánh `main` → chờ build
   xanh ~10–20 phút rồi tải lại).
4. Chuyển file `app-debug.apk` vào điện thoại (cáp USB / Google Drive / gửi qua máy khác).
5. **Ghi lại để điền mục 10:** số run (vd. `#123`), ngày tải, SHA commit hiển thị trên
   trang run.

> **Hai lưu ý quan trọng về đúng bản APK này:**
> 1. Đây là bản **debug** — số khởi động thường **cao hơn** bản release. Ngưỡng D27
>    (≤ 2,0 s) là của **bản release**; nếu đo tay trên bản debug vượt ngưỡng, **chưa vội
>    kết luận** — đo lại bằng cách có máy tính (mục 3.2, 4.2) rồi mới chốt.
> 2. Bản này **chưa bật cờ xem trước nội dung** → app chỉ hiện Bit đã `approved`
>    (gói nội dung hiện **mới 1/154 sự thật `approved`**) → nhiều khả năng app báo
>    **"chưa có thẻ"**, **không thấy đủ 49 Bit**. Gặp vậy: **bỏ qua phần offline**,
>    làm **mục 8.4** (bản bật cờ) rồi quay lại mục 8.

### 2.2 Cài APK (từng bước)

1. Mở file `app-debug.apk` (app **Tệp** / **Tải về** / **Chrome**).
2. Bấm **Cài đặt**.
3. Nếu máy báo *"Vì lý do bảo mật, thiết bị không cho cài ứng dụng từ nguồn này"*:
   - **Samsung A52:** bấm **Cài đặt** ngay trong hộp thoại → bật
     **Cho phép từ nguồn này**. (Hoặc: Cài đặt → *Bảo mật* →
     *Cài đặt ứng dụng không rõ nguồn* → chọn app đã mở file → bật.)
   - **Redmi Note 10:** bấm **Cài đặt** → bật **Ngại cài đặt từ nguồn này**
     (Cài đặt → *Bảo mật* → *Cài đặt ứng dụng không rõ nguồn* → bật cho app đã mở
     file). Có cảnh báo "nguy hiểm" thì chờ 10 giây rồi bấm **Vẫn cài đặt**.
4. Bấm **Cài đặt** → **Xong**. Icon **microgems** hiện trên màn hình chính.

### 2.3 Bật Tùy chọn nhà phát triển (cần cho mục 5 và cách đo có máy tính)

*Cần cho: thanh GPU (mục 5), USB debugging (mục 3.2/4.2/5.3). Không cần nếu Thầy chỉ
dùng đồng hồ bấm giờ.*

- **Samsung A52 (One UI):** Cài đặt → **Giới thiệu điện thoại** → **Thông tin phần mềm**
  → bấm **Số bản dựng** 7 lần → *"Đã bật chế độ nhà phát triển"* → quay lại **Cài đặt**
  → **Tùy chọn nhà phát triển** (dưới cùng danh sách).
- **Redmi Note 10 (MIUI):** Cài đặt → **Giới thiệu điện thoại** → bấm **Phiên bản MIUI**
  7 lần → *"Bạn đã trở thành nhà phát triển"* → Cài đặt → **Tùy chọn bổ sung**
  → **Tùy chọn nhà phát triển**.
- Trong Tùy chọn nhà phát triển: bật **Gỡ lỗi USB** (*USB debugging*) nếu dùng máy tính.
  **Không đổi** các thanh *Thời gian hoạt hình* (Animation scales) — để mặc định;
  nếu máy đang đặt khác mặc định thì ghi vào cột ghi chú.

### 2.4 Ghi thông tin máy (điền vào mục 10)

| Thông tin | Samsung A52 | Redmi Note 10 |
|---|---|---|
| Phiên Android / One UI / MIUI (Cài đặt → Giới thiệu điện thoại) | | |
| APK: số run CI + ngày tải (+ SHA) | | |
| Ngày đo | | |

---

## 3. Khởi động lạnh (cold start) — mục tiêu **≤ 2,0 s**

### 3.1 Cách không cần máy tính — mỗi máy **5 lần, lấy trung bình 5 lần**

**Cách A — đồng hồ bấm giờ (làm được ngay):**
1. Cài đặt → Ứng dụng → **microgems** → **Buộc dừng** (*Force stop*).
2. Về màn hình chính: một tay đặt ngón trên icon **microgems**, tay kia giữ đồng hồ bấm
   giờ (dùng máy khác hoặc máy tính).
3. Bấm icon **và** bấm giờ cùng lúc → **dừng giờ khi màn hình app hiện đủ** (thấy nội
   dung Dashboard, hết màn hình trắng / logo).
4. Ghi số. Lặp **5 lần** — mỗi lần nhớ **Buộc dừng** trước (app còn mở thì đo sai).
5. **Lấy trung bình 5 lần** → quy ra giây (1 chữ số thập phân).

**Cách B — quay màn hình (chính xác hơn, làm 1 lần đối chiếu):**
1. Bật quay màn hình (thanh thông báo → biểu tượng *Quay màn hình*); nếu máy cho chọn
   fps thì đặt **60 fps** — máy chỉ quay được 30 fps thì ghi rõ "30 fps".
2. Trong lúc quay: **Buộc dừng** app rồi bấm icon app.
3. Xem lại video, tua chậm: **đếm số khung hình** từ lúc ngón tay chạm icon tới lúc
   màn hình app hiện.
4. **Giây = số khung ÷ 60** (hoặc ÷ 30 nếu quay 30 fps). Ghi: `__ khung = __ s`.

### 3.2 Cách có máy tính — **số chính thức D27** (bản release, theo DO_HIEU_NANG §3)

Cần cáp USB + Gỡ lỗi USB (mục 2.3) + máy tính đã cài Flutter:

```bash
flutter build apk --release                          # build 1 lần
adb install -r build/app/outputs/flutter-apk/app-release.apk

PKG=com.example.microgems
ACT=$PKG/.MainActivity
# COLD START — lặp 5 lần, mỗi lần force-stop trước:
adb shell am force-stop $PKG
adb shell am start -W -n $ACT | grep TotalTime       # ← ghi số này (ms)
```

**Lấy trung bình 5 lần** (ms → giây). Đối chiếu thêm bằng
`flutter run --profile --trace-startup` → đọc `timeToFirstFrameMicros / 1000`
(DO_HIEU_NANG §3 cách B), chạy 2–3 lần rồi lấy trung bình.

### 3.3 Cách ghi

Ghi **cả 5 số + trung bình** vào mục 10. Số > 2,0 s trên bản **debug** → ghi số đó
nhưng để cột ĐẠT/KHÔNG **chờ số bản release** (3.2) rồi mới chốt.

---

## 4. Khởi động ấm (warm start) — mục tiêu **≤ 500 ms**

> 500 ms ngắn hơn phản xạ tay (sai số ~100–200 ms) nên **đồng hồ bấm giờ chỉ là ước
> lượng** — cách quay màn hình tin được hơn. Làm mỗi máy **5 lần, lấy trung bình**.

### 4.1 Cách không cần máy tính

**Cách A (khuyến nghị) — quay màn hình 60 fps:**
1. Mở app cho sẵn (đang ở Dashboard) → bấm **Home** (KHÔNG vuốt xoá app, KHÔNG buộc dừng).
2. Trong lúc quay màn hình: bấm icon **microgems** → dừng khi app hiện lại.
3. Xem lại video: đếm khung từ lúc chạm icon → **ms = khung ÷ 60 × 1000**.
   Làm **5 lần**, **lấy trung bình**.

**Cách B — đồng hồ bấm giờ:** y như cách A nhưng bấm Home rồi mở lại bằng icon;
ghi 5 số, lấy trung bình, đánh dấu **"ước lượng"**.

### 4.2 Cách có máy tính — số chính thức (DO_HIEU_NANG §3)

```bash
adb shell input keyevent KEYCODE_HOME             # app về nền, KHÔNG force-stop
adb shell am start -W -n $ACT | grep TotalTime    # ← ghi (ms)
```

**5 lần, lấy trung bình.** Chắc ăn hơn: sau mỗi lần warm xong mới force-stop rồi đo
lại cold (đã hướng dẫn trong DO_HIEU_NANG §3).

---

## 5. Chuyển thẻ 60 FPS — mục tiêu **không rột khung**

### 5.1 Cách không cần máy tính — thanh "Hiển thị cập nhật GPU / Profile HWUI"

1. Vào **Tùy chọn nhà phát triển** (mục 2.3) → tìm tên gần đúng: **"Hiển thị cập nhật
   GPU"** / **"Profile GPU rendering"** / **"Profile HWUI rendering"** (tên hơi khác
   giữa Samsung và Xiaomi) → chọn **"Bật khi đang hiển thị trên màn hình"**
   (*On screen as bars*). Không tìm thấy mục này → ghi "không có mục" và dùng cách 5.2.
2. **Bật chế độ máy bay** — tiêu chí #6 yêu cầu phiên học **offline**; nếu đang có mạng
   thì vẫn đo được nhưng phải ghi rõ "đo khi có mạng".
3. Mở app → chạy **1 phiên học bé** (Dashboard → **Bắt đầu buổi 1**) → để app tự lật
   hết thẻ tới màn *Buổi học đã hoàn thành*.
4. Quan sát dải **thanh màu dưới đáy màn hình**: **mọi thanh nằm dưới vạch xanh 16 ms**
   → đạt. Có thanh vượt vạch → ghi **"có khung vượt"** + **chụp ảnh màn hình** làm bằng chứng.
5. Làm **1 lần/máy**; thấy vượt thì làm **lần 2** để chắc (hiện tượng có thể chập chờn).

### 5.2 (Dự phòng) Quay màn hình 60 fps

Quay 1 phiên học ở 60 fps → xem lại file video: đoạn nào **thấy giật** → ghi
"có giật ở đoạn __" + giữ file video.

### 5.3 Cách có máy tính — số chính thức (DO_HIEU_NANG §2)

```bash
flutter drive --profile --no-dds \
  --dart-define=MICROGEMS_CONTENT_PREVIEW=true \
  --driver=test_driver/hieu_nang_driver.dart \
  --target=integration_test/hieu_nang_test.dart
```

Đọc `build/hieu_nang/hieu_nang.json` → `tom_tat_khung_hinh.phien_hoc_be`:

- **ĐẠT** khi: `build_p99_ms` < 16,7 **và** `raster_p99_ms` < 16,7 **và**
  `khung_gt_16ms / so_khung × 100` ≤ **5%**.
- Ghi: `build p99 = __ ms · raster p99 = __ ms · khung >16 ms = __/__ = __%`.
- Thấy khoá `*_loi` → chạy lại đúng lệnh trên (DO_HIEU_NANG §2 và §6).

> `tool/chay_do_hieu_nang.sh` là bản tự động hoá của cùng công cụ, chạy trên
> **emulator CI** (build debug, **không đặt ngưỡng**) — **không dùng số đó để chấm**
> (DO_HIEU_NANG §5). Máy thật + `--profile` mới là số chính thức.

---

## 6. Trễ audio — mục tiêu **≤ 50 ms**

- **Không đo chính xác được bằng tay.** Cách chính: máy tính — cùng lệnh với mục 5.3,
  đọc `build/hieu_nang/audio_lag.json` → khóa **`goi_phat_toi_dang_phat_ms`**
  (gọi phát → đang phát):
  - `trang_thai = ok` → ghi số (ms);
  - khác `ok` → ghi **"không đo được"** + lý do, chạy lại tối đa **3 lần**.
- **Không có máy tính:** ghi **"chưa đo được"** (D18). Có thể ghi nhận xét nghe tay
  (trễ rõ / không rõ) ở cột ghi chú, nhưng **không chấm ĐẠT** bằng cảm giác.

---

## 7. Web tải lần đầu — mục tiêu **≤ 5 s trên 4G** (Chrome Android, không kèm media)

1. Tắt **Wi-Fi**, bật **dữ liệu di động (4G)**.
2. Mở **Chrome** → gõ `https://pabhassaracitto.github.io/microgems/` → bấm **Enter**
   và bấm giờ **cùng lúc**.
3. Dừng giờ khi **trang hiện đủ nội dung** (thấy màn hình chính / thẻ) — **không** chờ
   ảnh/audio tải hết (D27: media tải dần).
4. **3 lần** (đóng tab giữa các lần), **lấy trung bình**, ghi cả 3 số. 4G yếu hoặc lúc
   đo bị ngắt → ghi "4G yếu" và đo lại.

> Trang GitHub Pages là bản **xem trước** (có băng cảnh báo "chưa kiểm duyệt") — đúng
> như vậy, không phải lỗi. Bản này **đã bật nội dung xem trước** nên dùng được cho
> mục 8 (phần web).
> Safari iOS (Plan 3.4) cần máy iPhone — ngoài phiếu này; ghi "chưa kiểm (cần iPhone)".

---

## 8. Offline — Plan 3.4 (mỗi máy ~15–20 phút)

### 8.1 Chuẩn bị (vẫn còn ONLINE)

1. Mở app → Dashboard → **Thêm mục học** → thêm cả **4 mục**:
   🪷 *Kinh nền tảng* (10 Bit) · 📖 *Trung Bộ (Majjhima)* (15) ·
   📚 *Trường Bộ (Dīgha)* (10) · ☸️ *Khái niệm Pháp học* (14) — **đủ 49 Bit** (máy cho thêm tối đa 10 mục).
2. Kiểm thẻ mỗi mục hiện **"__ bài (bản xem trước)"**.
   - Nếu hiện **"Đang chờ kiểm duyệt nội dung"** / **"0 bài"** → **bản APK chưa bật cờ
     xem trước** → làm **mục 8.4** rồi quay lại đây.
3. Bấm thử biểu tượng **📖 (Nguồn & trích dẫn)** bên phải mỗi mục học để xem danh sách
   Bit — biết chỗ cần mở khi đang máy bay.

### 8.2 Mở đủ 49 Bit khi bật chế độ máy bay (app Android)

1. Bật **Chế độ máy bay**: kéo thanh thông báo xuống → chạm biểu tượng **Máy bay**
   (Samsung: Cài đặt → Kết nối → Chế độ máy bay · Xiaomi: Cài đặt → Kết nối & chia sẻ → Chế độ máy bay). Kiểm **Wi-Fi và sóng di động đều tắt**.
2. Mở app → từng mục học → bấm **📖 Nguồn & trích dẫn** → danh sách Bit hiện ra.
3. Với **mỗi Bit trong danh sách 49** (mục 8.5): bấm vào Bit → bảng mở ra thấy **đủ chữ**
   (tên Pali + tiếng Việt + trích dẫn) → đánh dấu **✓**; không mở được / báo lỗi /
   trống → **✗** + ghi ngắn lý do.
4. **Audio:** quay lại Dashboard → **Bắt đầu buổi 1** → lật thẻ; Bit nào thấy tên và
   **nghe audio phát ra** → ✓ ở cột Audio; Bit chưa tới lượt → ghi **–** (chưa kiểm
   audio của Bit đó). *Trên Android mọi âm thanh nằm trong APK — lật tới Bit nào thì
   phải nghe được Bit đó, kể cả khi đang máy bay.*
5. Làm hết **trong lúc vẫn bật máy bay**. Ghi: **__ / 49 Bit mở được**.

### 8.3 Tải gói + tải tiếp trên web (Chrome Android)

1. **ONLINE** (bật Wi-Fi): mở `https://pabhassaracitto.github.io/microgems/` → trên
   Dashboard có thẻ **"Dùng offline: x/y tệp · z MB"** (hoặc *"Gói 49 Bit dùng offline"*)
   → bấm nút **Tải** → thấy số tệp tăng dần.
2. Khi đang tải (khoảng **nửa chừng**), bật **Chế độ máy bay** → tải dừng → thẻ hiện
   **"Đã tạm dừng. Có thể bấm Tiếp tục khi có mạng."** → ghi số tệp lúc dừng: **__ / __**.
3. Tắt máy bay → bấm **Tiếp tục** → chờ nút đổi thành **"Đã tải"** → ghi:
   **tổng __ tệp · __ MB**.
   - **Tải tiếp ĐẠT** nếu sau khi có mạng lại nó **chỉ tải phần còn thiếu** và chạy tới
     cùng. Báo lỗi / phải tải lại từ đầu → ghi **✗** + mô tả.
4. Bật lại **Chế độ máy bay** → vuốt **tải lại trang** → app phải mở được → vào thử
   vài Bit, bấm phát audio đã tải → ghi: app mở được ☐ · audio phát được ☐.
5. Tắt máy bay.
6. *(Tùy chọn — tải tiếp sau khi đóng tab)*: có mạng, bấm **Tải**, **đóng tab** giữa
   chừng → mở lại trang → nút phải hiện **"Tiếp tục"** (không tải lại từ đầu).

### 8.4 Bản APK bật cờ xem trước (cần cho mục 8.2 nếu app báo "chưa có thẻ")

- **Cách có máy tính** (máy đã cài Flutter, làm 1 lần): trên máy tính, trong thư mục
  nguồn dự án:

  ```bash
  flutter build apk --debug --dart-define=MICROGEMS_CONTENT_PREVIEW=true
  ```

  rồi cài `build/app/outputs/flutter-apk/app-debug.apk` như mục 2.2 (bật Gỡ lỗi USB
  nếu cài qua `adb install -r`). Bản này hiện đủ 49 Bit (đánh dấu *"bản xem trước"*).
- **Không có máy tính:** báo lại cho con/HUB để lấy bản APK đã bật cờ (xem mục 9).

### 8.5 Danh sách 49 Bit để đánh dấu (mỗi máy điền 1 lần)

| # | Bit | Tên Việt | Mở được (✓/✗) | Audio (✓/✗/–) | Ghi chú |
|---|---|---|---|---|---|
| A1 ★ | Sn 2.4 | Kinh Hạnh Phúc (Điềm Lành) | | | |
| A2 | SN 56.11 | Kinh Chuyển Pháp Luân | | | |
| A3 | SN 22.59 | Kinh Vô Ngã Tướng | | | |
| A4 | SN 35.28 | Kinh Lửa Cháy | | | |
| A5 | Sn 2.1 | Kinh Châu Báu (Tam Bảo) | | | |
| A6 | Sn 1.8 | Kinh Từ Bi | | | |
| A7 | AN 3.65 | Kinh Kālāma | | | |
| A8 | Sn 1.1 | Kinh Rắn | | | |
| A9 | Sn 1.6 | Kinh Bại Vong | | | |
| A10 | AN 10.60 | Kinh Girimānanda | | | |
| B1 | DN 1 | Kinh Phạm Võng | | | |
| B2 | DN 2 | Kinh Sa-môn Quả | | | |
| B3 | DN 11 | Kinh Kiên Cố | | | |
| B4 | DN 13 | Kinh Tam Minh | | | |
| B5 | DN 15 | Kinh Đại Duyên | | | |
| B6 | DN 16 | Kinh Đại Bát-niết-bàn | | | |
| B7 | DN 22 | Kinh Đại Niệm Xứ | | | |
| B8 | DN 26 | Kinh Chuyển Luân Thánh Vương Sư Tử Hống | | | |
| B9 | DN 27 | Kinh Khởi Thế Nhân Bổn | | | |
| B10 | DN 31 | Kinh Giáo Thọ Thi-ca-la-việt | | | |
| C1 | MN 2 | Kinh Tất Cả Lậu Hoặc | | | |
| C2 | MN 7 | Kinh Ví Dụ Tấm Vải | | | |
| C3 | MN 9 | Kinh Chánh Tri Kiến | | | |
| C4 | MN 10 | Kinh Niệm Xứ | | | |
| C5 | MN 18 | Kinh Mật Hoàn | | | |
| C6 | MN 21 | Kinh Ví Dụ Cái Cưa | | | |
| C7 | MN 22 | Kinh Ví Dụ Con Rắn | | | |
| C8 | MN 26 | Kinh Thánh Cầu | | | |
| C9 | MN 28 | Đại Kinh Ví Dụ Dấu Chân Voi | | | |
| C10 | MN 61 | Kinh Giáo Giới La-hầu-la ở Rừng Am-bà-la | | | |
| C11 | MN 63 | Tiểu Kinh Mālunkyāputta | | | |
| C12 | MN 86 | Kinh Aṅgulimāla | | | |
| C13 | MN 118 | Kinh Nhập Tức Xuất Tức Niệm | | | |
| C14 | MN 131 | Kinh Nhất Dạ Hiền Giả | | | |
| C15 | MN 135 | Tiểu Kinh Nghiệp Phân Biệt | | | |
| D1 | Khp 1 | Tam Bảo và Quy y | | | |
| D2 | AN 8.39 | Ngũ Giới | | | |
| D3 | AN 8.41 | Bát Quan Trai Giới | | | |
| D4 | SN 56.11 | Tứ Diệu Đế | | | |
| D5 | SN 45.8 | Bát Chánh Đạo | | | |
| D6 | SN 22.59, AN 3.136 | Ba Đặc Tính | | | |
| D7 | SN 22.48 | Ngũ Uẩn | | | |
| D8 | SN 12.1, DN 15 | Thập Nhị Nhân Duyên | | | |
| D9 | AN 6.63, MN 135 | Nghiệp | | | |
| D10 | AN 3.88 | Tam Học: Giới – Định – Tuệ | | | |
| D11 | DN 13, AN 3.65 | Tứ Vô Lượng Tâm | | | |
| D12 | SN 46.55 | Năm Triền Cái | | | |
| D13 | SN 46, MN 118 | Thất Giác Chi | | | |
| D14 | Buddhavaṃsa | Mười Ba-la-mật | | | |

### 8.6 Dung lượng — mục tiêu **≤ 150 MB**

- **App Android:** Cài đặt → Ứng dụng → **microgems** → **Bộ nhớ** (Storage, có nơi ghi *Bộ nhớ & cache*) →
  ghi *Dung lượng* (hoặc *Tổng dung lượng*): **__ MB** → so **≤ 150 MB**.
- **Gói web:** số MB ở mục 8.3 bước 3: **__ MB** → so **≤ 150 MB**
  (tham chiếu: gói web hiện ~59 MB theo WEB-001; ngân sách web chặt hơn là 120 MB).

---

## 9. Việc thiếu / cần HUB (ghi lại, không tự làm ngoài phiếu)

1. **APK CI chưa bật cờ xem trước** → không đo được offline 49 Bit bằng APK từ CI.
   Cần artifact APK bật `MICROGEMS_CONTENT_PREVIEW=true` (đề xuất đã ghi trong PR).
2. **APK CI chỉ có bản debug** — D27 cold start yêu cầu **release** → cần bản release
   APK trong CI, hoặc đo bằng máy tính (mục 3.2).
3. **Safari iOS** (Plan 3.4) cần máy iPhone — chưa có máy, ghi "chưa kiểm".

---

## 10. Bảng kết quả — điền cho MỖI máy

### Máy 1 — Samsung A52

| Thông tin | Ghi |
|---|---|
| Android / One UI | |
| APK: số run CI + ngày tải (+ SHA) | |
| Ngày đo | |

| # | Chỉ số | Ngưỡng | Số đo (ghi tay) | ĐẠT? |
|---|---|---|---|---|
| 1 | Cold start — 5 lần (ms) | ≤ 2,0 s | ___ / ___ / ___ / ___ / ___ → TB **___ s** | ☐ |
| 2 | Warm start — 5 lần (ms) | ≤ 500 ms | ___ / ___ / ___ / ___ / ___ → TB **___ ms** | ☐ |
| 3a | Chuyển thẻ — thanh GPU (offline) | mọi thanh < 16 ms | ☐ dưới vạch ☐ có thanh vượt (ảnh ___) | ☐ |
| 3b | Chuyển thẻ — p99 build / raster / khung>16ms *(nếu có máy tính)* | < 16,7 ms & ≤ 5% | ___ / ___ / ___% | ☐ |
| 4 | Trễ audio | ≤ 50 ms | ___ ms (trang_thai: ___) — hoặc **chưa đo được** | ☐ |
| 5 | Web 4G tải lần đầu — 3 lần (s) | ≤ 5 s | ___ / ___ / ___ → TB **___ s** | ☐ |
| 6 | Offline máy bay — 49 Bit | 49/49 | **___/49** mở được (Bit thiếu: ___) | ☐ |
| 7 | Tải tiếp gói web | tiếp tục được | dừng tại ___/___ tệp → xong ___ tệp · ___ MB | ☐ |
| 8a | Dung lượng app (Cài đặt → Bộ nhớ) | ≤ 150 MB | **___ MB** | ☐ |
| 8b | Dung lượng gói web | ≤ 150 MB | **___ MB** | ☐ |

### Máy 2 — Redmi Note 10

| Thông tin | Ghi |
|---|---|
| Android / MIUI | |
| APK: số run CI + ngày tải (+ SHA) | |
| Ngày đo | |

| # | Chỉ số | Ngưỡng | Số đo (ghi tay) | ĐẠT? |
|---|---|---|---|---|
| 1 | Cold start — 5 lần (ms) | ≤ 2,0 s | ___ / ___ / ___ / ___ / ___ → TB **___ s** | ☐ |
| 2 | Warm start — 5 lần (ms) | ≤ 500 ms | ___ / ___ / ___ / ___ / ___ → TB **___ ms** | ☐ |
| 3a | Chuyển thẻ — thanh GPU (offline) | mọi thanh < 16 ms | ☐ dưới vạch ☐ có thanh vượt (ảnh ___) | ☐ |
| 3b | Chuyển thẻ — p99 build / raster / khung>16ms *(nếu có máy tính)* | < 16,7 ms & ≤ 5% | ___ / ___ / ___% | ☐ |
| 4 | Trễ audio | ≤ 50 ms | ___ ms (trang_thai: ___) — hoặc **chưa đo được** | ☐ |
| 5 | Web 4G tải lần đầu — 3 lần (s) | ≤ 5 s | ___ / ___ / ___ → TB **___ s** | ☐ |
| 6 | Offline máy bay — 49 Bit | 49/49 | **___/49** mở được (Bit thiếu: ___) | ☐ |
| 7 | Tải tiếp gói web | tiếp tục được | dừng tại ___/___ tệp → xong ___ tệp · ___ MB | ☐ |
| 8a | Dung lượng app (Cài đặt → Bộ nhớ) | ≤ 150 MB | **___ MB** | ☐ |
| 8b | Dung lượng gói web | ≤ 150 MB | **___ MB** | ☐ |

**Ghi chú / lỗi gặp / ảnh chụp màn hình:** _(đính kèm)_

> Điền xong thì gửi kết quả (hay ảnh bảng) cho con/HUB — HUB chép vào
> [`KET_QUA_THIET_BI.md`](KET_QUA_THIET_BI.md). Chưa đo phần nào → giữ nguyên
> **"chưa kiểm máy thật"**, không chấm đạt (D18).
