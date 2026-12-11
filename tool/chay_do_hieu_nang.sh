#!/usr/bin/env bash
# Đo D27 trên emulator — chạy bởi .github/workflows/hieu-nang.yml.
#
# Vì SAO có script này: `flutter drive` bình thường treo trên runner với
# "Error waiting for a debug connection: The log reader stopped unexpectedly"
# (adb log reader của flutter tự chết, rồi retry chờ mãi dòng VM-service đã
# phát trong lúc gap → không bao giờ thấy lại). Nhiều lần chạy đã xác nhận
# app KHÔNG crash (crash-buffer trống), chỉ có cơ chế log reader của flutter
# là hỏng trên môi trường này.
#
# Thế nên BYPASS: tự build APK (debug + target = integration test), tự
# `adb install` + `am start`, tự đọc URL "The Dart VM service is listening
# on http://127.0.0.1:PORT/TOKEN/" từ logcat, `adb forward` sang host, rồi
# chạy `flutter drive --use-existing-app <url>` — đường đi này KHÔNG đụng
# tới log reader (xem drive_service.dart: reuseApplication → startTest).
#
# Script phải chạy được qua `sh -c` một dòng của android-emulator-runner
# (nó cắt script theo từng dòng) — nên mọi thứ nằm trong FILE này.
set -u

LOG=hieu-nang.log
: > "$LOG"

say() { echo "::notice::$*"; }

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
  exit 1
}
adb logcat -c
adb shell am start -n com.example.microgems/.MainActivity >> "$LOG" 2>&1 || {
  say "AM START THAT BAI"
  exit 1
}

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
  say "KHONG THAY VM Service URL — xem logcat trong $LOG"
  { echo "=== khong thay URL; 80 dong cuoi logcat ==="; adb logcat -d -v time | tail -n 80; } >> "$LOG"
  exit 1
fi

# URL tren THIET bi (127.0.0.1 cua emulator) -> forward len host
DEVPORT=$(printf '%s' "$URL" | sed -E 's|.*127\.0\.0\.1:([0-9]+)/.*|\1|')
PATHTU_URL=$(printf '%s' "$URL" | sed -E 's|http://127\.0\.0\.1:[0-9]+||')
if [ -z "$DEVPORT" ] || [ -z "$PATHTU_URL" ]; then
  say "Khong phan tich duoc URL: $URL"
  exit 1
fi
HOSTPORT=18183
adb forward tcp:"$HOSTPORT" tcp:"$DEVPORT" >> "$LOG" 2>&1 || {
  say "ADB FORWARD THAT BAI"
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

# Bằng chứng cho annotation (doc cac file nay):
{ echo "=== pidof com.example.microgems ==="
  adb shell pidof com.example.microgems
  echo "=== dumpsys — app dang o foreground ==="
  adb shell dumpsys window 2>/dev/null | grep -i -E "mCurrentFocus|mFocusedApp"
  adb shell dumpsys activity activities 2>/dev/null | grep -i -E "microgems|ResumedActivity" | head -n 8
} > app-song.txt 2>&1

adb logcat -d -v time -t 3000 > logcat-ung-bo.txt 2>&1

{ echo "=== logcat -b crash (buffer rieng, khong bi troi) ==="
  adb logcat -d -b crash -v time 2>/dev/null | tail -n 60
  echo "=== dropbox data_app_crash ==="
  adb shell dumpsys dropbox --print data_app_crash 2>/dev/null | tail -n 40
  echo "=== dropbox data_app_native_crash ==="
  adb shell dumpsys dropbox --print data_app_native_crash 2>/dev/null | tail -n 40
} > crash-va-dropbox.txt 2>&1

exit "$s"
