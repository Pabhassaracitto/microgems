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
import 'package:microgems/presentation/providers/profile_provider.dart';
import 'package:microgems/services/qa_gate_service.dart';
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

  group('ProfileState (lỗi tạo hồ sơ xong đứng im)', () {
    ChildProfileHive mk(String id, String name) => ChildProfileHive(
          id: id,
          name: name,
          createdAt: DateTime(2026, 1, 1),
        );

    test('không có hồ sơ → activeProfile = null', () {
      expect(const ProfileState().activeProfile, isNull);
    });

    test('giữ đúng hồ sơ đang chọn, không quay về hồ sơ đầu tiên', () {
      final state = ProfileState(
        activeProfileId: 'b',
        allProfiles: [mk('a', 'Bé An'), mk('b', 'Bé Bình')],
      );
      expect(state.activeProfile!.name, 'Bé Bình');
    });

    test('id không tồn tại → rơi về hồ sơ đầu tiên', () {
      final state = ProfileState(
        activeProfileId: 'x',
        allProfiles: [mk('a', 'Bé An')],
      );
      expect(state.activeProfile!.id, 'a');
    });

    test('activeCategories mặc định là list có thể thêm', () {
      final p = mk('a', 'Bé An');
      p.activeCategories = [...p.activeCategories, 'khuddaka_sutta_nipata'];
      expect(p.activeCategories, ['khuddaka_sutta_nipata']);
    });
  });

  group('QA Gate — Spec v2.0 §1.4 (chỉ approved)', () {
    BitEntity bit({
      required QAStatus bitStatus,
      QAStatus level1Status = QAStatus.approved,
    }) =>
        BitEntity(
          id: 'sn2.4',
          bitType: BitType.sutta,
          pitaka: Pitaka.sutta,
          nikaya: 'khuddaka',
          collection: 'sutta_nipata',
          categoryId: 'khuddaka_sutta_nipata',
          ref: 'Sn 2.4',
          nameVi: 'Kinh Hạnh Phúc',
          namePali: 'Maṅgala Sutta',
          imagePath: '',
          audioViPath: '',
          audioPaliPath: '',
          intelligencePrograms: [
            IntelligenceUnit(
              level: 1,
              factVi: 'Không thân cận kẻ ác, thân cận người hiền.',
              citation: 'Sn 2.4',
              citationFull: 'Sutta Nipāta 2.4',
              qaStatus: level1Status,
            ),
          ],
          qaStatus: bitStatus,
        );

    test('approved + level 1 approved → phát hành', () {
      expect(QAGateService.canRelease(bit(bitStatus: QAStatus.approved)), isTrue);
    });

    test('peerReviewed → bị chặn (trước đây được cho qua)', () {
      expect(
        QAGateService.canRelease(bit(bitStatus: QAStatus.peerReviewed)),
        isFalse,
      );
    });

    test('disputed / draft → bị chặn', () {
      expect(QAGateService.canRelease(bit(bitStatus: QAStatus.disputed)), isFalse);
      expect(QAGateService.canRelease(bit(bitStatus: QAStatus.draft)), isFalse);
    });

    test('Bit approved nhưng level 1 chưa approved → bị chặn', () {
      expect(
        QAGateService.canRelease(
          bit(bitStatus: QAStatus.approved, level1Status: QAStatus.peerReviewed),
        ),
        isFalse,
      );
    });
  });
}
