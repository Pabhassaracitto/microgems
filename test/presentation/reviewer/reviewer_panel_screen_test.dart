// APP-001-REVIEW-PANEL — widget test của Bảng duyệt.
//
// Kiểm: (1) bản release không có màn/màn trống khi cờ preview tắt;
// (2) ô "PO xác nhận" chỉ bật cho peer_reviewed; (3) số đếm + bộ lọc;
// (4) nút sao chép đưa đúng văn bản vào Clipboard.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/presentation/screens/reviewer/review_row.dart';
import 'package:microgems/presentation/screens/reviewer/reviewer_panel_screen.dart';
import 'package:microgems/services/po_confirmation_service.dart';

import '../../data/hive_test_support.dart';

/// Dữ liệu giả đủ **5 trạng thái**.
List<ReviewRow> rowsWithAllStatuses() => ReviewRow.fromBits([
      makeBitHiveModel(
        id: 'dc1',
        levelCount: 2,
        levelStatuses: {1: QAStatus.approved, 2: QAStatus.peerReviewed},
        bitStatus: QAStatus.approved,
      ),
      makeBitHiveModel(
        id: 'dc2',
        levelCount: 2,
        levelStatuses: {1: QAStatus.selfChecked, 2: QAStatus.disputed},
        bitStatus: QAStatus.disputed,
      ),
      makeBitHiveModel(
        id: 'dc3',
        levelCount: 2,
        levelStatuses: {1: QAStatus.draft, 2: QAStatus.peerReviewed},
        bitStatus: QAStatus.peerReviewed,
      ),
    ]);

Widget wrap(Widget child) => ProviderScope(
      child: MaterialApp(home: child),
    );

/// Dựng màn duyệt trên sân khấu **ca** để ListView dựng hết 6 dòng
/// (ListView dựng lười — mặc định 800×600 chỉ thấy vài dòng đầu).
Future<void> pumpPanel(
  WidgetTester tester, {
  required bool enabled,
  PoConfirmationStore? store,
  DateTime? today,
}) async {
  tester.view.physicalSize = const Size(900, 2000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    wrap(ReviewerPanelScreen(
      enabled: enabled,
      rowsOverride: rowsWithAllStatuses(),
      storeOverride: store ?? InMemoryPoConfirmationStore(),
      today: today,
    )),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('Bản release không có Bảng duyệt (D26)', () {
    testWidgets('enabled=false → không dựng danh sách duyệt nào',
        (tester) async {
      await pumpPanel(tester, enabled: false);

      expect(find.text('Bảng duyệt chỉ có ở bản xem trước.'), findsOneWidget);
      expect(find.byKey(const Key('reviewer-list')), findsNothing);
      expect(find.byKey(const Key('reviewer-copy-footer')), findsNothing);
    });
  });

  group('Số đếm và danh sách', () {
    testWidgets('đếm đúng 5 trạng thái trên dữ liệu giả', (tester) async {
      await pumpPanel(tester, enabled: true);

      final counts = tester.widget<Text>(find.byKey(const Key('reviewer-counts')));
      expect(
        counts.data,
        'approved 1 · peer_reviewed 2 · self_checked 1 · disputed 1 · draft 1',
      );
      expect(find.byKey(const Key('reviewer-list')), findsOneWidget);
      // 6 dòng (3 Bit × 2 level) — dòng đầu là dc1#1
      expect(find.text('dc1#1'), findsOneWidget);
      expect(find.text('dc3#2'), findsOneWidget);
    });

    testWidgets('lọc theo trạng thái thu hẹp danh sách, và "Tất cả" trả lại',
        (tester) async {
      await pumpPanel(tester, enabled: true);

      await tester.tap(
        find.byKey(const Key('reviewer-chip-status-peer_reviewed')),
      );
      await tester.pumpAndSettle();

      expect(find.text('dc1#2'), findsOneWidget);
      expect(find.text('dc3#2'), findsOneWidget);
      expect(find.text('dc1#1'), findsNothing);

      await tester.tap(find.byKey(const Key('reviewer-chip-status-all')));
      await tester.pumpAndSettle();
      expect(find.text('dc1#1'), findsOneWidget);
    });

    testWidgets('ô tìm kiếm lọc theo bit_id', (tester) async {
      await pumpPanel(tester, enabled: true);

      await tester.enterText(find.byKey(const Key('reviewer-search')), 'dc2');
      await tester.pumpAndSettle();

      expect(find.text('dc2#1'), findsOneWidget);
      expect(find.text('dc1#1'), findsNothing);

      await tester.enterText(find.byKey(const Key('reviewer-search')), 'zzz');
      await tester.pumpAndSettle();
      expect(find.text('Không có dòng nào khớp bộ lọc.'), findsOneWidget);
    });
  });

  group('Ô "PO xác nhận"', () {
    testWidgets('chỉ có ở dòng peer_reviewed', (tester) async {
      await pumpPanel(tester, enabled: true);

      // 2 dòng peer_reviewed → 2 ô; approved/self_checked/disputed/draft → 0 ô.
      expect(find.byKey(const Key('reviewer-confirm-dc1#2')), findsOneWidget);
      expect(find.byKey(const Key('reviewer-confirm-dc3#2')), findsOneWidget);
      expect(find.byKey(const Key('reviewer-confirm-dc1#1')), findsNothing);
      expect(find.byKey(const Key('reviewer-confirm-dc2#1')), findsNothing);
      expect(find.byKey(const Key('reviewer-confirm-dc2#2')), findsNothing);
      expect(find.byKey(const Key('reviewer-confirm-dc3#1')), findsNothing);
    });

    testWidgets('tích ô → ghi vào store và chép danh sách đúng định dạng',
        (tester) async {
      final store = InMemoryPoConfirmationStore();
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(() {
        tester.binding.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null);
      });

      await pumpPanel(
        tester,
        enabled: true,
        store: store,
        today: DateTime(2026, 12, 10),
      );

      await tester.tap(find.byKey(const Key('reviewer-confirm-dc3#2')));
      await tester.pumpAndSettle();
      expect(store.isConfirmed('dc3#2'), isTrue);

      await tester.tap(find.byKey(const Key('reviewer-copy-footer')));
      await tester.pumpAndSettle();

      expect(copied, '# PO xác nhận — MicroGems — 2026-12-10\ndc3#2');
      expect(find.textContaining('Đã chép 1 dòng'), findsOneWidget);
    });

    testWidgets('bỏ tích → xoá khỏi store', (tester) async {
      final store = InMemoryPoConfirmationStore({'dc1#2': '2026-12-10'});
      await pumpPanel(tester, enabled: true, store: store);

      final checkbox = tester.widget<Checkbox>(
        find.byKey(const Key('reviewer-confirm-dc1#2')),
      );
      expect(checkbox.value, isTrue);

      await tester.tap(find.byKey(const Key('reviewer-confirm-dc1#2')));
      await tester.pumpAndSettle();
      expect(store.isConfirmed('dc1#2'), isFalse);
    });
  });

  group('Xem chi tiết', () {
    testWidgets('chạm dòng hiện fact_vi, fact_pali, citation, dispute_note',
        (tester) async {
      await pumpPanel(tester, enabled: true);

      await tester.tap(find.byKey(const Key('reviewer-row-dc2#2')));
      await tester.pumpAndSettle();

      expect(find.text('Sự thật (Việt)'), findsOneWidget);
      expect(find.text('Sự thật 2 của dc2'), findsOneWidget);
      expect(find.text('Sự thật (Pali)'), findsOneWidget);
      expect(find.text('Pāḷi 2'), findsOneWidget);
      expect(find.text('Trích dẫn'), findsOneWidget);
    });
  });
}
