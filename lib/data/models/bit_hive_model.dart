import 'package:hive/hive.dart';

part 'bit_hive_model.g.dart';

// ─── Enums ───────────────────────────────────────────────

@HiveType(typeId: 10)
enum QAStatus {
  @HiveField(0)
  draft,
  @HiveField(1)
  selfChecked,
  @HiveField(2)
  peerReviewed,
  @HiveField(3)
  disputed,
  @HiveField(4)
  approved,
}

@HiveType(typeId: 11)
enum BitType {
  @HiveField(0)
  sutta,
  @HiveField(1)
  dhamma,
  @HiveField(2)
  vinaya,
  @HiveField(3)
  abhidhamma,
}

@HiveType(typeId: 12)
enum Pitaka {
  @HiveField(0)
  sutta,
  @HiveField(1)
  vinaya,
  @HiveField(2)
  abhidhamma,
}

@HiveType(typeId: 13)
enum BitLifecycle {
  @HiveField(0)
  newBit,
  @HiveField(1)
  learning,
  @HiveField(2)
  retiring,
  @HiveField(3)
  archived,
}

// ─── Intelligence Unit ────────────────────────────────────

@HiveType(typeId: 1)
class IntelligenceUnitHive extends HiveObject {
  @HiveField(0)
  final int level;

  @HiveField(1)
  final String factVi;

  @HiveField(2)
  final String? factPali;

  @HiveField(3)
  final String citation;

  @HiveField(4)
  final String citationFull;

  @HiveField(5)
  final QAStatus qaStatus;

  @HiveField(6)
  final String? reviewedBy;

  @HiveField(7)
  final String? disputeNote;

  /// APP-002-CHU-GIAI-TOGGLE / D36 §3: câu chú giải — mặc định ẩn.
  /// Hive cũ không có field này thì đọc ra `''` (defaultValue).
  @HiveField(8, defaultValue: '')
  final String chuGiaiVi;

  /// Nguồn của [chuGiaiVi] — không bịa (D36 §3).
  @HiveField(9, defaultValue: '')
  final String chuGiaiNguon;

  IntelligenceUnitHive({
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

  // Spec v2.0 §1.4 / D26: chỉ "approved" mới được hiển thị.
  bool get isPublishable => qaStatus == QAStatus.approved;

  factory IntelligenceUnitHive.fromJson(Map<String, dynamic> json) {
    return IntelligenceUnitHive(
      level: json['level'] as int,
      factVi: json['fact_vi'] as String,
      factPali: json['fact_pali'] as String?,
      citation: json['citation'] as String,
      citationFull: json['citation_full'] as String? ?? json['citation'],
      qaStatus: _parseQAStatus(json['qa_status'] as String? ?? 'draft'),
      reviewedBy: json['reviewed_by'] as String?,
      disputeNote: json['dispute_note'] as String?,
      chuGiaiVi: json['chu_giai_vi'] as String? ?? '',
      chuGiaiNguon: json['chu_giai_nguon'] as String? ?? '',
    );
  }

  static QAStatus _parseQAStatus(String raw) {
    return switch (raw) {
      'approved' => QAStatus.approved,
      'peer_reviewed' => QAStatus.peerReviewed,
      'self_checked' => QAStatus.selfChecked,
      'disputed' => QAStatus.disputed,
      _ => QAStatus.draft,
    };
  }
}

// ─── Bit Model ────────────────────────────────────────────

@HiveType(typeId: 0)
class BitHiveModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final BitType bitType;

  @HiveField(2)
  final Pitaka pitaka;

  @HiveField(3)
  final String nikaya;

  @HiveField(4)
  final String collection;

  @HiveField(5)
  final String ref; // "Sn 2.4"

  @HiveField(6)
  final String nameVi;

  @HiveField(7)
  final String namePali;

  @HiveField(8)
  final String imagePath;

  @HiveField(9)
  final String audioViPath;

  @HiveField(10)
  final String audioPaliPath;

  @HiveField(11)
  final List<IntelligenceUnitHive> intelligencePrograms;

  @HiveField(12)
  final QAStatus qaStatus;

  @HiveField(13)
  final String? reviewedBy;

  @HiveField(14)
  final DateTime? reviewDate;

  @HiveField(15)
  final String source; // "official" | "custom"

  @HiveField(16)
  final String categoryId; // Để filter theo category

  BitHiveModel({
    required this.id,
    required this.bitType,
    required this.pitaka,
    required this.nikaya,
    required this.collection,
    required this.ref,
    required this.nameVi,
    required this.namePali,
    required this.imagePath,
    required this.audioViPath,
    required this.audioPaliPath,
    required this.intelligencePrograms,
    this.qaStatus = QAStatus.draft,
    this.reviewedBy,
    this.reviewDate,
    this.source = 'official',
    required this.categoryId,
  });

  // Production gate — AC-57
  // QA Gate — Spec v2.0 §1.4 / Quyết định D-AC57: chỉ "approved" mới phát hành.
  bool get isProductionReady => qaStatus == QAStatus.approved;

  IntelligenceUnitHive? getLevel(int level) {
    try {
      return intelligencePrograms.firstWhere((u) => u.level == level);
    } catch (_) {
      return null;
    }
  }

  factory BitHiveModel.fromJson(Map<String, dynamic> json) {
    return BitHiveModel(
      id: json['id'] as String,
      bitType: BitType.values.byName(json['bit_type'] as String),
      pitaka: Pitaka.values.byName(json['pitaka'] as String),
      nikaya: json['nikaya'] as String,
      collection: json['collection'] as String,
      ref: json['ref'] as String,
      nameVi: json['name_vi'] as String,
      namePali: json['name_pali'] as String,
      imagePath: json['image'] as String,
      audioViPath: json['audio_vi'] as String,
      audioPaliPath: json['audio_pali'] as String? ?? '',
      intelligencePrograms: (json['intelligence_programs'] as List)
          .map((e) => IntelligenceUnitHive.fromJson(e as Map<String, dynamic>))
          .toList(),
      qaStatus: IntelligenceUnitHive._parseQAStatus(
        json['qa_status'] as String? ?? 'draft',
      ),
      reviewedBy: json['reviewed_by'] as String?,
      reviewDate: json['review_date'] != null
          ? DateTime.tryParse(json['review_date'] as String)
          : null,
      source: json['source'] as String? ?? 'official',
      categoryId:
          json['category_id'] as String? ?? json['collection'] as String,
    );
  }
}

// ─── Child Bit Progress ───────────────────────────────────

@HiveType(typeId: 2)
class ChildBitProgressHive extends HiveObject {
  @HiveField(0)
  final String childId;

  @HiveField(1)
  final String bitId;

  @HiveField(2)
  int viewCount;

  @HiveField(3)
  int currentIntelligenceLevel;

  @HiveField(4)
  DateTime? lastViewedAt;

  @HiveField(5)
  DateTime? retiredAt;

  @HiveField(6)
  int reintroductionCount;

  @HiveField(7)
  bool isRetired;

  @HiveField(8)
  List<DateTime> viewHistory; // Lịch sử từng lần xem

  ChildBitProgressHive({
    required this.childId,
    required this.bitId,
    this.viewCount = 0,
    this.currentIntelligenceLevel = 1,
    this.lastViewedAt,
    this.retiredAt,
    this.reintroductionCount = 0,
    this.isRetired = false,
    List<DateTime>? viewHistory,
  }) : viewHistory = viewHistory ?? [];

  BitLifecycle get lifecycle {
    if (isRetired) return BitLifecycle.archived;
    if (viewCount == 0) return BitLifecycle.newBit;
    if (viewCount <= 25) return BitLifecycle.learning;
    if (viewCount <= 30) return BitLifecycle.retiring;
    return BitLifecycle.archived;
  }

  String get lifecycleBadge => switch (lifecycle) {
        BitLifecycle.newBit => '🌱 Mới',
        BitLifecycle.learning => '📖 Đang học',
        BitLifecycle.retiring => '🎓 Sắp hoàn thành',
        BitLifecycle.archived => '✅ Đã biết',
      };

  double get progressPercent => (viewCount / 30).clamp(0.0, 1.0);

  bool get canReintroduce {
    if (!isRetired || retiredAt == null) return false;
    return DateTime.now().difference(retiredAt!).inDays >= 30;
  }

  void recordView() {
    viewCount++;
    lastViewedAt = DateTime.now();
    viewHistory.add(DateTime.now());
    // Không tự cất thẻ ở lượt 30: sau 30 lượt thẻ chuyển sang Level 1, 2…
    // (Spec v2.0 §1.2 — xem IntelligenceRenderer). Chỉ cất khi cha mẹ xác nhận.
  }

  void reintroduce() {
    isRetired = false;
    retiredAt = null;
    reintroductionCount++;
    currentIntelligenceLevel = (currentIntelligenceLevel + 1).clamp(1, 10);
  }
}

// ─── Session Record ───────────────────────────────────────

@HiveType(typeId: 3)
class SessionRecord extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String childId;

  @HiveField(2)
  final String categoryId;

  @HiveField(3)
  final DateTime startTime;

  @HiveField(4)
  DateTime? endTime;

  @HiveField(5)
  int bitsViewed;

  @HiveField(6)
  final int sessionIndexToday; // 0, 1, 2 (3 buổi/ngày)

  SessionRecord({
    required this.id,
    required this.childId,
    required this.categoryId,
    required this.startTime,
    this.endTime,
    this.bitsViewed = 0,
    required this.sessionIndexToday,
  });

  Duration get duration => (endTime ?? DateTime.now()).difference(startTime);
}

// ─── Child Profile ────────────────────────────────────────

@HiveType(typeId: 4)
class ChildProfileHive extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  DateTime? birthDate;

  @HiveField(3)
  List<String> activeCategories; // Max 10 — AC-22

  @HiveField(4)
  int displaySpeedMs; // 500-2000ms

  @HiveField(5)
  bool fastLearnerMode; // 15 views instead of 30

  @HiveField(6)
  DateTime createdAt;

  @HiveField(7)
  String avatarEmoji;

  /// Loại người học — D22: 'child' (Gia đình/Doman) · 'layperson' (cư sĩ)
  /// · 'monastic' (người tu). Hồ sơ cũ (trước D22) mặc định là 'child'.
  @HiveField(8, defaultValue: LearnerType.child)
  String learnerType;

  /// Ưu tiên hiển thị Pali trước tiếng Việt (chế độ Hành giả).
  @HiveField(9, defaultValue: false)
  bool paliFirst;

  ChildProfileHive({
    required this.id,
    required this.name,
    this.birthDate,
    List<String>? activeCategories,
    this.displaySpeedMs = 800,
    this.fastLearnerMode = false,
    required this.createdAt,
    this.avatarEmoji = '🧒',
    this.learnerType = LearnerType.child,
    this.paliFirst = false,
  }) : activeCategories = activeCategories ?? [];

  /// Chế độ Hành giả (cư sĩ / người tu) — nhớ lại chủ động + lặp ngắt quãng.
  bool get isPractitioner => learnerType != LearnerType.child;

  String get learnerTypeLabel => LearnerType.label(learnerType);

  int get viewsToRetire => fastLearnerMode ? 15 : 30;

  bool get canAddCategory => activeCategories.length < 10;

  String? get ageDisplay {
    if (birthDate == null) return null;
    final months = DateTime.now().difference(birthDate!).inDays ~/ 30;
    if (months < 24) return '${months}th';
    return '${months ~/ 12}t ${months % 12}th';
  }
}

// ─── Learner Type (D22) ───────────────────────────────────

/// Hằng số loại người học (lưu dạng String để tương thích ngược Hive).
class LearnerType {
  static const String child = 'child';
  static const String layperson = 'layperson';
  static const String monastic = 'monastic';

  static const List<String> all = [layperson, monastic, child];

  static String label(String type) => switch (type) {
        layperson => 'Cư sĩ',
        monastic => 'Người tu',
        _ => 'Trẻ em (Gia đình)',
      };

  static String emoji(String type) => switch (type) {
        layperson => '🧘',
        monastic => '🙏',
        _ => '🧒',
      };

  static String description(String type) => switch (type) {
        layperson =>
          'Ôn tập chủ động + lặp lại ngắt quãng. Trích dẫn kinh luôn hiển thị.',
        monastic =>
          'Như cư sĩ, mặc định ưu tiên Pali. Sau MVP: mở thêm Luật Tạng.',
        _ => 'Phương pháp Glenn Doman: thẻ chớp nhanh, 3 buổi/ngày.',
      };
}

// ─── Review Card (D22 — chế độ Hành giả) ──────────────────

/// Trạng thái lặp lại ngắt quãng của một người học với một Bit.
/// Key trong box: [ReviewCardHive.keyFor] (learnerId + bitId).
@HiveType(typeId: 5)
class ReviewCardHive extends HiveObject {
  @HiveField(0)
  final String learnerId;

  @HiveField(1)
  final String bitId;

  /// Level Intelligence Program đang ôn (mở level kế khi thuần thục).
  @HiveField(2)
  int currentLevel;

  /// Số lần nhớ đúng liên tiếp (SM-2).
  @HiveField(3)
  int repetitions;

  /// Hệ số dễ (SM-2), tối thiểu 1.3.
  @HiveField(4)
  double ease;

  @HiveField(5)
  int intervalDays;

  @HiveField(6)
  DateTime dueAt;

  @HiveField(7)
  DateTime? lastReviewedAt;

  @HiveField(8)
  int lapses;

  @HiveField(9)
  int totalReviews;

  @HiveField(10)
  int correctReviews;

  @HiveField(11)
  DateTime createdAt;

  ReviewCardHive({
    required this.learnerId,
    required this.bitId,
    this.currentLevel = 1,
    this.repetitions = 0,
    this.ease = 2.5,
    this.intervalDays = 0,
    required this.dueAt,
    this.lastReviewedAt,
    this.lapses = 0,
    this.totalReviews = 0,
    this.correctReviews = 0,
    required this.createdAt,
  });

  static String keyFor(String learnerId, String bitId) => '${learnerId}_$bitId';

  bool isDue(DateTime now) => !dueAt.isAfter(now);
}
