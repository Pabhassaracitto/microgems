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
  _FakeBitRepository(this.bit, this.progress);

  final BitEntity bit;
  ProgressEntity progress;
  final reintroducedIds = <String>[];

  @override
  Future<List<BitEntity>> getApprovedBitsForCategory({
    required String childId,
    required String categoryId,
  }) async =>
      categoryId == bit.categoryId ? [bit] : const [];

  @override
  Future<List<BitEntity>> getAllBitsForCategory(String categoryId) async =>
      categoryId == bit.categoryId ? [bit] : const [];

  @override
  Future<void> recordView({required String childId, required String bitId}) async {}

  @override
  Future<void> retireBit({required String childId, required String bitId}) async {}

  @override
  Future<void> reintroduceBit({
    required String childId,
    required String bitId,
  }) async {
    reintroducedIds.add(bitId);
    progress = ProgressEntity(
      childId: progress.childId,
      bitId: progress.bitId,
      viewCount: progress.viewCount,
      currentIntelligenceLevel: progress.currentIntelligenceLevel + 1,
      lastViewedAt: progress.lastViewedAt,
      reintroductionCount: progress.reintroductionCount + 1,
      isRetired: false,
    );
  }

  @override
  Future<ProgressEntity?> getProgress({
    required String childId,
    required String bitId,
  }) async =>
      progress.childId == childId && progress.bitId == bitId ? progress : null;

  @override
  Future<List<ProgressEntity>> getAllProgressForChild(String childId) async =>
      progress.childId == childId ? [progress] : const [];
}

BitEntity _approvedBit() => BitEntity(
      id: 'snp2.4',
      bitType: BitType.sutta,
      pitaka: Pitaka.sutta,
      nikaya: 'khuddaka',
      collection: 'sutta_nipata',
      categoryId: 'foundation_suttas',
      ref: 'Sn 2.4',
      nameVi: 'Kinh Hạnh Phúc',
      namePali: 'Maṅgala Sutta',
      imagePath: '',
      audioViPath: '',
      audioPaliPath: '',
      intelligencePrograms: const [],
      qaStatus: QAStatus.approved,
    );

void main() {
  testWidgets('shows eligible retired Bits and reintroduces them from Dashboard',
      (tester) async {
    final repository = _FakeBitRepository(
      _approvedBit(),
      ProgressEntity(
        childId: 'child-a',
        bitId: 'snp2.4',
        viewCount: 120,
        currentIntelligenceLevel: 1,
        retiredAt: DateTime.now().subtract(const Duration(days: 31)),
        reintroductionCount: 0,
        isRetired: true,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [bitRepositoryProvider.overrideWithValue(repository)],
        child: const MaterialApp(
          home: Scaffold(
            body: ReintroducibleBitsCard(
              childId: 'child-a',
              categoryIds: ['foundation_suttas'],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Kinh Hạnh Phúc'), findsOneWidget);
    expect(find.text('Đã nghỉ đủ 30 ngày'), findsOneWidget);

    await tester.tap(find.byKey(const Key('reintroduce-snp2.4')));
    await tester.pumpAndSettle();

    expect(repository.reintroducedIds, ['snp2.4']);
    expect(repository.progress.isRetired, isFalse);
    expect(repository.progress.reintroductionCount, 1);
    expect(repository.progress.currentIntelligenceLevel, 2);
    expect(find.text('🔁 Có thể mở lại'), findsNothing);
  });
}
