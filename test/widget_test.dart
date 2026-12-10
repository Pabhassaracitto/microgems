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
import 'package:microgems/core/utils/natural_order.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/domain/entities/bit_entity.dart';
import 'package:microgems/presentation/providers/profile_provider.dart';
import 'package:microgems/services/qa_gate_service.dart';
import 'package:microgems/domain/srs/srs_scheduler.dart';
import 'package:microgems/presentation/widgets/bit_card_widget.dart';

void main() {
  test('naturalIdCompare: dc2 trước dc10, an3.65 trước an10.60', () {
    final ids = ['dc10', 'dc2', 'dc1', 'an10.60', 'an3.65', 'snp2.4', 'snp1.8'];
    ids.sort(naturalIdCompare);
    expect(ids, ['an3.65', 'an10.60', 'dc1', 'dc2', 'dc10', 'snp1.8', 'snp2.4']);
  });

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

    test('giới hạn Dashboard tối đa 10 mục học đang hoạt động (AC-22)', () {
      final p = ChildProfileHive(
        id: 'a',
        name: 'Bé An',
        createdAt: DateTime(2026, 1, 1),
        activeCategories: List.generate(9, (i) => 'category-$i'),
      );
      expect(p.canAddCategory, isTrue);

      p.activeCategories = List.generate(10, (i) => 'category-$i');
      expect(p.canAddCategory, isFalse);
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

  // ─── D22: Chế độ Hành giả ────────────────────────────────

  group('SrsScheduler (SM-2, D22)', () {
    // 10:30 sáng — khoảng theo ngày tính từ 0h của ngày ôn
    final now = DateTime(2026, 12, 3, 10, 30);
    final today = DateTime(2026, 12, 3);
    const fresh = SrsState();

    test('thẻ mới: Nhớ → 1 ngày, Dễ → 4 ngày, Khó → 1 ngày', () {
      final good = SrsScheduler.schedule(fresh, ReviewRating.good, now);
      expect(good.state.intervalDays, 1);
      expect(good.state.repetitions, 1);
      expect(good.dueAt, today.add(const Duration(days: 1)));

      final easy = SrsScheduler.schedule(fresh, ReviewRating.easy, now);
      expect(easy.state.intervalDays, 4);
      expect(easy.state.ease, closeTo(2.65, 1e-9));

      final hard = SrsScheduler.schedule(fresh, ReviewRating.hard, now);
      expect(hard.state.intervalDays, 1);
      expect(hard.state.ease, closeTo(2.35, 1e-9));
    });

    test('chuỗi Nhớ: 1 → 3 → 8 (3 × 2.5 = 7.5 → 8)', () {
      var s = fresh;
      final intervals = <int>[];
      for (var i = 0; i < 3; i++) {
        s = SrsScheduler.schedule(s, ReviewRating.good, now).state;
        intervals.add(s.intervalDays);
      }
      expect(intervals, [1, 3, 8]);
    });

    test('Quên: ôn lại sau 10 phút, reset chuỗi, giảm hệ số dễ, +1 lapse', () {
      const learned =
          SrsState(repetitions: 4, ease: 2.5, intervalDays: 30, lapses: 0);
      final r = SrsScheduler.schedule(learned, ReviewRating.again, now);
      expect(r.dueAt, now.add(const Duration(minutes: 10)));
      expect(r.state.repetitions, 0);
      expect(r.state.lapses, 1);
      expect(r.state.ease, closeTo(2.3, 1e-9));
    });

    test('hệ số dễ không xuống dưới 1.3', () {
      var s = fresh;
      for (var i = 0; i < 20; i++) {
        s = SrsScheduler.schedule(s, ReviewRating.again, now).state;
      }
      expect(s.ease, SrsScheduler.minEase);
    });

    test('khoảng ôn không vượt quá giới hạn tối đa', () {
      const old = SrsState(repetitions: 10, ease: 3.0, intervalDays: 300);
      final r = SrsScheduler.schedule(old, ReviewRating.easy, now);
      expect(r.state.intervalDays, AppConstants.maxIntervalDays);
    });

    test('thuần thục khi khoảng ≥ 21 ngày', () {
      expect(SrsScheduler.isMastered(const SrsState(intervalDays: 20)), isFalse);
      expect(SrsScheduler.isMastered(const SrsState(intervalDays: 21)), isTrue);
    });

    test('preview: Quên = 10 phút, thẻ mới Nhớ = 1 ngày', () {
      final p = SrsScheduler.preview(fresh, now);
      expect(SrsScheduler.formatInterval(p[ReviewRating.again]!), '10 phút');
      expect(SrsScheduler.formatInterval(p[ReviewRating.good]!), '1 ngày');
      expect(SrsScheduler.formatInterval(p[ReviewRating.easy]!), '4 ngày');
    });

    test('formatInterval', () {
      expect(SrsScheduler.formatInterval(const Duration(days: 21)), '3 tuần');
      expect(SrsScheduler.formatInterval(const Duration(days: 90)), '3 tháng');
      expect(SrsScheduler.formatInterval(const Duration(days: 365)), '1 năm');
    });
  });

  group('Hồ sơ Hành giả (D22)', () {
    ChildProfileHive profile(String type) => ChildProfileHive(
          id: 'p',
          name: 'Test',
          createdAt: DateTime(2026),
          learnerType: type,
        );

    test('hồ sơ mặc định là trẻ em (tương thích hồ sơ cũ)', () {
      final p = ChildProfileHive(id: 'x', name: 'X', createdAt: DateTime(2026));
      expect(p.learnerType, LearnerType.child);
      expect(p.isPractitioner, isFalse);
      expect(p.paliFirst, isFalse);
    });

    test('cư sĩ / người tu là Hành giả', () {
      expect(profile(LearnerType.layperson).isPractitioner, isTrue);
      expect(profile(LearnerType.monastic).isPractitioner, isTrue);
    });

    test('đổi id mục học cũ khuddaka_sutta_nipata → foundation_suttas', () {
      final p = ChildProfileHive(
        id: 'm',
        name: 'M',
        createdAt: DateTime(2026),
        activeCategories: ['khuddaka_sutta_nipata', 'foundation_suttas', 'x'],
      );
      expect(migrateLegacyCategories(p), isTrue);
      expect(p.activeCategories, ['foundation_suttas', 'x']);
      expect(migrateLegacyCategories(p), isFalse);
    });

    test('ReviewCard: đến hạn khi dueAt ≤ now', () {
      final now = DateTime(2026, 12, 3, 9);
      final card = ReviewCardHive(
        learnerId: 'p',
        bitId: 'b',
        dueAt: now,
        createdAt: now,
      );
      expect(card.isDue(now), isTrue);
      card.dueAt = now.add(const Duration(minutes: 1));
      expect(card.isDue(now), isFalse);
      expect(ReviewCardHive.keyFor('p', 'b'), 'p_b');
    });
  });

  group('Xem trước nội dung cho người kiểm duyệt (D26)', () {
    test('mặc định (không dart-define) chỉ approved', () {
      expect(QAGateService.contentPreview, isFalse);
      expect(QAGateService.isVisibleStatus(QAStatus.selfChecked), isFalse);
      expect(QAGateService.isVisibleStatus(QAStatus.approved), isTrue);
    });

    test('preview: self_checked/peer_reviewed hiện, draft/disputed vẫn chặn', () {
      bool v(QAStatus s) => QAGateService.isVisibleStatus(s, preview: true);
      expect(v(QAStatus.selfChecked), isTrue);
      expect(v(QAStatus.peerReviewed), isTrue);
      expect(v(QAStatus.draft), isFalse);
      expect(v(QAStatus.disputed), isFalse);
    });
  });
}
