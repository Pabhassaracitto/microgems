import '../../core/constants/app_constants.dart';

/// Đánh giá của người học sau khi lật thẻ — D22 (chế độ Hành giả).
enum ReviewRating { again, hard, good, easy }

extension ReviewRatingLabel on ReviewRating {
  String get label => switch (this) {
        ReviewRating.again => 'Quên',
        ReviewRating.hard => 'Khó',
        ReviewRating.good => 'Nhớ',
        ReviewRating.easy => 'Dễ',
      };

  bool get isCorrect => this != ReviewRating.again;
}

/// Trạng thái lặp lại ngắt quãng (bất biến) của một thẻ.
class SrsState {
  final int repetitions;
  final double ease;
  final int intervalDays;
  final int lapses;

  const SrsState({
    this.repetitions = 0,
    this.ease = 2.5,
    this.intervalDays = 0,
    this.lapses = 0,
  });

  @override
  String toString() =>
      'SrsState(reps: $repetitions, ease: ${ease.toStringAsFixed(2)}, '
      'interval: $intervalDays, lapses: $lapses)';
}

/// Kết quả xếp lịch.
class SrsResult {
  final SrsState state;
  final DateTime dueAt;

  const SrsResult(this.state, this.dueAt);

  /// Khoảng thời gian tới lần ôn kế tiếp tính từ [from].
  Duration until(DateTime from) => dueAt.difference(from);
}

/// Bộ xếp lịch SM-2 (biến thể 4 nút, tương tự Anki).
///
/// - **Quên**: học lại sau 10 phút, hệ số dễ −0.20, reset chuỗi nhớ đúng.
/// - **Khó**: khoảng ×1.2, hệ số dễ −0.15.
/// - **Nhớ**: 1 ngày → 3 ngày → khoảng × hệ số dễ.
/// - **Dễ**: 4 ngày → khoảng × hệ số dễ × 1.3, hệ số dễ +0.15.
///
/// Khoảng tính theo ngày được tính từ **0h của ngày ôn** để thẻ đến hạn
/// ngay từ sáng ngày đó (không phải đúng giờ hôm trước).
class SrsScheduler {
  static const double minEase = 1.3;
  static const Duration relearnDelay = Duration(minutes: 10);

  static SrsResult schedule(SrsState s, ReviewRating rating, DateTime now) {
    switch (rating) {
      case ReviewRating.again:
        return SrsResult(
          SrsState(
            repetitions: 0,
            ease: _clampEase(s.ease - 0.20),
            intervalDays: 0,
            lapses: s.lapses + 1,
          ),
          now.add(relearnDelay),
        );

      case ReviewRating.hard:
        final interval = s.repetitions == 0
            ? 1
            : _grow(s.intervalDays, s.intervalDays * 1.2);
        return _dayResult(
          SrsState(
            repetitions: s.repetitions + 1,
            ease: _clampEase(s.ease - 0.15),
            intervalDays: interval,
            lapses: s.lapses,
          ),
          now,
        );

      case ReviewRating.good:
        final interval = switch (s.repetitions) {
          0 => 1,
          1 => 3,
          _ => _grow(s.intervalDays, s.intervalDays * s.ease),
        };
        return _dayResult(
          SrsState(
            repetitions: s.repetitions + 1,
            ease: s.ease,
            intervalDays: interval,
            lapses: s.lapses,
          ),
          now,
        );

      case ReviewRating.easy:
        final interval = s.repetitions == 0
            ? 4
            : _grow(s.intervalDays, s.intervalDays * s.ease * 1.3);
        return _dayResult(
          SrsState(
            repetitions: s.repetitions + 1,
            ease: s.ease + 0.15,
            intervalDays: interval,
            lapses: s.lapses,
          ),
          now,
        );
    }
  }

  /// Xem trước khoảng ôn cho cả 4 nút (để hiển thị dưới nút).
  /// "Quên" → 10 phút; các nút khác → số ngày của khoảng ôn mới.
  static Map<ReviewRating, Duration> preview(SrsState s, DateTime now) => {
        for (final r in ReviewRating.values)
          r: r == ReviewRating.again
              ? relearnDelay
              : Duration(days: schedule(s, r, now).state.intervalDays),
      };

  /// Thẻ đã thuần thục (đủ điều kiện mở level kế tiếp).
  static bool isMastered(SrsState s) =>
      s.intervalDays >= AppConstants.masteryIntervalDays;

  /// "10 phút", "1 ngày", "2 tuần", "3 tháng", "1 năm".
  static String formatInterval(Duration d) {
    if (d.inMinutes < 60) return '${d.inMinutes.clamp(1, 59)} phút';
    if (d.inHours < 24) return '${d.inHours} giờ';
    final days = (d.inHours / 24).round();
    if (days < 14) return '$days ngày';
    if (days < 60) return '${(days / 7).round()} tuần';
    if (days < 365) return '${(days / 30).round()} tháng';
    return '${(days / 365).round()} năm';
  }

  // ─── helpers ───────────────────────────────────────────

  static double _clampEase(double e) => e < minEase ? minEase : e;

  /// Khoảng mới luôn lớn hơn khoảng cũ ít nhất 1 ngày, tối đa 365 ngày.
  static int _grow(int previous, double target) {
    final next = target.round();
    final atLeast = previous + 1;
    final v = next < atLeast ? atLeast : next;
    return v > AppConstants.maxIntervalDays ? AppConstants.maxIntervalDays : v;
  }

  static SrsResult _dayResult(SrsState s, DateTime now) {
    final startOfDay = DateTime(now.year, now.month, now.day);
    return SrsResult(s, startOfDay.add(Duration(days: s.intervalDays)));
  }
}
