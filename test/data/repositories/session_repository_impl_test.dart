import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/data/repositories/session_repository_impl.dart';
import 'package:microgems/domain/entities/session_entity.dart';

import '../hive_test_support.dart';

void main() {
  late HiveTestDatabase database;
  late SessionRepositoryImpl repository;

  setUp(() async {
    database = HiveTestDatabase();
    await database.open();
    repository = SessionRepositoryImpl();
  });

  tearDown(() async {
    await database.close();
  });

  test('persists sessions and counts only the child’s sessions today', () async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    await repository.saveSession(
      _session(
        id: 'a-morning',
        childId: 'learner-a',
        startTime: today.add(const Duration(hours: 8)),
        bitsViewed: 12,
        sessionIndex: 0,
      ),
    );
    await repository.saveSession(
      _session(
        id: 'a-noon',
        childId: 'learner-a',
        startTime: today.add(const Duration(hours: 13)),
        bitsViewed: 8,
        sessionIndex: 1,
      ),
    );
    await repository.saveSession(
      _session(
        id: 'a-evening',
        childId: 'learner-a',
        startTime: today.add(const Duration(hours: 18)),
        bitsViewed: 5,
        sessionIndex: 2,
      ),
    );
    await repository.saveSession(
      _session(
        id: 'b-morning',
        childId: 'learner-b',
        startTime: today.add(const Duration(hours: 9)),
        bitsViewed: 3,
        sessionIndex: 0,
      ),
    );
    await repository.saveSession(
      _session(
        id: 'a-yesterday',
        childId: 'learner-a',
        startTime: today.subtract(const Duration(days: 1)),
        bitsViewed: 20,
        sessionIndex: 2,
      ),
    );

    expect(await repository.getSessionCountToday('learner-a'), 3);
    expect(await repository.getSessionCountToday('learner-b'), 1);
    expect(await repository.hasCompletedAllSessionsToday('learner-a'), isTrue);
    expect(await repository.hasCompletedAllSessionsToday('learner-b'), isFalse);

    final history = await repository.getSessionHistory(
      childId: 'learner-a',
      limit: 2,
    );
    expect(history, hasLength(2));
    expect(history.every((record) => record is SessionRecord), isTrue);
    final newest = history.first as SessionRecord;
    expect(newest.id, 'a-evening');
    expect(newest.categoryId, 'test_category');
    expect(newest.bitsViewed, 5);
    expect(newest.sessionIndexToday, 2);
    expect(newest.endTime, isNotNull);
    final secondNewest = history.last as SessionRecord;
    expect(secondNewest.id, 'a-noon');
  });
}

SessionEntity _session({
  required String id,
  required String childId,
  required DateTime startTime,
  required int bitsViewed,
  required int sessionIndex,
}) {
  return SessionEntity(
    id: id,
    childId: childId,
    categoryId: 'test_category',
    startTime: startTime,
    endTime: startTime.add(const Duration(minutes: 4)),
    bitsViewed: bitsViewed,
    sessionIndex: sessionIndex,
  );
}
