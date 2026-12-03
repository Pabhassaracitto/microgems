// Tests for MicroGems — thay thế test counter mặc định của Flutter.
//
// Các test này không cần Hive/DB thật:
// - SeededShuffle: tính chất AC-10 (cùng seed → cùng thứ tự, khác seed → khác thứ tự)
// - BitCardWidget: render tên Việt/Pali của thẻ
// - AppConstants: hằng số Doman theo PRD v4.0

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/core/constants/app_constants.dart';
import 'package:microgems/core/utils/seeded_shuffle.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/domain/entities/bit_entity.dart';
import 'package:microgems/presentation/widgets/bit_card_widget.dart';

void main() {
  group('SeededShuffle (AC-10)', () {
    test('cùng seed cho ra cùng thứ tự', () {
      final items = List.generate(10, (i) => i);
      final a = SeededShuffle.shuffle(items: items, seed: 42);
      final b = SeededShuffle.shuffle(items: items, seed: 42);
      expect(a, equals(b));
    });

    test('seed khác nhau cho ra thứ tự khác (với danh sách đủ lớn)', () {
      final items = List.generate(20, (i) => i);
      final a = SeededShuffle.shuffle(items: items, seed: 1);
      final b = SeededShuffle.shuffle(items: items, seed: 2);
      expect(a, isNot(equals(b)));
    });

    test('không làm mất phần tử nào', () {
      final items = List.generate(15, (i) => i);
      final shuffled = SeededShuffle.shuffle(items: items, seed: 7);
      expect(shuffled.toSet(), equals(items.toSet()));
      expect(shuffled.length, equals(items.length));
    });
  });

  group('AppConstants (PRD v4.0)', () {
    test('hằng số Doman đúng spec', () {
      expect(AppConstants.defaultDisplayMs, 800);
      expect(AppConstants.minDisplayMs, 500);
      expect(AppConstants.maxDisplayMs, 2000);
      expect(AppConstants.maxSessionCards, 30); // AC-09
      expect(AppConstants.sessionsPerDay, 3); // AC-11
      expect(AppConstants.viewsToRetire, 30); // AC-14
      expect(AppConstants.maxActiveCategories, 10); // AC-22
    });
  });

  group('BitCardWidget', () {
    testWidgets('hiển thị tên Việt và Pali của thẻ', (tester) async {
      final bit = BitEntity(
        id: 'sn1.1',
        bitType: BitType.sutta,
        pitaka: Pitaka.sutta,
        nikaya: 'khuddaka',
        collection: 'sutta_nipata',
        categoryId: 'khuddaka_sutta_nipata',
        ref: 'Sn 1.1',
        nameVi: 'Kinh Rắn',
        namePali: 'Uraga Sutta',
        imagePath: '',
        audioViPath: '',
        audioPaliPath: '',
        intelligencePrograms: const [],
        qaStatus: QAStatus.approved,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BitCardWidget(bit: bit, isFastMode: true),
          ),
        ),
      );

      expect(find.text('Kinh Rắn'), findsOneWidget);
      expect(find.text('Uraga Sutta'), findsOneWidget);
    });
  });
}
