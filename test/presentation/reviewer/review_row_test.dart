// APP-001-REVIEW-PANEL — lõi logic của Bảng duyệt (không cần widget).
//
// Kiểm: dựng dòng từ Bit, đếm theo 5 trạng thái, bộ lọc, và định dạng văn bản
// sao chép cho HUB (`tool/hoi_dong.py po`).

import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/presentation/screens/reviewer/review_row.dart';

import '../../data/hive_test_support.dart';

BitHiveModel bit(
  String id, {
  String categoryId = 'foundation_suttas',
  Map<int, QAStatus> levelStatuses = const {},
  String? reviewedBy,
}) {
  return BitHiveModel(
    id: id,
    bitType: BitType.sutta,
    pitaka: Pitaka.sutta,
    nikaya: 'khuddaka',
    collection: 'sutta_nipata',
    ref: 'Sn 2.4',
    nameVi: 'Tên Việt $id',
    namePali: 'Nāma Pāḷi $id',
    imagePath: '',
    audioViPath: '',
    audioPaliPath: '',
    intelligencePrograms: [
      for (var level = 1; level <= 2; level++)
        IntelligenceUnitHive(
          level: level,
          factVi: 'Sự thật $level',
          factPali: 'Pāḷi $level',
          citation: 'Sn 2.4',
          citationFull: 'Sutta Nipāta 2.4',
          qaStatus: levelStatuses[level] ?? QAStatus.peerReviewed,
          reviewedBy: reviewedBy,
          disputeNote: level == 2 ? 'Cần xem lại cách diễn ý' : null,
        ),
    ],
    qaStatus: QAStatus.peerReviewed,
    categoryId: categoryId,
  );
}

void main() {
  group('ReviewRow.fromBits', () {
    test('mỗi Bit × level là một dòng, xếp thứ tự tự nhiên rồi theo level', () {
      final rows = ReviewRow.fromBits([bit('dc10'), bit('dc2'), bit('snp2.4')]);

      expect(rows.map((r) => r.key).toList(), [
        'dc2#1',
        'dc2#2',
        'dc10#1',
        'dc10#2',
        'snp2.4#1',
        'snp2.4#2',
      ]);
    });

    test('giữ cả draft/disputed — màn duyệt không đi qua canRelease (D26)', () {
      final rows = ReviewRow.fromBits([
        bit(
          'dc1',
          levelStatuses: {
            1: QAStatus.draft,
            2: QAStatus.disputed,
          },
        ),
      ]);

      expect(rows.length, 2);
      expect(rows[0].status, QAStatus.draft);
      expect(rows[1].status, QAStatus.disputed);
    });

    test('giữ reviewed_by, dispute_note và trích dẫn để xem chi tiết', () {
      final rows = ReviewRow.fromBits([bit('dc1', reviewedBy: 'AI-1')]);

      expect(rows[0].reviewedBy, 'AI-1');
      expect(rows[1].disputeNote, 'Cần xem lại cách diễn ý');
      expect(rows[0].citationFull, 'Sutta Nipāta 2.4');
      expect(rows[0].canConfirm, isTrue);
      expect(rows[0].statusLabel, 'peer_reviewed');
    });
  });

  group('Số đếm theo 5 trạng thái', () {
    test('đủ 5 khoá, kể cả trạng thái chưa có dòng nào', () {
      final rows = ReviewRow.fromBits([
        bit('a', levelStatuses: {1: QAStatus.approved, 2: QAStatus.selfChecked}),
        bit('b', levelStatuses: {1: QAStatus.peerReviewed, 2: QAStatus.draft}),
        bit('c', levelStatuses: {1: QAStatus.disputed, 2: QAStatus.disputed}),
      ]);

      final counts = countByStatus(rows);
      expect(counts.length, 5);
      expect(counts[QAStatus.approved], 1);
      expect(counts[QAStatus.selfChecked], 1);
      expect(counts[QAStatus.peerReviewed], 1);
      expect(counts[QAStatus.draft], 1);
      expect(counts[QAStatus.disputed], 2);
    });
  });

  group('ReviewFilter', () {
    final rows = ReviewRow.fromBits([
      bit('an3.65', categoryId: 'foundation_suttas'),
      bit('mn10', categoryId: 'majjhima_nikaya'),
    ]);
    final mn10V1 = rows.firstWhere((r) => r.key == 'mn10#1');

    test('lọc theo trạng thái', () {
      final filtered = ReviewFilter(status: QAStatus.peerReviewed).apply(rows);
      expect(filtered.length, 4);

      final none = ReviewFilter(status: QAStatus.approved).apply(rows);
      expect(none, isEmpty);
    });

    test('lọc theo nhóm', () {
      final filtered =
          ReviewFilter(categoryId: 'majjhima_nikaya').apply(rows);
      expect(filtered.map((r) => r.bitId).toSet(), {'mn10'});
    });

    test('tìm theo bit_id (không phân biệt hoa thường)', () {
      final filtered = const ReviewFilter(query: 'MN10').apply(rows);
      expect(filtered.length, 2);
    });

    test('tìm theo tên Việt có dấu và Pali có dấu (bỏ dấu khi tìm)', () {
      // "Tên Việt mn10" → tìm "ten viet" phải khớp
      expect(const ReviewFilter(query: 'ten viet mn10').apply(rows).length, 2);
      // "Nāma Pāḷi mn10" → tìm "nama pali" phải khớp
      expect(const ReviewFilter(query: 'nama pali mn10').apply(rows).length, 2);
    });

    test('kết hợp trạng thái + nhóm + tìm kiếm', () {
      final filter = const ReviewFilter(
        status: QAStatus.peerReviewed,
        categoryId: 'foundation_suttas',
        query: 'an3',
      );
      expect(filter.apply(rows).map((r) => r.key).toList(), [
        'an3.65#1',
        'an3.65#2',
      ]);
      expect(filter.isActive, isTrue);
      expect(ReviewFilter.none.isActive, isFalse);
    });

    test('xem chi tiết một dòng cụ thể: fact/trích dẫn đúng', () {
      expect(mn10V1.bitId, 'mn10');
      expect(mn10V1.factVi, 'Sự thật 1');
      expect(mn10V1.factPali, 'Pāḷi 1');
    });
  });

  group('Văn bản sao chép cho HUB (đầu vào của hoi_dong.py po)', () {
    test('đúng dạng tiêu đề + dòng, thứ tự ổn định', () {
      final text = buildConfirmationText(
        ['dc10#2', 'snp2.4#1', 'dc6#2', 'dc2#1'],
        date: DateTime(2026, 12, 10),
      );

      expect(text, [
        '# PO xác nhận — MicroGems — 2026-12-10',
        'dc2#1',
        'dc6#2',
        'dc10#2',
        'snp2.4#1',
      ].join('\n'));
    });

    test('khử trùng lặp và không phụ thuộc thứ tự đầu vào', () {
      final a = buildConfirmationText(
        ['dc2#1', 'dc2#1', 'dc1#2'],
        date: DateTime(2026, 12, 10),
      );
      final b = buildConfirmationText(
        ['dc1#2', 'dc2#1'],
        date: DateTime(2026, 12, 10),
      );
      expect(a, b);
      expect(buildConfirmationLines(['dc2#10', 'dc2#2']), ['dc2#2', 'dc2#10']);
    });

    test('chưa xác nhận dòng nào → chỉ còn dòng tiêu đề', () {
      expect(
        buildConfirmationText([], date: DateTime(2026, 12, 10)),
        '# PO xác nhận — MicroGems — 2026-12-10',
      );
    });

    test('nhãn trạng thái và nhóm đúng chính tả dùng trong app', () {
      expect(statusLabelFor(QAStatus.peerReviewed), 'peer_reviewed');
      expect(statusLabelFor(QAStatus.selfChecked), 'self_checked');
      expect(statusLabelVi(QAStatus.disputed), 'Có tranh luận');
      expect(categoryLabel('majjhima_nikaya'), 'Trung Bộ');
      expect(categoryLabel('la_hoac'), 'la_hoac');
    });
  });

  group('Dữ liệu mẫu dùng chung với test Hive', () {
    test('makeBitHiveModel cho phép đặt trạng thái từng level', () {
      final model = makeBitHiveModel(
        id: 'dc7',
        levelStatuses: {1: QAStatus.peerReviewed, 2: QAStatus.draft},
      );
      final rows = ReviewRow.fromBits([model]);
      expect(rows[0].status, QAStatus.peerReviewed);
      expect(rows[1].status, QAStatus.draft);
      expect(rowKey('dc7', 1), 'dc7#1');
    });
  });
}
