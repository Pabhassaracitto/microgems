import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/repositories/review_repository.dart';
import '../../../domain/content/intelligence_renderer.dart';
import '../../../domain/entities/bit_entity.dart';
import '../../providers/bit_provider.dart';
import '../../widgets/parent_ip_panel.dart';

/// Màn "Nguồn & trích dẫn" — Spec v2.0 §1.3 (parent-only).
///
/// Cha mẹ / người hướng dẫn xem các sự thật (Intelligence Program) của từng
/// thẻ cùng trích dẫn đầy đủ, người thẩm định và trạng thái QA.
/// Chỉ hiển thị thẻ & level đã "approved" (Spec v2.0 §1.4).
class IntelligenceProgramScreen extends ConsumerWidget {
  final String childId;
  final String categoryId;
  final String? categoryName;

  const IntelligenceProgramScreen({
    super.key,
    required this.childId,
    required this.categoryId,
    this.categoryName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(_citationDataProvider((childId, categoryId)));

    return Scaffold(
      backgroundColor: AppTheme.backgroundWarm,
      appBar: AppBar(
        title: Text(categoryName == null
            ? 'Nguồn & trích dẫn'
            : 'Nguồn & trích dẫn · $categoryName'),
      ),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Không tải được dữ liệu: $e')),
        data: (items) {
          if (items.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'Mục học này chưa có thẻ nào được duyệt.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.textSub),
                ),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text(
                  'Chỉ dành cho cha mẹ / người hướng dẫn. Nội dung không hiển '
                  'thị trong buổi học của bé. Nguồn chuẩn: PTS + bản dịch '
                  'HT. Thích Minh Châu.',
                  style: TextStyle(fontSize: 12, color: AppTheme.textSub),
                ),
              ),
              ...items.map((e) => ParentIPPanel(bit: e.$1, currentLevel: e.$2)),
            ],
          );
        },
      ),
    );
  }
}

final _citationDataProvider = FutureProvider.autoDispose
    .family<List<(BitEntity, int)>, (String, String)>((ref, key) async {
  final (childId, categoryId) = key;
  final repo = ref.read(bitRepositoryProvider);
  final bits = await repo.getApprovedBitsForCategory(
    childId: childId,
    categoryId: categoryId,
  );
  final reviews = ReviewRepository();
  final result = <(BitEntity, int)>[];
  for (final bit in bits) {
    // Hành giả (D22): level theo thẻ ôn tập; trẻ em (Doman): theo số lượt xem
    final card = reviews.get(childId, bit.id);
    if (card != null) {
      result.add((bit, card.currentLevel));
      continue;
    }
    final progress = await repo.getProgress(childId: childId, bitId: bit.id);
    result.add((
      bit,
      IntelligenceRenderer.unlockedLevel(bit, progress?.viewCount ?? 0),
    ));
  }
  return result;
});
