import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local/hive_init.dart';
import '../../data/models/bit_hive_model.dart';
import '../../domain/repositories/bit_repository.dart';
import '../../domain/repositories/session_repository.dart';
import '../../domain/entities/bit_entity.dart';
import '../../domain/entities/progress_entity.dart';
import '../../services/qa_gate_service.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/bit_repository_impl.dart';
import '../../data/repositories/session_repository_impl.dart';

// ─── Repositories ─────────────────────────────────────────

final bitRepositoryProvider = Provider<BitRepository>((ref) {
  return BitRepositoryImpl();
});

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepositoryImpl();
});

// ─── Today Session Count ──────────────────────────────────

final todaySessionCountProvider =
    FutureProvider.family<int, String>((ref, childId) async {
  return ref.read(sessionRepositoryProvider).getSessionCountToday(childId);
});

// ─── Category Stats ───────────────────────────────────────

class CategoryStatsParams {
  final String childId;
  final String categoryId;

  const CategoryStatsParams({
    required this.childId,
    required this.categoryId,
  });

  @override
  bool operator ==(Object other) =>
      other is CategoryStatsParams &&
      other.childId == childId &&
      other.categoryId == categoryId;

  @override
  int get hashCode => Object.hash(childId, categoryId);
}

class CategoryStats {
  final String displayName;
  final String emoji;
  final int totalBits;
  final int archivedBits;
  final int retiringBits;
  final double overallProgress;
  final bool hasWarning; // >70% retiring — AC-21

  const CategoryStats({
    required this.displayName,
    required this.emoji,
    required this.totalBits,
    required this.archivedBits,
    required this.retiringBits,
    required this.overallProgress,
    required this.hasWarning,
  });

  String get lifecycleSummary =>
      '$archivedBits đã biết · ${totalBits - archivedBits} đang học';
}

final categoryStatsProvider =
    FutureProvider.family<CategoryStats, CategoryStatsParams>(
        (ref, params) async {
  // Chỉ đếm thẻ đã approved — đúng những gì bé thực sự được học (Spec §1.4)
  final bits = await ref.read(bitRepositoryProvider).getApprovedBitsForCategory(
        childId: params.childId,
        categoryId: params.categoryId,
      );

  final progressList = await Future.wait(
    bits.map((b) => ref.read(bitRepositoryProvider).getProgress(
          childId: params.childId,
          bitId: b.id,
        )),
  );

  final archived =
      progressList.where((p) => p?.lifecycle == BitLifecycle.archived).length;

  final retiring =
      progressList.where((p) => p?.lifecycle == BitLifecycle.retiring).length;

  // Warning nếu >70% bits đang RETIRING — AC-21
  final hasWarning = bits.isNotEmpty &&
      (retiring / bits.length) > AppConstants.retirementWarningThreshold;

  // Category metadata — từ Spec
  final meta = _categoryMeta(params.categoryId);

  return CategoryStats(
    displayName: meta.$1,
    emoji: meta.$2,
    totalBits: bits.length,
    archivedBits: archived,
    retiringBits: retiring,
    overallProgress: bits.isEmpty ? 0 : archived / bits.length,
    hasWarning: hasWarning,
  );
});

(String, String) _categoryMeta(String categoryId) {
  return switch (categoryId) {
    'foundation_suttas' => ('Kinh nền tảng', '🪷'),
    'khuddaka_sutta_nipata' => ('Kinh Tập', '📜'), // id cũ (trước v2.1)
    'majjhima_nikaya' => ('Trung Bộ Kinh', '📖'),
    'digha_nikaya' => ('Trường Bộ Kinh', '📚'),
    'dhamma_concepts' => ('Khái niệm Pháp học', '☸️'),
    'vinaya_parajika' => ('Luật Tạng', '⚖️'),
    'abhidhamma_cetasika' => ('Tâm sở Luận Tạng', '🧠'),
    _ => (categoryId, '📿'),
  };
}
