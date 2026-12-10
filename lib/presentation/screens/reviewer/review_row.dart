import 'package:flutter/foundation.dart';

import '../../../core/utils/natural_order.dart';
import '../../../data/models/bit_hive_model.dart';

/// Một dòng của Bảng duyệt: **một Bit × một level** (APP-001-REVIEW-PANEL).
///
/// Màn duyệt lấy **mọi** trạng thái (kể cả `draft`/`disputed`) vì đây là màn của
/// người duyệt, không phải của người học — không đi qua `canRelease`/D26.
@immutable
class ReviewRow {
  final String bitId;
  final int level;
  final String nameVi;
  final String namePali;
  final String categoryId;
  final QAStatus status;
  final String? reviewedBy;
  final String factVi;
  final String? factPali;
  final String citation;
  final String citationFull;
  final String? disputeNote;

  /// APP-002-CHU-GIAI-TOGGLE / D36 §3: màn duyệt **luôn** hiện chú giải
  /// (không phụ thuộc công tắc "Hiện chú giải" của người học).
  final String chuGiaiVi;
  final String chuGiaiNguon;

  const ReviewRow({
    required this.bitId,
    required this.level,
    required this.nameVi,
    required this.namePali,
    required this.categoryId,
    required this.status,
    required this.reviewedBy,
    required this.factVi,
    required this.factPali,
    required this.citation,
    required this.citationFull,
    required this.disputeNote,
    this.chuGiaiVi = '',
    this.chuGiaiNguon = '',
  });

  /// Khoá dòng — đúng định dạng `python3 tool/hoi_dong.py po <file>` nhận.
  String get key => rowKey(bitId, level);

  /// Chỉ dòng `peer_reviewed` mới được PO xác nhận.
  bool get canConfirm => status == QAStatus.peerReviewed;

  String get statusLabel => statusLabelFor(status);

  /// Dựng danh sách dòng từ các Bit (thứ tự tự nhiên theo id, rồi theo level).
  static List<ReviewRow> fromBits(Iterable<BitHiveModel> bits) {
    final rows = <ReviewRow>[];
    for (final bit in bits) {
      final units = [...bit.intelligencePrograms]
        ..sort((a, b) => a.level.compareTo(b.level));
      for (final unit in units) {
        rows.add(
          ReviewRow(
            bitId: bit.id,
            level: unit.level,
            nameVi: bit.nameVi,
            namePali: bit.namePali,
            categoryId: bit.categoryId,
            status: unit.qaStatus,
            reviewedBy: unit.reviewedBy,
            factVi: unit.factVi,
            factPali: unit.factPali,
            citation: unit.citation,
            citationFull: unit.citationFull,
            disputeNote: unit.disputeNote,
            chuGiaiVi: unit.chuGiaiVi,
            chuGiaiNguon: unit.chuGiaiNguon,
          ),
        );
      }
    }
    rows.sort((a, b) {
      final c = naturalIdCompare(a.bitId, b.bitId);
      return c != 0 ? c : a.level.compareTo(b.level);
    });
    return rows;
  }
}

String rowKey(String bitId, int level) => '$bitId#$level';

/// 5 trạng thái theo thứ tự hiển thị (từ chặt nhất tới lỏng nhất).
const List<QAStatus> kQaStatusOrder = [
  QAStatus.approved,
  QAStatus.peerReviewed,
  QAStatus.selfChecked,
  QAStatus.disputed,
  QAStatus.draft,
];

String statusLabelFor(QAStatus status) => switch (status) {
      QAStatus.approved => 'approved',
      QAStatus.peerReviewed => 'peer_reviewed',
      QAStatus.selfChecked => 'self_checked',
      QAStatus.disputed => 'disputed',
      QAStatus.draft => 'draft',
    };

String statusLabelVi(QAStatus status) => switch (status) {
      QAStatus.approved => 'Đã duyệt',
      QAStatus.peerReviewed => 'Đã đồng nghiệp duyệt',
      QAStatus.selfChecked => 'Tự kiểm',
      QAStatus.disputed => 'Có tranh luận',
      QAStatus.draft => 'Nháp',
    };

String categoryLabel(String categoryId) => switch (categoryId) {
      'foundation_suttas' => 'Kinh nền tảng',
      'khuddaka_sutta_nipata' => 'Kinh Tập',
      'majjhima_nikaya' => 'Trung Bộ',
      'digha_nikaya' => 'Trường Bộ',
      'dhamma_concepts' => 'Khái niệm Pháp học',
      'vinaya_parajika' => 'Luật Tạng',
      'abhidhamma_cetasika' => 'Tâm sở Luận Tạng',
      _ => categoryId,
    };

/// Số dòng theo từng trạng thái (đủ 5 khoá, kể cả khi bằng 0).
Map<QAStatus, int> countByStatus(Iterable<ReviewRow> rows) {
  final counts = {for (final s in kQaStatusOrder) s: 0};
  for (final row in rows) {
    counts[row.status] = (counts[row.status] ?? 0) + 1;
  }
  return counts;
}

/// Bộ lọc của màn duyệt. `null` = không lọc. `query` tìm theo `bit_id` hoặc tên
/// (Việt không dấu / có dấu / Pali đều khớp nếu chứa chuỗi đã bỏ dấu).
@immutable
class ReviewFilter {
  final QAStatus? status;
  final String? categoryId;
  final String query;

  const ReviewFilter({this.status, this.categoryId, this.query = ''});

  static const ReviewFilter none = ReviewFilter();

  ReviewFilter copyWith({
    QAStatus? status,
    String? categoryId,
    String? query,
    bool clearStatus = false,
    bool clearCategory = false,
  }) {
    return ReviewFilter(
      status: clearStatus ? null : (status ?? this.status),
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      query: query ?? this.query,
    );
  }

  bool get isActive =>
      status != null || categoryId != null || query.trim().isNotEmpty;

  List<ReviewRow> apply(Iterable<ReviewRow> rows) {
    final needle = _fold(query.trim());
    return rows.where((row) {
      if (status != null && row.status != status) return false;
      if (categoryId != null && row.categoryId != categoryId) return false;
      if (needle.isEmpty) return true;
      return _fold(row.bitId).contains(needle) ||
          _fold(row.nameVi).contains(needle) ||
          _fold(row.namePali).contains(needle);
    }).toList();
  }
}

/// Chữ có dấu → chữ gốc, gộp tiếng Việt và Pali (ā ī ū ṅ ñ ṭ ḍ ṇ ḷ ṃ).
const Map<String, String> _foldMap = {
  'à': 'a', 'á': 'a', 'ả': 'a', 'ã': 'a', 'ạ': 'a',
  'ă': 'a', 'ằ': 'a', 'ắ': 'a', 'ẳ': 'a', 'ẵ': 'a', 'ặ': 'a',
  'â': 'a', 'ầ': 'a', 'ấ': 'a', 'ẩ': 'a', 'ẫ': 'a', 'ậ': 'a',
  'ā': 'a',
  'đ': 'd',
  'è': 'e', 'é': 'e', 'ẻ': 'e', 'ẽ': 'e', 'ẹ': 'e',
  'ê': 'e', 'ề': 'e', 'ế': 'e', 'ể': 'e', 'ễ': 'e', 'ệ': 'e',
  'ì': 'i', 'í': 'i', 'ỉ': 'i', 'ĩ': 'i', 'ị': 'i', 'ī': 'i',
  'ò': 'o', 'ó': 'o', 'ỏ': 'o', 'õ': 'o', 'ọ': 'o',
  'ô': 'o', 'ồ': 'o', 'ố': 'o', 'ổ': 'o', 'ỗ': 'o', 'ộ': 'o',
  'ơ': 'o', 'ờ': 'o', 'ớ': 'o', 'ở': 'o', 'ỡ': 'o', 'ợ': 'o',
  'ù': 'u', 'ú': 'u', 'ủ': 'u', 'ũ': 'u', 'ụ': 'u',
  'ư': 'u', 'ừ': 'u', 'ứ': 'u', 'ử': 'u', 'ữ': 'u', 'ự': 'u', 'ū': 'u',
  'ỳ': 'y', 'ý': 'y', 'ỷ': 'y', 'ỹ': 'y', 'ỵ': 'y',
  'ṅ': 'n', 'ñ': 'n', 'ṇ': 'n',
  'ṭ': 't', 'ḍ': 'd', 'ḷ': 'l', 'ṃ': 'm', 'ṁ': 'm',
};

/// Bỏ dấu tiếng Việt + chữ Pali có dấu để tìm kiếm dễ.
String _fold(String input) {
  if (input.isEmpty) return '';
  final buffer = StringBuffer();
  for (final ch in input.toLowerCase().split('')) {
    buffer.write(_foldMap[ch] ?? ch);
  }
  return buffer.toString();
}

/// Văn bản sao chép cho HUB — đúng đầu vào của `python3 tool/hoi_dong.py po <file>`.
///
/// ```
/// # PO xác nhận — MicroGems — <ngày>
/// snp2.4#1
/// dc6#2
/// ```
List<String> buildConfirmationLines(Iterable<String> keys) {
  final unique = keys.toSet().toList();
  unique.sort((a, b) {
    final pa = a.split('#');
    final pb = b.split('#');
    final c = naturalIdCompare(pa.first, pb.first);
    if (c != 0) return c;
    return (int.tryParse(pa.last) ?? 0).compareTo(int.tryParse(pb.last) ?? 0);
  });
  return unique;
}

String buildConfirmationText(Iterable<String> keys, {required DateTime date}) {
  final day = date.toIso8601String().substring(0, 10);
  final lines = buildConfirmationLines(keys);
  return [
    '# PO xác nhận — MicroGems — $day',
    ...lines,
  ].join('\n');
}
