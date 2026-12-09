// Spec v2.0 §1.2 — Intelligence Program Renderer (chế độ trẻ em).
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/domain/content/intelligence_renderer.dart';
import 'package:microgems/domain/entities/bit_entity.dart';
import 'package:microgems/presentation/widgets/child_card_view.dart';

BitEntity _bit({
  String id = 'snp1.1',
  List<int> levels = const [1, 2, 3],
  String audioVi = '',
}) =>
    BitEntity(
      id: id,
      bitType: BitType.sutta,
      pitaka: Pitaka.sutta,
      nikaya: 'khuddaka',
      collection: 'sutta_nipata',
      categoryId: 'foundation_suttas',
      ref: 'Sn 1.1',
      nameVi: 'Kinh Rắn',
      namePali: 'Uraga Sutta',
      imagePath: 'assets/bits/$id.webp',
      audioViPath: audioVi,
      audioPaliPath: '',
      intelligencePrograms: [
        for (final l in levels)
          IntelligenceUnit(
            level: l,
            factVi: 'Sự thật level $l ' * 4,
            citation: 'Sn 1.1',
            citationFull: 'Sutta Nipāta 1.1',
            qaStatus: QAStatus.approved,
          ),
      ],
      qaStatus: QAStatus.approved,
    );

void main() {
  group('Vòng đời 30 lượt / giai đoạn', () {
    final bit = _bit();

    test('0–29 lượt: thẻ tên; 30 → Level 1; 60 → Level 2; 90 → Level 3', () {
      expect(IntelligenceRenderer.unlockedLevel(bit, 0), 0);
      expect(IntelligenceRenderer.unlockedLevel(bit, 29), 0);
      expect(IntelligenceRenderer.unlockedLevel(bit, 30), 1);
      expect(IntelligenceRenderer.unlockedLevel(bit, 59), 1);
      expect(IntelligenceRenderer.unlockedLevel(bit, 60), 2);
      expect(IntelligenceRenderer.unlockedLevel(bit, 90), 3);
      expect(IntelligenceRenderer.unlockedLevel(bit, 500), 3); // không vượt số level
    });

    test('hoàn thành sau 30 × (số level + 1) lượt', () {
      expect(IntelligenceRenderer.viewsToComplete(bit), 120);
      expect(IntelligenceRenderer.isComplete(bit, 119), isFalse);
      expect(IntelligenceRenderer.isComplete(bit, 120), isTrue);
    });

    test('mốc mở level mới', () {
      expect(IntelligenceRenderer.unlockedNewLevel(bit, 29, 30), isTrue);
      expect(IntelligenceRenderer.unlockedNewLevel(bit, 30, 31), isFalse);
      expect(IntelligenceRenderer.viewsToNextStage(bit, 0), 30);
      expect(IntelligenceRenderer.viewsToNextStage(bit, 45), 15);
      expect(IntelligenceRenderer.viewsToNextStage(bit, 120), 0);
    });

    test('level phải liên tục từ 1: thiếu Level 2 → dừng ở Level 1', () {
      final gap = _bit(levels: [1, 3]);
      expect(IntelligenceRenderer.availableLevels(gap), 1);
      expect(IntelligenceRenderer.unlockedLevel(gap, 90), 1);
    });

    test('chưa có level nào được duyệt → chỉ có thẻ tên, xong ở 30 lượt', () {
      final none = _bit(levels: []);
      expect(IntelligenceRenderer.cardFor(none, 200).level, 0);
      expect(IntelligenceRenderer.viewsToComplete(none), 30);
    });

    test('cardFor trả về đúng sự thật của level', () {
      final c = IntelligenceRenderer.cardFor(bit, 65);
      expect(c.level, 2);
      expect(c.unit!.level, 2);
      expect(c.isProgram, isTrue);
      expect(IntelligenceRenderer.cardFor(bit, 3).isProgram, isFalse);
    });
  });

  group('Thời gian hiển thị & audio', () {
    final bit = _bit();

    test('thẻ tên giữ đúng tốc độ hồ sơ (Doman 500–2000ms)', () {
      final c = IntelligenceRenderer.cardFor(bit, 0);
      expect(IntelligenceRenderer.displayMs(c, 800), 800);
      expect(IntelligenceRenderer.displayMs(c, 1500), 1500);
    });

    test('thẻ sự thật: theo audio nếu có, không thì theo thời gian đọc to', () {
      final c = IntelligenceRenderer.cardFor(bit, 30);
      expect(
        IntelligenceRenderer.displayMs(c, 800,
            audio: const Duration(seconds: 6)),
        6000 + IntelligenceRenderer.audioTailMs,
      );
      final est = IntelligenceRenderer.displayMs(c, 800);
      expect(est, greaterThanOrEqualTo(IntelligenceRenderer.minProgramMs));
      expect(est, lessThanOrEqualTo(IntelligenceRenderer.maxProgramMs));
      expect(
        IntelligenceRenderer.displayMs(c, 800,
            audio: const Duration(minutes: 2)),
        IntelligenceRenderer.maxProgramMs,
      );
    });

    test('đường dẫn audio: quy ước phẳng D34, audio_vi trong JSON được ưu tiên', () {
      expect(
        IntelligenceRenderer.audioPathFor(IntelligenceRenderer.cardFor(bit, 0)),
        'assets/audio/snp1.1_name_vi.mp3',
      );
      expect(
        IntelligenceRenderer.audioPathFor(IntelligenceRenderer.cardFor(bit, 61)),
        'assets/audio/snp1.1_l2_vi.mp3',
      );
      expect(
        IntelligenceRenderer.levelAudioPath('dn16', 1, pali: true),
        'assets/audio/dn16_l1_pi.mp3',
      );
      expect(
        IntelligenceRenderer.nameAudioPath('dn16', pali: true),
        'assets/audio/dn16_name_pi.mp3',
      );
      final custom = _bit(audioVi: 'assets/audio/x.mp3');
      expect(
        IntelligenceRenderer.audioPathFor(
            IntelligenceRenderer.cardFor(custom, 0)),
        'assets/audio/x.mp3',
      );
    });
  });

  group('Nạp sẵn audio (AC-37)', () {
    test('cửa sổ 5 clip từ thẻ hiện tại, bỏ clip chưa có, không trùng', () {
      final cards = [
        for (var i = 0; i < 8; i++)
          IntelligenceRenderer.cardFor(_bit(id: 'b$i'), i.isEven ? 0 : 30),
      ];
      // b3 chưa có audio; b5 xuất hiện hai lần
      final withDup = [...cards.take(6), cards[5], ...cards.skip(6)];
      final have = {
        for (final c in withDup) IntelligenceRenderer.audioPathFor(c),
      }..remove(IntelligenceRenderer.audioPathFor(cards[3]));
      final paths =
          IntelligenceRenderer.prefetchPaths(withDup, 1, have.contains);
      expect(paths, [
        'assets/audio/b1_l1_vi.mp3',
        'assets/audio/b2_name_vi.mp3',
        'assets/audio/b4_name_vi.mp3',
        'assets/audio/b5_l1_vi.mp3',
        'assets/audio/b6_name_vi.mp3',
      ]);
      expect(
        IntelligenceRenderer.prefetchPaths(withDup, 8, have.contains),
        ['assets/audio/b7_l1_vi.mp3'],
      );
    });
  });

  group('Chọn thẻ cho buổi học', () {
    test('bỏ thẻ đã cất, tối đa 5 thẻ sự thật, tối đa maxCards thẻ', () {
      final input = [
        for (var i = 0; i < 8; i++) (_bit(id: 'p$i'), 40, false), // Level 1
        for (var i = 0; i < 8; i++) (_bit(id: 'n$i'), 3, false), // thẻ tên
        (_bit(id: 'r'), 10, true), // đã cất
      ];
      final cards = IntelligenceRenderer.buildSession(input, maxCards: 30);
      expect(cards.where((c) => c.isProgram).length,
          IntelligenceRenderer.maxProgramCardsPerSession);
      expect(cards.where((c) => !c.isProgram).length, 8);
      expect(cards.any((c) => c.bit.id == 'r'), isFalse);

      final capped = IntelligenceRenderer.buildSession(input, maxCards: 6);
      expect(capped.length, 6);
    });
  });

  group('ChildCardView', () {
    Future<void> pump(WidgetTester tester, Widget w) => tester.pumpWidget(
          MaterialApp(home: Scaffold(body: w)),
        );

    testWidgets('thẻ tên chưa có ảnh → tên chữ lớn, không có chú thích',
        (tester) async {
      await pump(
          tester, ChildCardView(card: IntelligenceRenderer.cardFor(_bit(), 0)));
      expect(find.text('Kinh Rắn'), findsOneWidget);
      expect(find.text('Uraga Sutta'), findsOneWidget);
      expect(find.byKey(const ValueKey('read-aloud-caption')), findsNothing);
    });

    testWidgets('thẻ sự thật chưa có audio → hiện chữ cho cha mẹ đọc to',
        (tester) async {
      await pump(
          tester, ChildCardView(card: IntelligenceRenderer.cardFor(_bit(), 30)));
      expect(find.byKey(const ValueKey('read-aloud-caption')), findsOneWidget);
      expect(find.textContaining('Level 1'), findsOneWidget);
    });

    testWidgets('thẻ sự thật có audio → không hiện chữ (bé nghe audio)',
        (tester) async {
      await pump(
        tester,
        ChildCardView(
          card: IntelligenceRenderer.cardFor(_bit(), 30),
          hasAudio: true,
        ),
      );
      expect(find.byKey(const ValueKey('read-aloud-caption')), findsNothing);
    });

    testWidgets('có ảnh → hiện ảnh toàn màn hình (lỗi ảnh → rơi về tên)',
        (tester) async {
      await pump(
        tester,
        ChildCardView(
          card: IntelligenceRenderer.cardFor(_bit(), 0),
          hasImage: true,
        ),
      );
      expect(find.byKey(const ValueKey('child-card-image')), findsOneWidget);
    });
  });
}
