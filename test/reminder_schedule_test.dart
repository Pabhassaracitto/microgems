import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/domain/schedule/reminder_schedule.dart';

void main() {
  group('Lịch nhắc giờ học (AC-51)', () {
    test('nhãn đúng 08:30 · 13:00 · 17:30', () {
      expect(ReminderSchedule.label, '08:30 · 13:00 · 17:30');
    });

    test('bỏ mốc đã qua trong ngày, đủ 7 ngày × 3 mốc, tăng dần', () {
      final now = DateTime(2026, 12, 31, 13, 0); // đúng 13:00 → bỏ mốc 13:00
      final slots = ReminderSchedule.upcoming(now);
      expect(slots.length, 21);
      expect(slots.first, DateTime(2026, 12, 31, 17, 30));
      expect(slots[1], DateTime(2027, 1, 1, 8, 30)); // qua năm mới
      for (var i = 1; i < slots.length; i++) {
        expect(slots[i].isAfter(slots[i - 1]), isTrue);
      }
      expect(slots.every((s) => s.isAfter(now)), isTrue);
    });

    test('trước 08:30 thì mốc đầu là 08:30 cùng ngày', () {
      final slots = ReminderSchedule.upcoming(DateTime(2026, 2, 28, 6, 0));
      expect(slots.first, DateTime(2026, 2, 28, 8, 30));
      expect(slots[3], DateTime(2026, 3, 1, 8, 30));
      expect(slots.last, DateTime(2026, 3, 6, 17, 30));
    });
  });
}
