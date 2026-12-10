// APP-002-CHU-GIAI-TOGGLE — widget test công tắc "Hiện chú giải" (D36 §3).
//
// Kiểm: (1) công tắc mặc định tắt, bật thì lưu bền; (2) tắt → không thấy chú
// giải, bật → thấy ở panel cha mẹ / màn "Nguồn & trích dẫn" / mặt sau thẻ màn
// Hành giả; (3) buổi học của bé không bao giờ hiện; (4) sheet chi tiết màn
// duyệt **luôn** hiện chú giải, không phụ thuộc công tắc.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/domain/content/intelligence_renderer.dart';
import 'package:microgems/domain/entities/bit_entity.dart';
import 'package:microgems/domain/entities/progress_entity.dart';
import 'package:microgems/domain/repositories/bit_repository.dart';
import 'package:microgems/presentation/providers/bit_provider.dart';
import 'package:microgems/presentation/screens/dashboard/dashboard_screen.dart';
import 'package:microgems/presentation/screens/intelligence/intelligence_program_screen.dart';
import 'package:microgems/presentation/screens/review/review_screen.dart';
import 'package:microgems/presentation/screens/reviewer/review_row.dart';
import 'package:microgems/presentation/screens/reviewer/reviewer_panel_screen.dart';
import 'package:microgems/presentation/widgets/child_card_view.dart';
import 'package:microgems/presentation/widgets/parent_ip_panel.dart';
import 'package:microgems/services/chu_giai_settings.dart';
import 'package:microgems/services/po_confirmation_service.dart';

import '../data/hive_test_support.dart';

const _chuGiaiText = 'Đây là câu chú giải thử.';
const _chuGiaiNguon = 'Chú giải thử (Sn 2.4)';
const _chuGiaiLabel = 'Chú giải · $_chuGiaiNguon';

/// Bit có1 level kèm chú giải (chuẩn bị cho cả3 màn).
BitEntity _makeBit() => BitEntity(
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
      intelligencePrograms: const [
        IntelligenceUnit(
          level: 1,
          factVi: 'Sự thật thử',
          citation: 'Sn 2.4',
          citationFull: 'Sutta Nipāta 2.4',
          qaStatus: QAStatus.approved,
          chuGiaiVi: _chuGiaiText,
          chuGiaiNguon: _chuGiaiNguon,
        ),
      ],
      qaStatus: QAStatus.approved,
    );

ChildProfileHive _makeProfile() => ChildProfileHive(
      id: 'c1',
      name: 'Bé thử',
      createdAt: DateTime(2026, 1, 1),
      activeCategories: const ['foundation_suttas'],
    );

/// Repository giả: trả đúng1 Bit đã duyệt, progress = null.
class _FakeBitRepository implements BitRepository {
  _FakeBitRepository(this.bits);

  final List<BitEntity> bits;

  @override
  Future<List<BitEntity>> getApprovedBitsForCategory({
    required String childId,
    required String categoryId,
  }) async =>
      bits;

  @override
  Future<List<BitEntity>> getAllBitsForCategory(String categoryId) async => bits;

  @override
  Future<void> recordView({
    required String childId,
    required String bitId,
  }) async {}

  @override
  Future<void> retireBit({
    required String childId,
    required String bitId,
  }) async {}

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
      null;

  @override
  Future<List<ProgressEntity>> getAllProgressForChild(String childId) async =>
      const [];
}

List<Override> _overrides(ChuGiaiStore store) => [
      bitRepositoryProvider.overrideWithValue(_FakeBitRepository([_makeBit()])),
      chuGiaiStoreProvider.overrideWithValue(store),
    ];

/// Bốn lần pump: microtask `start()` → FutureProvider dựng data → rebuild.
/// (Chỉ pump khung hình — KHÔNG mở/đóng Hive ở đây: I/O thật trong
/// `testWidgets` (FakeAsync) sẽ treo test.)
Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
  await tester.pump(const Duration(milliseconds: 50));
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  group('Công tắc "Hiện chú giải" (ChuGiaiSwitch)', () {
    testWidgets('mặc định tắt; bật thì lưu bền qua store', (tester) async {
      final store = InMemoryChuGiaiStore();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [chuGiaiStoreProvider.overrideWithValue(store)],
          child: const MaterialApp(home: Scaffold(body: ChuGiaiSwitch())),
        ),
      );

      expect(store.enabled, isFalse);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      expect(store.enabled, isTrue);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
    });
  });

  group('Panel cha mẹ (màn "Nguồn & trích dẫn")', () {
    Future<void> pumpPanel(WidgetTester tester, ChuGiaiStore store) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _overrides(store),
          child: MaterialApp(
            home: Scaffold(
              body: ParentIPPanel(bit: _makeBit(), currentLevel: 1),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Kinh Hạnh Phúc')); // mở ExpansionTile
      await tester.pump();
    }

    testWidgets('công tắc TẮT → không thấy chú giải', (tester) async {
      await pumpPanel(tester, InMemoryChuGiaiStore());

      expect(find.byKey(const ValueKey('chu-giai-block')), findsNothing);
      expect(find.text(_chuGiaiLabel), findsNothing);
      expect(find.text(_chuGiaiText), findsNothing);
    });

    testWidgets('công tắc BẬT → thấy chú giải dưới câu học', (tester) async {
      await pumpPanel(tester, InMemoryChuGiaiStore(true));

      expect(find.byKey(const ValueKey('chu-giai-block')), findsOneWidget);
      expect(find.text(_chuGiaiLabel), findsOneWidget);
      expect(find.text(_chuGiaiText), findsOneWidget);
    });
  });

  group('Màn "Nguồn & trích dẫn" (intelligence_program_screen)', () {
    // Mở/đóng Hive ở setUp/tearDown (vùng thật, ngoài FakeAsync của
    // testWidgets) — giống test/data/repositories/bit_repository_impl_test.
    late HiveTestDatabase db;

    setUp(() async {
      db = HiveTestDatabase();
      await db.open();
    });

    tearDown(() async {
      await db.close();
    });

    Future<void> pumpCitationScreen(WidgetTester tester, ChuGiaiStore store) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _overrides(store),
          child: const MaterialApp(
            home: IntelligenceProgramScreen(
              childId: 'c1',
              categoryId: 'foundation_suttas',
            ),
          ),
        ),
      );
      await _settle(tester);

      // Mở ExpansionTile của panel (nếu còn đóng) để khối chú giải nằm trong
      // cây widget — `find` không phụ thuộc nhưng tap thì cần thẻ hiển thị.
      final title = find.text('Kinh Hạnh Phúc');
      if (title.evaluate().isNotEmpty) {
        await tester.tap(title);
        await tester.pump();
      }
    }

    testWidgets('công tắc TẮT → không thấy chú giải', (tester) async {
      await pumpCitationScreen(tester, InMemoryChuGiaiStore());

      expect(find.byType(ParentIPPanel), findsOneWidget); // màn đã dựng
      expect(find.byKey(const ValueKey('chu-giai-block')), findsNothing);
      expect(find.text(_chuGiaiLabel), findsNothing);
    });

    testWidgets('công tắc BẬT → thấy chú giải', (tester) async {
      await pumpCitationScreen(tester, InMemoryChuGiaiStore(true));

      expect(find.byType(ParentIPPanel), findsOneWidget);
      expect(find.byKey(const ValueKey('chu-giai-block')), findsOneWidget);
      expect(find.text(_chuGiaiLabel), findsOneWidget);
    });
  });

  group('Mặt sau thẻ màn Hành giả (review_screen)', () {
    // Hive mở ở setUp/tearDown (vùng thật) — không mở trong testWidgets.
    late HiveTestDatabase db;

    setUp(() async {
      db = HiveTestDatabase();
      await db.open();
    });

    tearDown(() async {
      await db.close();
    });

    Future<void> pumpReview(WidgetTester tester, ChuGiaiStore store) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: _overrides(store),
          child: MaterialApp(home: ReviewScreen(profile: _makeProfile())),
        ),
      );
      await _settle(tester);
    }

    testWidgets('công tắc TẮT → không thấy chú giải', (tester) async {
      await pumpReview(tester, InMemoryChuGiaiStore());

      expect(find.text('Sự thật thử'), findsOneWidget); // thẻ đã dựng
      expect(find.byKey(const ValueKey('chu-giai-block')), findsNothing);
      expect(find.text(_chuGiaiLabel), findsNothing);
    });

    testWidgets('công tắc BẬT → thấy chú giải dưới câu học', (tester) async {
      await pumpReview(tester, InMemoryChuGiaiStore(true));

      expect(find.text('Sự thật thử'), findsOneWidget);
      expect(find.byKey(const ValueKey('chu-giai-block')), findsOneWidget);
      expect(find.text(_chuGiaiLabel), findsOneWidget);
      expect(find.text(_chuGiaiText), findsOneWidget);
    });
  });

  group('Buổi học của bé — không bao giờ hiện chú giải', () {
    testWidgets('kể cả khi công tắc đang BẬT, ChildCardView không hiện',
        (tester) async {
      final bit = _makeBit();
      final card = ChildCard(
        bit: bit,
        level: 1,
        unit: bit.intelligencePrograms.first,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            chuGiaiStoreProvider
                .overrideWithValue(InMemoryChuGiaiStore(true)), // ĐANG BẬT
          ],
          child: MaterialApp(
            home: Scaffold(
              body: ChildCardView(
                card: card,
                hasImage: false,
                hasAudio: false,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Sự thật thử'), findsOneWidget); // thẻ đã dựng thật
      expect(find.byKey(const ValueKey('chu-giai-block')), findsNothing);
      expect(find.text(_chuGiaiLabel), findsNothing);
      expect(find.text(_chuGiaiText), findsNothing);
    });

    test('session_screen / child_card_view không tham chiếu chú giải', () {
      // Chốt chặn cấu trúc: buổi học của bé không đọc công tắc và không
      // import khối chú giải — nên không bao giờ hiện (D36 §3).
      for (final path in [
        'lib/presentation/screens/session/session_screen.dart',
        'lib/presentation/widgets/child_card_view.dart',
      ]) {
        final src = File(path).readAsStringSync();
        expect(src.contains('ChuGiai'), isFalse,
            reason: '$path không được tham chiếu ChuGiai*');
        expect(src.contains('chu_giai'), isFalse,
            reason: '$path không được đọc trường chu_giai*');
        expect(src.contains('chuGiai'), isFalse,
            reason: '$path không được đọc trường chuGiai*');
      }
    });
  });

  group('Bảng duyệt (APP-001) — sheet chi tiết', () {
    testWidgets('luôn hiện chú giải, kể cả khi công tắc đang TẮT',
        (tester) async {
      const row = ReviewRow(
        bitId: 'snp2.4',
        level: 1,
        nameVi: 'Kinh Hạnh Phúc',
        namePali: 'Maṅgala Sutta',
        categoryId: 'foundation_suttas',
        status: QAStatus.peerReviewed,
        reviewedBy: null,
        factVi: 'Sự thật thử',
        factPali: null,
        citation: 'Sn 2.4',
        citationFull: 'Sutta Nipāta 2.4',
        disputeNote: null,
        chuGiaiVi: _chuGiaiText,
        chuGiaiNguon: _chuGiaiNguon,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            chuGiaiStoreProvider.overrideWithValue(InMemoryChuGiaiStore()), // tắt
          ],
          child: MaterialApp(
            home: ReviewerPanelScreen(
              enabled: true,
              rowsOverride: const [row],
              storeOverride: InMemoryPoConfirmationStore(),
            ),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.byKey(const Key('reviewer-row-snp2.4#1')));
      await tester.pumpAndSettle();

      expect(find.text(_chuGiaiLabel), findsOneWidget);
      expect(find.text(_chuGiaiText), findsOneWidget);
    });
  });
}
