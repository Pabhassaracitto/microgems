import '../../data/models/bit_hive_model.dart';

class ProgressEntity {
  final String childId;
  final String bitId;
  final int viewCount;
  final int currentIntelligenceLevel;
  final DateTime? lastViewedAt;
  final DateTime? retiredAt;
  final int reintroductionCount;
  final bool isRetired;

  const ProgressEntity({
    required this.childId,
    required this.bitId,
    required this.viewCount,
    required this.currentIntelligenceLevel,
    this.lastViewedAt,
    this.retiredAt,
    this.reintroductionCount = 0,
    this.isRetired = false,
  });

  BitLifecycle get lifecycle {
    if (isRetired) return BitLifecycle.archived;
    if (viewCount == 0) return BitLifecycle.newBit;
    // Thẻ đã thuộc tên (≥ 30 lượt) và đang học các level → coi như "đã biết"
    if (viewCount >= 30) return BitLifecycle.archived;
    if (viewCount <= 25) return BitLifecycle.learning;
    return BitLifecycle.retiring;
  }

  double get progressPercent => (viewCount / 30).clamp(0.0, 1.0);
  bool get canReintroduce {
    if (!isRetired || retiredAt == null) return false;
    return DateTime.now().difference(retiredAt!).inDays >= 30;
  }
}
