import '../../data/models/bit_hive_model.dart';

class IntelligenceUnit {
  final int level;
  final String factVi;
  final String? factPali;
  final String citation;
  final String citationFull;
  final QAStatus qaStatus;
  final String? reviewedBy;
  final String? disputeNote;

  /// APP-002-CHU-GIAI-TOGGLE / D36 §3: câu chú giải (ẩn mặc định, bật bằng
  /// công tắc "Hiện chú giải"). Rỗng = level không có chú giải.
  final String chuGiaiVi;

  /// Nguồn của [chuGiaiVi] (không bịa — D36 §3).
  final String chuGiaiNguon;

  const IntelligenceUnit({
    required this.level,
    required this.factVi,
    this.factPali,
    required this.citation,
    required this.citationFull,
    this.qaStatus = QAStatus.draft,
    this.reviewedBy,
    this.disputeNote,
    this.chuGiaiVi = '',
    this.chuGiaiNguon = '',
  });

  // Spec v2.0 §1.4: mỗi level phải "approved" mới được hiển thị.
  bool get isPublishable => qaStatus == QAStatus.approved;
}

class BitEntity {
  final String id;
  final BitType bitType;
  final Pitaka pitaka;
  final String nikaya;
  final String collection;
  final String categoryId;
  final String ref;
  final String nameVi;
  final String namePali;
  final String imagePath;
  final String audioViPath;
  final String audioPaliPath;
  final List<IntelligenceUnit> intelligencePrograms;
  final QAStatus qaStatus;
  final String source;

  const BitEntity({
    required this.id,
    required this.bitType,
    required this.pitaka,
    required this.nikaya,
    required this.collection,
    required this.categoryId,
    required this.ref,
    required this.nameVi,
    required this.namePali,
    required this.imagePath,
    required this.audioViPath,
    required this.audioPaliPath,
    required this.intelligencePrograms,
    required this.qaStatus,
    this.source = 'official',
  });

  bool get isProductionReady => qaStatus == QAStatus.approved;

  IntelligenceUnit? getLevel(int level) {
    try {
      return intelligencePrograms.firstWhere((u) => u.level == level);
    } catch (_) {
      return null;
    }
  }
}
