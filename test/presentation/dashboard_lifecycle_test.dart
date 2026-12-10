import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/domain/entities/bit_entity.dart';
import 'package:microgems/domain/entities/progress_entity.dart';
import 'package:microgems/domain/repositories/bit_repository.dart';
import 'package:microgems/presentation/providers/bit_provider.dart';
import 'package:microgems/presentation/screens/dashboard/dashboard_screen.dart';

class _FakeBitRepository implements BitRepository {
  _FakeBitRepository(this.bits, this.progressByChildAndBit);

  final List<BitEntity> bits;
  final Map<String, ProgressEntity> progressByChildAndBit;

  @override
  Future<List<BitEntity>> getApprovedBitsForCategory({
    required String childId,
    required String categoryId,
  }) async =>
      bits;

  @override
  Future<List<BitEntity>> getAllBitsForCategory(String categoryId) async => bits;

  @override
  Future<void> recordView({required String childId, required String bitId}) async {}

  @override
  Future<void> retireBit({required String childId, required String bitId}) async {}

  @override
  Future<void> reintroduceBit({
    required String childId,
    required String bitId,
  }) async {}

  @override
  Future<ProgressEntity?> getProgress({
    required String childId,
    required String bitId,
  }) async =>
      progressByChildAndBit['${childId}_$bitId'];

  @override
  Future<List<ProgressEntity>> getAllProgressForChild(String childId) async =>
      progressByChildAndBit.values
          .where((progress) => progress.childId == childId)
          .toList();
}

BitEntity _bit(int index, {int approvedLevels = 0}) => BitEntity(
      id: 'bit-$index',
      bitType: BitType.sutta,
      pitaka: Pitaka.sutta,
      nikaya: 'khuddaka',
      collection: 'sutta_nipata',
      categoryId: 'foundation_suttas',
      ref: 'Sn 1.$index',
      nameVi: 'Bit $index',
      namePali: 'Bit $index',
      imagePath: '',
      audioViPath: '',
      audioPaliPath: '',
      intelligencePrograms: [
        for (var level = 1; level <= approvedLevels; level++)
          IntelligenceUnit(
            level: level,
            factVi: 'Sự thật $level',
            citation: 'Sn 1.$index',
            citationFull: 'Sutta Nipāta 1.$index',
            qaStatus: QAStatus.approved,
          ),
      ],
      qaStatus: QAStatus.approved,
    );

ProgressEntity _progress({
  required String childId,
  required String bitId,
  int views = 0,
  bool retired = false,
}) =>
    ProgressEntity(
      childId: childId,
      bitId: bitId,
      viewCount: views,
      currentIntelligenceLevel: 1,
      isRetired: retired,
      retiredAt: retired ? DateTime(2026, 1, 1) : null,
    );

void main() {
  test('Dashboard category counts follow lifecycle and warns only above 70%', () async {
    final bits = List.generate(10, _bit);
    final progress = <String, ProgressEntity>{};
    for (var i = 0; i < 8; i++) {
      progress['child-a_bit-$i'] = _progress(
        childId: 'child-a',
        bitId: 'bit-$i',
        views: 26,
      );
    }
    progress['child-a_bit-8'] = _progress(
      childId: 'child-a',
      bitId: 'bit-8',
      views: 10,
    );
    progress['child-a_bit-9'] = _progress(
      childId: 'child-a',
      bitId: 'bit-9',
      views: 120,
      retired: true,
    );

    final container = ProviderContainer(overrides: [
      bitRepositoryProvider.overrideWithValue(_FakeBitRepository(bits, progress)),
    ]);
    addTearDown(container.dispose);

    final stats = await container.read(
      categoryStatsProvider(const CategoryStatsParams(
        childId: 'child-a',
        categoryId: 'foundation_suttas',
      )).future,
    );

    expect(stats.totalBits, 10);
    expect(stats.retiringBits, 8);
    expect(stats.archivedBits, 1);
    expect(stats.hasWarning, isTrue); // 8/10 > 70%
    expect(stats.lifecycleSummary, '1 đã biết · 9 đang học');
  });

  test('exactly 70% retiring does not trigger the Dashboard warning', () async {
    final bits = List.generate(10, _bit);
    final progress = <String, ProgressEntity>{};
    for (var i = 0; i < 7; i++) {
      progress['child-a_bit-$i'] = _progress(
        childId: 'child-a',
        bitId: 'bit-$i',
        views: 26,
      );
    }
    final container = ProviderContainer(overrides: [
      bitRepositoryProvider.overrideWithValue(_FakeBitRepository(bits, progress)),
    ]);
    addTearDown(container.dispose);

    final stats = await container.read(
      categoryStatsProvider(const CategoryStatsParams(
        childId: 'child-a',
        categoryId: 'foundation_suttas',
      )).future,
    );

    expect(stats.retiringBits, 7);
    expect(stats.hasWarning, isFalse); // AC-21 is strictly greater than 70%
  });

  test('lifecycle stats are scoped to the requested child profile', () async {
    final bits = [_bit(1)];
    final progress = {
      'child-a_bit-1': _progress(
        childId: 'child-a',
        bitId: 'bit-1',
        views: 26,
      ),
      'child-b_bit-1': _progress(
        childId: 'child-b',
        bitId: 'bit-1',
        views: 120,
        retired: true,
      ),
    };
    final container = ProviderContainer(overrides: [
      bitRepositoryProvider.overrideWithValue(_FakeBitRepository(bits, progress)),
    ]);
    addTearDown(container.dispose);

    final childA = await container.read(
      categoryStatsProvider(const CategoryStatsParams(
        childId: 'child-a',
        categoryId: 'foundation_suttas',
      )).future,
    );
    final childB = await container.read(
      categoryStatsProvider(const CategoryStatsParams(
        childId: 'child-b',
        categoryId: 'foundation_suttas',
      )).future,
    );

    expect(childA.retiringBits, 1);
    expect(childA.archivedBits, 0);
    expect(childB.retiringBits, 0);
    expect(childB.archivedBits, 1);
  });

  test('Dashboard stats can be refreshed after a completed session', () async {
    final bits = List.generate(2, _bit);
    final progress = <String, ProgressEntity>{
      'child-a_bit-0': _progress(
        childId: 'child-a',
        bitId: 'bit-0',
        views: 10,
      ),
      'child-a_bit-1': _progress(
        childId: 'child-a',
        bitId: 'bit-1',
        views: 10,
      ),
    };
    final params = const CategoryStatsParams(
      childId: 'child-a',
      categoryId: 'foundation_suttas',
    );
    final container = ProviderContainer(overrides: [
      bitRepositoryProvider.overrideWithValue(_FakeBitRepository(bits, progress)),
    ]);
    addTearDown(container.dispose);

    final before = await container.read(categoryStatsProvider(params).future);
    expect(before.retiringBits, 0);

    progress['child-a_bit-0'] = _progress(
      childId: 'child-a',
      bitId: 'bit-0',
      views: 26,
    );
    container.invalidate(categoryStatsProvider(params));
    final after = await container.read(categoryStatsProvider(params).future);

    expect(after.retiringBits, 1);
  });

  testWidgets('Dashboard shows per-category unlocked Intelligence progress',
      (tester) async {
    final bits = [
      _bit(1, approvedLevels: 2),
      _bit(2, approvedLevels: 2),
    ];
    final progress = {
      'child-a_bit-1': _progress(
        childId: 'child-a',
        bitId: 'bit-1',
        views: 30,
      ),
      'child-a_bit-2': _progress(childId: 'child-a', bitId: 'bit-2'),
    };

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          bitRepositoryProvider.overrideWithValue(
            _FakeBitRepository(bits, progress),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: CategoryLevelProgressIndicator(
              childId: 'child-a',
              categoryId: 'foundation_suttas',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Level TB 0.5/2.0 · 1/2 thẻ đã mở'), findsOneWidget);
  });
}
