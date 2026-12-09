/// Lịch nhắc giờ học Doman — AC-51: 08:30 · 13:00 · 17:30 (giờ máy).
///
/// Thuần Dart, không phụ thuộc plugin, để test được.
class ReminderSchedule {
  ReminderSchedule._();

  /// (giờ, phút) của ba buổi học trong ngày (AC-11: 3 buổi/ngày).
  static const List<(int, int)> times = [(8, 30), (13, 0), (17, 30)];

  /// Số ngày lên lịch trước. App lên lịch lại mỗi lần mở, nên chỉ cần đủ
  /// cho người dùng vài ngày không mở app.
  static const int daysAhead = 7;

  /// Nhãn hiển thị, vd. "08:30 · 13:00 · 17:30".
  static String get label => times
      .map((t) =>
          '${t.$1.toString().padLeft(2, '0')}:${t.$2.toString().padLeft(2, '0')}')
      .join(' · ');

  /// Các mốc nhắc sắp tới (giờ địa phương), tăng dần, bắt đầu sau [now].
  static List<DateTime> upcoming(DateTime now, {int days = daysAhead}) {
    final out = <DateTime>[];
    for (var d = 0; d <= days; d++) {
      for (final (h, m) in times) {
        // DateTime(...) tự chuẩn hoá ngày vượt cuối tháng.
        final at = DateTime(now.year, now.month, now.day + d, h, m);
        if (at.isAfter(now)) out.add(at);
      }
    }
    return out.take(days * times.length).toList();
  }
}
