import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/datasources/local/hive_init.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/data/repositories/bit_repository_impl.dart';

import '../hive_test_support.dart';

void main() {
  late HiveTestDatabase database;
  late BitRepositoryImpl repository;

  setUp(() async {
    database = HiveTestDatabase();
    await database.open();
    repository = BitRepositoryImpl();
  });

  tearDown(() async {
    await database.close();
  });

  group('BitRepositoryImpl', () {
    test('records views and reads progress for the matching child and Bit',
        () async {
      await repository.recordView(childId: 'learner-a', bitId: 'dc1');
      await repository.recordView(childId: 'learner-a', bitId: 'dc1');

      final progress = await repository.getProgress(
        childId: 'learner-a',
        bitId: 'dc1',
      );

      expect(progress, isNotNull);
      expect(progress!.childId, 'learner-a');
      expect(progress.bitId, 'dc1');
      expect(progress.viewCount, 2);
      expect(progress.lastViewedAt, isNotNull);
      expect(progress.isRetired, isFalse);
      expect(
        await repository.getProgress(childId: 'learner-b', bitId: 'dc1'),
        isNull,
      );
    });

    test('retires an existing Bit without losing its view history', () async {
      await repository.recordView(childId: 'learner-a', bitId: 'dc1');
      await repository.retireBit(childId: 'learner-a', bitId: 'dc1');

      final progress = await repository.getProgress(
        childId: 'learner-a',
        bitId: 'dc1',
      );

      expect(progress, isNotNull);
      expect(progress!.viewCount, 1);
      expect(progress.isRetired, isTrue);
      expect(progress.retiredAt, isNotNull);
    });

    test('does not create progress when retiring an unseen Bit', () async {
      await repository.retireBit(childId: 'learner-a', bitId: 'dc-missing');

      expect(
        await repository.getProgress(
          childId: 'learner-a',
          bitId: 'dc-missing',
        ),
        isNull,
      );
    });

    test('reintroduces an archived Bit and advances its Intelligence level', () async {
      await HiveInit.progress.put(
        'learner-a_dc1',
        ChildBitProgressHive(
          childId: 'learner-a',
          bitId: 'dc1',
          viewCount: 120,
          currentIntelligenceLevel: 3,
          retiredAt: DateTime.now().subtract(const Duration(days: 31)),
          reintroductionCount: 2,
          isRetired: true,
        ),
      );

      await repository.reintroduceBit(childId: 'learner-a', bitId: 'dc1');
      final progress = await repository.getProgress(
        childId: 'learner-a',
        bitId: 'dc1',
      );

      expect(progress, isNotNull);
      expect(progress!.isRetired, isFalse);
      expect(progress.retiredAt, isNull);
      expect(progress.currentIntelligenceLevel, 4);
      expect(progress.reintroductionCount, 3);
      expect(progress.viewCount, 120);
    });

    test('releases only approved Bits and levels in the default non-preview mode',
        () async {
      await HiveInit.bits.put(
        'dc10',
        makeBitHiveModel(
          id: 'dc10',
          levelStatuses: {
            1: QAStatus.approved,
            2: QAStatus.selfChecked,
            3: QAStatus.approved,
          },
        ),
      );
      await HiveInit.bits.put('dc2', makeBitHiveModel(id: 'dc2'));
      await HiveInit.bits.put(
        'dc1',
        makeBitHiveModel(id: 'dc1', bitStatus: QAStatus.peerReviewed),
      );
      await HiveInit.bits.put(
        'other-category',
        makeBitHiveModel(
          id: 'other-category',
          categoryId: 'another_category',
        ),
      );

      final bits = await repository.getApprovedBitsForCategory(
        childId: 'learner-a',
        categoryId: 'test_category',
      );

      expect(bits.map((bit) => bit.id).toList(), ['dc2', 'dc10']);
      final levels = bits.last.intelligencePrograms;
      expect(levels.map((level) => level.level).toList(), [1, 3]);
      expect(levels.every((level) => level.qaStatus == QAStatus.approved), isTrue);
    });
  });
}
