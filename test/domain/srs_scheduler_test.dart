import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/domain/srs/srs_scheduler.dart';

void main() {
  group('SrsScheduler (D22)', () {
    final now = DateTime(2026, 12, 9, 14, 30);

    test('good reviews schedule one day, then three days from midnight', () {
      final first = SrsScheduler.schedule(
        const SrsState(),
        ReviewRating.good,
        now,
      );
      expect(first.state.repetitions, 1);
      expect(first.state.intervalDays, 1);
      expect(first.dueAt, DateTime(2026, 12, 10));

      final second = SrsScheduler.schedule(first.state, ReviewRating.good, now);
      expect(second.state.repetitions, 2);
      expect(second.state.intervalDays, 3);
      expect(second.dueAt, DateTime(2026, 12, 12));
    });

    test('again resets the repetition streak and schedules ten minutes later', () {
      final result = SrsScheduler.schedule(
        const SrsState(
          repetitions: 2,
          ease: 1.35,
          intervalDays: 7,
          lapses: 1,
        ),
        ReviewRating.again,
        now,
      );

      expect(result.state.repetitions, 0);
      expect(result.state.intervalDays, 0);
      expect(result.state.lapses, 2);
      expect(result.state.ease, 1.3);
      expect(result.dueAt, now.add(const Duration(minutes: 10)));
    });

    test('easy starts at four days and raises ease', () {
      final result = SrsScheduler.schedule(
        const SrsState(),
        ReviewRating.easy,
        now,
      );

      expect(result.state.repetitions, 1);
      expect(result.state.intervalDays, 4);
      expect(result.state.ease, 2.65);
      expect(result.dueAt, DateTime(2026, 12, 13));
    });

    test('hard preserves a growing interval and clamps minimum ease', () {
      final result = SrsScheduler.schedule(
        const SrsState(
          repetitions: 3,
          ease: 1.35,
          intervalDays: 2,
        ),
        ReviewRating.hard,
        now,
      );

      expect(result.state.repetitions, 4);
      expect(result.state.intervalDays, 3);
      expect(result.state.ease, 1.3);
      expect(result.dueAt, DateTime(2026, 12, 12));
    });

    test('mastery threshold is 21 days', () {
      expect(SrsScheduler.isMastered(const SrsState(intervalDays: 20)), isFalse);
      expect(SrsScheduler.isMastered(const SrsState(intervalDays: 21)), isTrue);
    });
  });
}
