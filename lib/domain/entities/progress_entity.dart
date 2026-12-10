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

  /// Lifecycle bucket for the current 30-view Doman stage (D32).
  ///
  /// Unlike MicroView's single-stage 30-view lifecycle, MicroGems advances
  /// through one approved Intelligence level per 30 views. A view count above
  /// 30 therefore does not mean the Bit is archived: only an explicit parent
  /// retirement does. Keep these ranges aligned with MicroView PRD v4.0 §4.2
  /// for each stage while preserving MicroGems' multi-stage D32 behavior.
  BitLifecycle get lifecycle {
    if (isRetired) return BitLifecycle.archived;
    if (viewCount <= 0) return BitLifecycle.newBit;

    final viewsInStage = ((viewCount - 1) % 30) + 1;
    if (viewsInStage <= 10) return BitLifecycle.newBit;
    if (viewsInStage <= 25) return BitLifecycle.learning;
    return BitLifecycle.retiring;
  }

  double get progressPercent => (viewCount / 30).clamp(0.0, 1.0);
  bool get canReintroduce {
    if (!isRetired || retiredAt == null) return false;
    return DateTime.now().difference(retiredAt!).inDays >= 30;
  }
}
