// APP-004-NGUON-GIAY-PHEP — widget test mục "Nguồn & giấy phép" (D37).
//
// Mẫu giống chu_giai_toggle_test: mở Hive + ghi hồ sơ trong setUp
// (ngoài FakeAsync) — trong testWidgets chỉ pump, vì I/O thật sẽ treo test.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/datasources/local/hive_init.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/presentation/screens/about/nguon_giay_phep_screen.dart';
import 'package:microgems/presentation/screens/dashboard/dashboard_screen.dart';

import '../data/hive_test_support.dart';

ChildProfileHive _profile(
  String learnerType, {
  List<String> categories = const ['foundation_suttas'],
}) =>
    ChildProfileHive(
      id: 'p1',
      name: learnerType == LearnerType.layperson ? 'Hành giả thử' : 'Bé thử',
      createdAt: DateTime(2026, 1, 1),
      learnerType: learnerType,
      // foundation_suttas (không phải khuddaka...) → migrateLegacyCategories
      // không gọi save() → không có ghi Hive trong FakeAsync.
      activeCategories: categories,
    );

Future<void> pumpDashboard(WidgetTester tester) async {
  await tester.pumpWidget(
    const ProviderScope(
      child: MaterialApp(home: DashboardScreen()),
    ),
  );
  // Microtask start → FutureProvider dựng data → rebuild (mẫu _settle).
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
  await tester.pump(const Duration(milliseconds: 50));
  await tester.pump(const Duration(milliseconds: 50));
}

/// Bấm mục "Nguồn & giấy phép" và đợi route mở xong (không pumpAndSettle:
/// LinearProgressIndicator của provider còn loading sẽ không bao giờ settle).
Future<void> openNguonScreen(WidgetTester tester) async {
  final tile = find.byKey(const Key('nguon-giay-phep-tile'));
  await tester.ensureVisible(tile);
  await tester.pump();
  await tester.tap(tile);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  group('Cài đặt chế độ Bé (thân Dashboard)', () {
    late HiveTestDatabase db;

    setUp(() async {
      db = HiveTestDatabase();
      await db.open();
      await HiveInit.profiles.add(_profile(LearnerType.child));
    });

    tearDown(() async {
      await db.close();
    });

    testWidgets('mục "Nguồn & giấy phép" hiện ở Cài đặt', (tester) async {
      await pumpDashboard(tester);

      expect(find.byKey(const Key('nguon-giay-phep-tile')), findsOneWidget);
      expect(find.text('Nguồn & giấy phép'), findsOneWidget);
    });

    testWidgets('bấm vào → màn đủ 6 nhóm nguồn theo NOTICE', (tester) async {
      await pumpDashboard(tester);
      await openNguonScreen(tester);

      expect(find.byType(NguonGiayPhepScreen), findsOneWidget);
      for (final needle in <String>[
        'Vipassana Research Institute',
        'tipitaka.org',
        'SuttaCentral',
        'suttacentral.net',
        'HT. Thích Minh Châu',
        'Arena.ai',
        'Noto Sans',
        'SIL Open Font License 1.1',
        'PolyForm Noncommercial 1.0.0',
        'CC BY-NC-SA 4.0',
        'github.com/Pabhassaracitto/microgems',
      ]) {
        expect(
          find.textContaining(needle),
          findsWidgets,
          reason: 'thiếu nguồn: $needle',
        );
      }
    });

    testWidgets('nút "Giấy phép phần mềm" mở LicensePage', (tester) async {
      await pumpDashboard(tester);
      await openNguonScreen(tester);

      final button = find.byKey(const Key('giay-phep-phan-mem-button'));
      await tester.ensureVisible(button);
      await tester.pump();
      await tester.tap(button);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.byType(LicensePage), findsOneWidget);
    });
  });

  group('Cài đặt chế độ Hành giả (_PractitionerBody)', () {
    late HiveTestDatabase db;

    setUp(() async {
      db = HiveTestDatabase();
      await db.open();
      // Danh mục rỗng → không dựng _PractitionerCategoryTile (Container chứa
      // ListTile chỉ có nền màu — assert debug "ListTile background color"
      // của Flutter 3.50 bắn trong widget test; widget đó là code sẵn có,
      // ngoài phạm vi APP-004 nên không sửa).
      await HiveInit.profiles
          .add(_profile(LearnerType.layperson, categories: const []));
    });

    tearDown(() async {
      await db.close();
    });

    testWidgets('mục "Nguồn & giấy phép" hiện ở Cài đặt', (tester) async {
      await pumpDashboard(tester);

      // Diagnostic: gộp exception (nếu có) + số widget tìm thấy vào reason
      // để annotation "First test error" của CI hiển thị chi tiết.
      final exception = tester.takeException();
      final tiles =
          find.byKey(const Key('nguon-giay-phep-tile')).evaluate().length;
      final titles = find.text('Nguồn & giấy phép').evaluate().length;
      expect(
        exception == null && tiles == 1 && titles == 1,
        isTrue,
        reason: 'Error: exception=$exception | tiles=$tiles | titles=$titles',
      );
    });
  });
}
