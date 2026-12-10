import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/bit_hive_model.dart';
import '../../domain/entities/bit_entity.dart';
import '../../services/chu_giai_settings.dart';

/// Thẻ trích dẫn cho cha mẹ / người hướng dẫn — Spec v2.0 §1.3 (parent-only).
///
/// Chỉ dùng trong màn "Nguồn & trích dẫn", KHÔNG dùng trong buổi học của bé.
/// Hiển thị: level hiện tại của bé, fact, citation_full, reviewed_by, qa_status.
class ParentIPPanel extends StatelessWidget {
  final BitEntity bit;

  /// Level Intelligence Program bé đang ở (mở khóa theo lifecycle 30 views).
  final int currentLevel;

  const ParentIPPanel({
    super.key,
    required this.bit,
    this.currentLevel = 1,
  });

  @override
  Widget build(BuildContext context) {
    final levels = [...bit.intelligencePrograms]
      ..sort((a, b) => a.level.compareTo(b.level));

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        title: Text(
          bit.nameVi,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          currentLevel == 0
              ? '${bit.namePali} · ${bit.ref} · đang học tên thẻ (${levels.length} level)'
              : '${bit.namePali} · ${bit.ref} · Level $currentLevel/${levels.length}',
          style: const TextStyle(fontSize: 12, color: AppTheme.textSub),
        ),
        children: levels
            .map((ip) => _LevelTile(ip: ip, isCurrent: ip.level == currentLevel,
                isLocked: ip.level > currentLevel))
            .toList(),
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  final IntelligenceUnit ip;
  final bool isCurrent;
  final bool isLocked;

  const _LevelTile({
    required this.ip,
    required this.isCurrent,
    required this.isLocked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCurrent
            ? AppTheme.primary.withOpacity(0.06)
            : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: isCurrent
            ? Border.all(color: AppTheme.primary.withOpacity(0.3))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Level ${ip.level}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              const SizedBox(width: 8),
              if (isCurrent) _chip('Đang học', AppTheme.primary),
              if (isLocked) _chip('Chưa mở', Colors.grey),
              const Spacer(),
              _chip(_qaLabel(ip.qaStatus), _qaColor(ip.qaStatus)),
            ],
          ),
          const SizedBox(height: 6),
          Text(ip.factVi, style: const TextStyle(fontSize: 14, height: 1.5)),
          if (ip.factPali != null && ip.factPali!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              ip.factPali!,
              style: const TextStyle(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: AppTheme.textSub,
              ),
            ),
          ],
          ChuGiaiBlock(
            chuGiaiVi: ip.chuGiaiVi,
            chuGiaiNguon: ip.chuGiaiNguon,
          ),
          const SizedBox(height: 8),
          Text(
            'Nguồn: ${ip.citationFull.isNotEmpty ? ip.citationFull : ip.citation}',
            style: const TextStyle(fontSize: 12, color: AppTheme.textSub),
          ),
          Text(
            'Thẩm định: ${ip.reviewedBy ?? "chưa ghi người thẩm định"}',
            style: const TextStyle(fontSize: 12, color: AppTheme.textSub),
          ),
        ],
      ),
    );
  }

  Widget _chip(String text, Color color) => Container(
        margin: const EdgeInsets.only(right: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(text, style: TextStyle(fontSize: 10, color: color)),
      );

  static String _qaLabel(QAStatus s) => switch (s) {
        QAStatus.approved => 'Đã duyệt',
        QAStatus.peerReviewed => 'Đã bình duyệt',
        QAStatus.selfChecked => 'Tự kiểm',
        QAStatus.disputed => 'Tranh chấp',
        QAStatus.draft => 'Bản nháp',
      };

  static Color _qaColor(QAStatus s) => switch (s) {
        QAStatus.approved => Colors.green,
        QAStatus.disputed => Colors.red,
        _ => Colors.orange,
      };
}

/// Khối "Chú giải · <nguồn>" (D36 §3) — APP-002-CHU-GIAI-TOGGLE.
///
/// Chỉ hiện khi công tắc **"Hiện chú giải"** (Dashboard) đang bật; mặc định
/// tắt. Dùng ở màn cha mẹ (`parent_ip_panel` → màn "Nguồn & trích dẫn") và
/// mặt sau thẻ màn Hành giả (`review_screen`).
///
/// **Không dùng** ở buổi học của bé: `session_screen` / `child_card_view` không
/// import widget này, nên buổi học không bao giờ hiện chú giải (D36 §3).
class ChuGiaiBlock extends ConsumerWidget {
  final String chuGiaiVi;
  final String chuGiaiNguon;

  const ChuGiaiBlock({
    super.key,
    required this.chuGiaiVi,
    this.chuGiaiNguon = '',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(chuGiaiProvider);
    if (!enabled || chuGiaiVi.trim().isEmpty) return const SizedBox.shrink();

    final label = chuGiaiNguon.trim().isEmpty
        ? 'Chú giải'
        : 'Chú giải · ${chuGiaiNguon.trim()}';

    return Container(
      key: const ValueKey('chu-giai-block'),
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSub,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            chuGiaiVi,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppTheme.textSub,
            ),
          ),
        ],
      ),
    );
  }
}
