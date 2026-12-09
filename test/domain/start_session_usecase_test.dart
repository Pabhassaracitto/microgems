import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/datasources/local/hive_init.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/data/repositories/bit_repository_impl.dart';
import 'package:microgems/data/repositories/session_repository_impl.dart';
import 'package:microgems/domain/entities/session_entity.dart';
import 'package:microgems/domain/usecases/start_session_usecase.dart';

import '../data/hive_test_support.dart';

void main() {
  const childId = 'learner-a';
  const categoryId = 'test_category';

  late HiveTestDatabase database;
  late BitRepositoryImpl bitRepository;
  late SessionRepositoryImpl sessionRepository;
  late StartSessionUseCase useCase;

  setUp(() async {
    database = HiveTestDatabase();
    await database.open();
    bitRepository = BitRepositoryImpl();
    sessionRepository = SessionRepositoryImpl();
    useCase = StartSessionUseCase(bitRepository, sessionRepository);
  });

  tearDown(() async {
    await database.close();
  });

  test('enforces the three-sessions-per-day limit', () async {
    final now = DateTime.now();
    for (var index = 0; index < 3; index++) {
      await sessionRepository.saveSession(
        SessionEntity(
          id: 'session-$index',
          childId: childId,
          categoryId: categoryId,
          startTime: now,
          endTime: now,
          bitsViewed: 1,
          sessionIndex: index,
        ),
      );
    }

    final result = await useCase.execute(
      childId: childId,
      categoryId: categoryId,
    );

    expect(result.success, isFalse);
    expect(result.failureReason, 'all_sessions_complete');
    expect(result.cards, isEmpty);
  });

  test('returns no-bits result when the category has no approved content', () async {
    await HiveInit.bits.put(
      'dc-draft',
      makeBitHiveModel(
        id: 'dc-draft',
        bitStatus: QAStatus.selfChecked,
      ),
    );

    final result = await useCase.execute(
      childId: childId,
      categoryId: categoryId,
    );

    expect(result.success, isFalse);
    expect(result.failureReason, 'no_bits_available');
  });

  test('shuffles the queue, caps it at 30 cards, and omits retired Bits',
      () async {
    final orderedIds = [
      for (var index = 0; index < 40; index++)
        'dc${index.toString().padLeft(2, '0')}',
    ];
    for (final id in orderedIds) {
      await HiveInit.bits.put(id, makeBitHiveModel(id: id));
    }
    await HiveInit.progress.put(
      '${childId}_dc00',
      ChildBitProgressHive(
        childId: childId,
        bitId: 'dc00',
        isRetired: true,
      ),
    );

    final result = await useCase.execute(
      childId: childId,
      categoryId: categoryId,
    );

    final ids = result.cards.map((card) => card.bit.id).toList();
    expect(result.success, isTrue);
    expect(result.sessionIndex, 0);
    expect(ids, hasLength(30));
    expect(ids.toSet(), hasLength(30));
    expect(ids, isNot(contains('dc00')));
    expect(
      ids,
      isNot(orderedIds.skip(1).take(30).toList()),
      reason: 'the new session should not use the repository’s natural order',
    );
  });

  test('returns all-bits-retired when every approved Bit is retired', () async {
    await HiveInit.bits.put('dc1', makeBitHiveModel(id: 'dc1'));
    await HiveInit.progress.put(
      '${childId}_dc1',
      ChildBitProgressHive(
        childId: childId,
        bitId: 'dc1',
        isRetired: true,
      ),
    );

    final result = await useCase.execute(
      childId: childId,
      categoryId: categoryId,
    );

    expect(result.success, isFalse);
    expect(result.failureReason, 'all_bits_retired');
  });

  test('uses only approved levels in a non-preview session', () async {
    await HiveInit.bits.put(
      'dc1',
      makeBitHiveModel(
        id: 'dc1',
        levelStatuses: {
          1: QAStatus.approved,
          2: QAStatus.peerReviewed,
          3: QAStatus.approved,
        },
      ),
    );
    await HiveInit.progress.put(
      '${childId}_dc1',
      ChildBitProgressHive(
        childId: childId,
        bitId: 'dc1',
        viewCount: 30,
      ),
    );

    final result = await useCase.execute(
      childId: childId,
      categoryId: categoryId,
    );

    expect(result.success, isTrue);
    expect(result.cards, hasLength(1));
    expect(result.cards.single.level, 1);
    expect(
      result.cards.single.bit.intelligencePrograms
          .map((level) => level.level)
          .toList(),
      [1, 3],
    );
    expect(
      result.cards.single.bit.intelligencePrograms
          .every((level) => level.qaStatus == QAStatus.approved),
      isTrue,
    );
  });
}
