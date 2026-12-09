import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../data/datasources/local/hive_init.dart';
import '../domain/schedule/reminder_schedule.dart';

/// Nhắc lịch học — AC-51 (08:30 · 13:00 · 17:30).
///
/// - Mặc định TẮT; phụ huynh bật trong Dashboard (cần xin quyền thông báo).
/// - Lên lịch các mốc của [ReminderSchedule.daysAhead] ngày tới dưới dạng
///   thông báo một lần, tính theo thời điểm tuyệt đối → đúng giờ máy mà
///   không cần cơ sở dữ liệu múi giờ. Mỗi lần mở app lên lịch lại.
/// - Chỉ chạy trên Android / iOS / macOS; nền tảng khác là no-op.
class NotificationService {
  NotificationService._();

  static const String _prefKey = 'reminders_enabled';
  static const int _baseId = 5100;

  static FlutterLocalNotificationsPlugin? _plugin;

  static bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  static bool get isEnabled =>
      isSupported && (HiveInit.meta.get(_prefKey) as bool? ?? false);

  static Future<FlutterLocalNotificationsPlugin> _ensure() async {
    final existing = _plugin;
    if (existing != null) return existing;
    final plugin = FlutterLocalNotificationsPlugin();
    const darwin = DarwinInitializationSettings(
      // Chỉ xin quyền khi phụ huynh bật nhắc lịch.
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await plugin.initialize(const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: darwin,
      macOS: darwin,
    ));
    _plugin = plugin;
    return plugin;
  }

  /// Gọi lúc mở app: nếu đang bật thì lên lịch lại cho các ngày tới.
  static Future<void> refresh() async {
    if (!isEnabled) return;
    try {
      await scheduleDailyReminders();
    } catch (e) {
      debugPrint('Reminder refresh error: $e');
    }
  }

  /// Bật/tắt nhắc lịch. Trả về trạng thái thực tế sau khi đổi
  /// (false nếu người dùng từ chối quyền thông báo).
  static Future<bool> setEnabled(bool value) async {
    if (!isSupported) return false;
    try {
      if (value && !await _requestPermission()) {
        await HiveInit.meta.put(_prefKey, false);
        return false;
      }
      await HiveInit.meta.put(_prefKey, value);
      if (value) {
        await scheduleDailyReminders();
      } else {
        await (await _ensure()).cancelAll();
      }
      return value;
    } catch (e) {
      debugPrint('Reminder toggle error: $e');
      return isEnabled;
    }
  }

  static Future<bool> _requestPermission() async {
    final plugin = await _ensure();
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        final android = plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        return await android?.requestNotificationsPermission() ?? true;
      case TargetPlatform.iOS:
        final ios = plugin.resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>();
        return await ios?.requestPermissions(
                alert: true, badge: true, sound: true) ??
            false;
      case TargetPlatform.macOS:
        final mac = plugin.resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin>();
        return await mac?.requestPermissions(
                alert: true, badge: true, sound: true) ??
            false;
      default:
        return false;
    }
  }

  /// Huỷ lịch cũ, lên lịch các mốc 08:30 · 13:00 · 17:30 sắp tới.
  static Future<void> scheduleDailyReminders() async {
    if (!isSupported) return;
    final plugin = await _ensure();
    await plugin.cancelAll();

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'session_reminders',
        'Nhắc giờ học',
        channelDescription: 'Nhắc ba buổi học mỗi ngày: 08:30 · 13:00 · 17:30',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
      iOS: DarwinNotificationDetails(),
      macOS: DarwinNotificationDetails(),
    );

    final slots = ReminderSchedule.upcoming(DateTime.now());
    for (var i = 0; i < slots.length; i++) {
      await plugin.zonedSchedule(
        _baseId + i,
        'MicroGems · Đến giờ học',
        'Một buổi học ngắn (≤ 5 phút) đang chờ.',
        tz.TZDateTime.from(slots[i], tz.UTC),
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    }
  }
}
