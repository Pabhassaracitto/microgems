import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/repositories/review_repository.dart';
import 'package:microgems/domain/srs/srs_scheduler.dart';

import '../hive_test_support.dart';

void main() {
  late HiveTestDatabase database;
  late ReviewRepository repository;

  setUp(() async {
    database = HiveTestDatabase();
    await database.open();
    repository = ReviewRepository();
  });

  tearDown(() async {
    await database.close();
  });

  test('persists an SM-2 due date and learner progress in Hive', () async {
    final now = DateTime(2026, 12, 9, 14, 30);
    final card = repository.createNew('layperson-1', 'dc1', now);
    final firstReview = SrsScheduler.schedule(
      const SrsState(),
      ReviewRating.good,
      now,
    );

    card.repetitions = firstReview.state.repetitions;
    card.ease = firstReview.state.ease;
    card.intervalDays = firstReview.state.intervalDays;
    card.lapses = firstReview.state.lapses;
    card.dueAt = firstReview.dueAt;
    card.lastReviewedAt = now;
    card.totalReviews++;
    card.correctReviews++;
    await repository.save(card);

    final saved = repository.get('layperson-1', 'dc1');
    expect(saved, isNotNull);
    expect(saved!.currentLevel, 1);
    expect(saved.repetitions, 1);
    expect(saved.ease, 2.5);
    expect(saved.intervalDays, 1);
    expect(saved.lastReviewedAt, now);
    expect(saved.totalReviews, 1);
    expect(saved.correctReviews, 1);
    expect(saved.dueAt, DateTime(2026, 12, 10));
    expect(saved.isDue(now), isFalse);
    expect(saved.isDue(saved.dueAt), isTrue);
    expect(repository.cardsFor('layperson-1'), hasLength(1));
    expect(repository.newIntroducedOn('layperson-1', now), 1);
  });

  test('counts cards introduced on a day and deletes only that learner’s cards',
      () async {
    final today = DateTime(2026, 12, 9, 9);
    await repository.save(repository.createNew('learner-a', 'dc1', today));
    await repository.save(
      repository.createNew('learner-a', 'dc2', today.add(const Duration(hours: 1))),
    );
    await repository.save(
      repository.createNew('learner-a', 'dc3', today.subtract(const Duration(days: 1))),
    );
    await repository.save(repository.createNew('learner-b', 'dc1', today));

    expect(repository.newIntroducedOn('learner-a', today), 2);
    expect(repository.newIntroducedOn('learner-b', today), 1);

    await repository.deleteAllFor('learner-a');

    expect(repository.cardsFor('learner-a'), isEmpty);
    expect(repository.get('learner-b', 'dc1'), isNotNull);
  });
}
