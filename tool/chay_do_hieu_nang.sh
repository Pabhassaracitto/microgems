#!/usr/bin/env bash
# Đo D27 trên emulator — chạy bởi .github/workflows/hieu-nang.yml.
#
# Vì SAO có script này: `flutter drive` bình thường treo trên runner với
# "Error waiting for a debug connection: The log reader stopped unexpectedly"
# (adb log reader của flutter tự chết, rồi retry chờ mãi dòng VM-service đã
# phát trong lúc gap → không bao giờ thấy lại). Nhiều run xác nhận app
# KHÔNG crash (crash-buffer trống) — chỉ cơ chế log reader của flutter hỏng
# trên môi trường này.
#
# Thế nên BYPASS: tự build APK (debug + target = integration test), tự
# `adb install` + `am start`, tự đọc "The Dart VM service is listening on
# http://127.0.0.1:PORT/TOKEN/" từ logcat, `adb forward`, rồi
# `flutter drive --use-existing-app <url>` — không đụng log reader
# (drive_service.dart: reuseApplication → startTest).
#
# android-emulator-runner cắt script theo từng dòng nên mọi thứ nằm trong
# FILE này; mọi đường exit đều đi qua dump_all() để annotation có bằng chứng.
set -u

LOG=hieu-nang.log
: > "$LOG"

say() { echo "::notice::$*"; }

# Đổ bằng chứng cho annotation — GỌI MỌI TRƯỚC KHI exit.
dump_all() {
  {
    echo "=== TOM TAT THAT BAI: $* ==="
    echo "=== pidof com.example.microgems ==="
    adb shell pidof com.example.microgems
    echo "=== trang thai ActivityRecord ==="
    adb shell dumpsys activity activities 2>/dev/null \
      | grep -i -B2 -A8 'ActivityRecord.*microgems' | head -n 40
    echo "=== logcat loc app/flutter/FATAL (buffer day du) ==="
    adb logcat -d -v time 2>/dev/null \
      | grep -i -E 'microgems|flutter|dart VM|FATAL|Fatal signal|beginning of crash|UnsatisfiedLink' \
      | head -n 150
  } >> "$LOG" 2>&1
  {
    echo "=== pidof com.example.microgems ==="
    adb shell pidof com.example.microgems
    echo "=== dumpsys — app dang o foreground ==="
    adb shell dumpsys window 2>/dev/null | grep -i -E "mCurrentFocus|mFocusedApp"
    adb shell dumpsys activity activities 2>/dev/null | grep -i -E "microgems|ResumedActivity" | head -n 8
  } > app-song.txt 2>&1
  adb logcat -d -v time -t 3000 > logcat-ung-bo.txt 2>&1
  {
    echo "=== logcat -b crash (buffer rieng, khong bi troi) ==="
    adb logcat -d -b crash -v time 2>/dev/null | tail -n 60
    echo "=== dropbox data_app_crash ==="
    adb shell dumpsys dropbox --print data_app_crash 2>/dev/null | tail -n 40
    echo "=== dropbox data_app_native_crash ==="
    adb shell dumpsys dropbox --print data_app_native_crash 2>/dev/null | tail -n 40
  } > crash-va-dropbox.txt 2>&1
}

say "BAT DAU build apk debug (target = integration test)"
flutter build apk --debug \
  --target=integration_test/hieu_nang_test.dart \
  --dart-define=MICROGEMS_CONTENT_PREVIEW=true \
  >> "$LOG" 2>&1 || {
    say "BUILD THAT BAI"
    tail -n 80 "$LOG"
    exit 1
  }

say "Cai APK + mo app bang am start"
adb install -r -t build/app/outputs/flutter-apk/app-debug.apk >> "$LOG" 2>&1 || {
  say "INSTALL THAT BAI"
  dump_all "install loi"
  exit 1
}
adb logcat -c
AMOUT=$(adb shell am start -n com.example.microgems/.MainActivity 2>&1)
{ echo "=== am start ket qua ==="; printf '%s\n' "$AMOUT"; } >> "$LOG"
case "$AMOUT" in
  *Error*|*Exception*|*error*)
    say "AM START CO LOI"
    dump_all "am start loi: $AMOUT"
    exit 1
    ;;
esac

say "Cho VM Service URL (toi da 120 giay)"
URL=""
for _ in $(seq 1 60); do
  URL=$(adb logcat -d -v time 2>/dev/null \
    | grep -F 'Dart VM service is listening' \
    | grep -oE 'http://[^ ]+' | head -n 1)
  [ -n "$URL" ] && break
  sleep 2
done
if [ -z "$URL" ]; then
  say "KHONG THAY VM Service URL — da do bang chung vao $LOG"
  dump_all "khong thay VM Service URL"
  exit 1
fi

# URL tren THIET BI (127.0.0.1 cua emulator) -> forward len host
DEVPORT=$(printf '%s' "$URL" | sed -E 's|.*127\.0\.0\.1:([0-9]+)/.*|\1|')
PATHTU_URL=$(printf '%s' "$URL" | sed -E 's|http://127\.0\.0\.1:[0-9]+||')
if [ -z "$DEVPORT" ] || [ -z "$PATHTU_URL" ]; then
  say "Khong phan tich duoc URL: $URL"
  dump_all "phan tich URL loi: $URL"
  exit 1
fi
HOSTPORT=18183
adb forward tcp:"$HOSTPORT" tcp:"$DEVPORT" >> "$LOG" 2>&1 || {
  say "ADB FORWARD THAT BAI"
  dump_all "adb forward loi"
  exit 1
}
HOSTURL="http://127.0.0.1:${HOSTPORT}${PATHTU_URL}"
say "VM service: $URL -> forward -> $HOSTURL"

# timeout 1200s: drive treo thi fail sau 20 phut, chừa chỗ annotation + cache
timeout -k 30 1200 flutter drive --no-dds \
  --use-existing-app "$HOSTURL" \
  --driver=test_driver/hieu_nang_driver.dart \
  --target=integration_test/hieu_nang_test.dart >> "$LOG" 2>&1
s=$?
say "DRIVE XONG exit=$s"

# Dù drive thanh hay loi deu do bang chung
dump_all "drive exit=$s"

exit "$s"
