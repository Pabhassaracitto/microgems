# Dẫn đo hiệu năng D27 + 60 FPS — TEST-002-HIEU-NANG

Tài liệu này đủ để Thầy tự đo mà không cần hỏi lại. **Mọi số chấm điểm phải lấy
từ máy thật ở chế độ `profile`** — emulator và CI chỉ giữ công cụ chạy tốt
(workflow `hieu-nang.yml` chạy debug, **không đặt ngưỡng**, annotation ghi rõ).

Ngưỡng D27 (Samsung A52 / Redmi Note 10):

| Chỉ số | Mục tiêu |
|---|---|
| Cold start → khung hình đầu tiên | ≤ 2,0 s (release) |
| Warm start | ≤ 500 ms |
| Chuyển thẻ | 60 FPS, không rột khung |
| Độ trễ audio so với thẻ | ≤ 50 ms |

---

## 1. Chuẩn bị (một lần)

1. **Máy:** Android thật (D27 nêu Samsung A52 / Redmi Note 10), bật **USB
   debugging**, cắm cáp vào máy tính.
2. **Máy tính:** cài Flutter stable + Android SDK, `flutter doctor` xanh phần
   Android (kèm `flutter doctor --android-licenses` nếu bị nhắc).
3. **Lấy mã + cài dependency:**

   ```bash
   git pull
   flutter pub get
   ```

4. **Cờ nội dung (bắt buộc):** gói nội dung hiện **chưa có Bit nào `approved`**
   (đang chờ học giả duyệt) nên mặc định buổi học/ôn sẽ báo "chưa có thẻ".
   Mọi lệnh dưới đây đều kèm `--dart-define=MICROGEMS_CONTENT_PREVIEW=true`
   — chỉ là cờ compile-time, bản **release chính thức không bao giờ** bật cờ
   này; số đo không đổi nội dung/đồ họa nên vẫn dùng để chấm.

---

## 2. Đo phiên học + phiên ôn + audio lag (một lệnh)

```bash
flutter drive --profile --no-dds \
  --dart-define=MICROGEMS_CONTENT_PREVIEW=true \
  --driver=test_driver/hieu_nang_driver.dart \
  --target=integration_test/hieu_nang_test.dart
```

Ý nghĩa từng cờ:

- `--profile` — **bắt buộc** để số khung hình tin được (debug thì chậm hơn
  thật rất nhiều).
- `--no-dds` — cho phép `traceAction` nối VM service ghi timeline. Nếu thiếu
  cờ này, timeline có thể không ghi được (test vẫn chạy, trong JSON sẽ có khoá
  `*_loi` nói rõ).
- `--dart-define=…preview` — xem mục 1.4.

**Lệnh tự làm gì** (không cần thao tác tay, cứ để chạy):

1. **Phiên học bé:** vào Dashboard → bấm "Bắt đầu buổi 1" → để app tự lật hết
   thẻ của một phiên (10 thẻ tên mục "Kinh nền tảng", nhịp 800 ms/thẻ) tới
   màn *Buổi học đã hoàn thành*.
2. **Phiên ôn Hành giả:** hồ sơ cư sĩ với 10 thẻ ôn đã đến hạn → lật từng thẻ
   rồi đánh giá **Nhớ** tới khi hiện *Sādhu! Phiên ôn hoàn tất*.
3. **Audio lag:** nạp clip tên `snp2.4`, bấm giờ từ lúc **gọi phát** tới lúc
   player **báo đang phát** (D27 ≤ 50 ms).

**Kết quả** nằm ở `build/hieu_nang/`:

| File | Nội dung |
|---|---|
| `hieu_nang.json` | File tổng: metadata + `tom_tat_khung_hinh` + toàn bộ dữ liệu |
| `perf_phien_hoc_be.json` | Tóm tắt khung hình phiên học bé |
| `perf_phien_on_hanh_gia.json` | Tóm tắt khung hình phiên ôn Hành giả |
| `timeline_phien_*.json` | Timeline thô — mở bằng [Perfetto](https://ui.perfetto.dev) (Other traces → chọn file) |
| `audio_lag.json` | Độ trễ audio (nếu máy đo được) |
| `thong_tin.json` | Chế độ đo (profile/debug), nền tảng, giờ đo |

Nếu lệnh báo lỗi `integration_test` chưa có trong `pubspec.yaml` → chạy lại
`flutter pub get` (mục 1.3).

---

## 3. Đo cold start / warm start

### Cách A — `adb` (đọc `TotalTime`, đơn vị ms)

```bash
PKG=com.example.microgems
ACT=$PKG/.MainActivity

# COLD START — app bị tắt hẳn rồi mở lại. Lặp 5 lần, mỗi lần force-stop trước:
adb shell am force-stop $PKG
adb shell am start -W -n $ACT | grep TotalTime    # ← ghi lại số này

# WARM START — app còn sống ở nền. Lặp 5 lần:
adb shell input keyevent KEYCODE_HOME             # đưa app về nền (không force-stop)
adb shell am start -W -n $ACT | grep TotalTime    # ← ghi lại số này
```

Lấy **trung bình 5 lần** cho từng loại. Muốn chắc chắn warm start đúng nghĩa,
sau khi warm xong mới force-stop rồi đo lại cold.

### Cách B — `flutter run --trace-startup`

```bash
flutter run --profile --trace-startup \
  --dart-define=MICROGEMS_CONTENT_PREVIEW=true
```

1. Đợi app hiện lên trên máy → bấm `q` trong terminal để thoát.
2. Đọc file `build/start_up_info.json` → khoá **`timeToFirstFrameMicros`**
   (đơn vị **µs**): `timeToFirstFrameMicros / 1000` = mili giây — đây là
   cold start tới khung hình đầu tiên.
3. Chạy lại 2–3 lần (mỗi lần app bị kill hoàn toàn) rồi lấy trung bình.

> Cách A đo được cả cold lẫn warm bằng một công cụ; cách B chỉ đo cold start
> "chuẩn Flutter". Dùng cách A làm số chính, cách B để đối chiếu.

---

## 4. Bảng ghi kết quả theo D27

Sao bảng này vào issue/PR nghiệm thu rồi điền số:

| # | Chỉ số | Ngưỡng D27 | Số đo (ghi tay) | Đạt? |
|---|---|---|---|---|
| 1 | Cold start → khung hình đầu tiên | ≤ 2,0 s | ______ s (trung bình 5 lần) | ☐ |
| 2 | Warm start | ≤ 500 ms | ______ ms (trung bình 5 lần) | ☐ |
| 3 | Chuyển thẻ — build TB / p90 / p99 | p99 < 16,7 ms | ____ / ____ / ____ ms | ☐ |
| 4 | Chuyển thẻ — raster TB / p90 / p99 | p99 < 16,7 ms | ____ / ____ / ____ ms | ☐ |
| 5 | Khung > 16 ms (gộp build+raster) | ≤ 5% tổng khung | ____ / ____ = ____% | ☐ |
| 6 | Audio lag (gọi phát → đang phát) | ≤ 50 ms | ______ ms | ☐ |

Cách lấy số:

- **#3, #4, #5:** `build/hieu_nang/hieu_nang.json` → `tom_tat_khung_hinh` →
  `phien_hoc_be` (phiên học là số chính cho tiêu chí #6 "phiên học ≥ 60 FPS
  khi offline"); khoá `build_tb_ms` / `build_p90_ms` / `build_p99_ms`,
  `raster_tb_ms` / `raster_p90_ms` / `raster_p99_ms`, `khung_gt_16ms` và
  `so_khung` (phần trăm = `khung_gt_16ms / so_khung × 100`).
- **#6:** `audio_lag.json` → `goi_phat_toi_dang_phat_ms`.
  Nếu `trang_thai` khác `ok` thì ghi "không đo được" kèm lý do — **không tự
  chấm đạt** khi thiếu số.

---

## 5. Ngưỡng đạt / không đạt

| Chỉ số | Đạt | Không đạt |
|---|---|---|
| Cold start | ≤ 2,0 s | > 2,0 s |
| Warm start | ≤ 500 ms | > 500 ms |
| Audio lag | ≤ 50 ms (và `trang_thai = ok`) | > 50 ms; không đo được → ghi "không đo được", báo lại |
| 60 FPS phiên học | `build_p99 < 16,7` **và** `raster_p99 < 16,7` **và** khung >16 ms ≤ 5% tổng | vượt bất kỳ điều kiện nào |

Giải thích ngưỡng FPS: D27 ghi *"60 FPS, không rột khung"* — 60 Hz nghĩa là
mỗi khung có 16,7 ms, nên p99 phải nằm dưới 16,7 ms và chỉ một tỉ lệ rất nhỏ
(≤ 5%) được vượt ngưỡng. Nếu kết quả nằm giữa (ví dụ 5–20% khung vượt) thì
**chưa đạt** — xem lại timeline (`timeline_*.json` trên Perfetto) tìm đoạn giật.

**KHÔNG dùng số emulator/CI để chấm điểm.** Workflow `hieu-nang.yml` chạy
debug trên emulator — chậm hơn thật, annotation của nó ghi rõ *"chỉ để theo
dõi xu hướng, không đặt ngưỡng"*.

---

## 6. Đọc nhanh khoá trong JSON

`tom_tat_khung_hinh.<phien>`:

| Khoá | Ý nghĩa |
|---|---|
| `so_khung` | số khung hình đo được |
| `build_tb_ms` / `build_p90_ms` / `build_p99_ms` | thời gian **build** — TB / p90 / p99 |
| `raster_tb_ms` / `raster_p90_ms` / `raster_p99_ms` | thời gian **raster** — TB / p90 / p99 |
| `build_xau_nhat_ms` / `raster_xau_nhat_ms` | khung chậm nhất |
| `khung_build_gt_16ms` / `khung_raster_gt_16ms` | số khung build/raster vượt 16 ms |
| `khung_gt_16ms` | số khung **gộp** vượt 16 ms (build **hoặc** raster) |
| `gc_moi_tre` / `gc_gia_cu` | số lần GC trẻ / cũ — cao bất thường thì xem timeline |

`audio_lag`: `goi_phat_toi_dang_phat_ms` (số chấm), `thoi_gian_nap_ms` (thời
gian nạp clip — context), `trang_thai`.

Nếu thấy khoá `*_loi` (vd. `perf_phien_hoc_be_loi`): công cụ đo gặp lỗi
(thường là VM service/DDS) — chạy lại đúng lệnh ở mục 2 (đã kèm `--no-dds`),
đọc thông báo trong file lỗi.

---

## 7. CI tương ứng (không chấm điểm)

- `.github/workflows/hieu-nang.yml` — chạy integration test trên **Android
  emulator, chế độ debug**, khi đổi `lib/**`, `integration_test/**`,
  `test_driver/**` hoặc bấm `workflow_dispatch`. **Không đặt ngưỡng**: chỉ
  annotation tóm tắt khung hình + artifact `hieu-nang` (giữ 14 ngày).
- `Web preview build` và `Android debug build` chạy như bình thường cho mỗi
  push — đó là 2 CI phải xanh để nghiệm thu.
