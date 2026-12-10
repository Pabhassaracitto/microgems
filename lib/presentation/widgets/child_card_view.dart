import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/content/intelligence_renderer.dart';

/// Thẻ trong buổi học của bé — Spec v2.0 §1.2 (child-view).
///
/// - Có ảnh: ảnh toàn màn hình, audio phát cùng lúc (do SessionNotifier lo).
/// - Chưa có ảnh: tên thẻ chữ lớn, tương phản cao (AC-01).
/// - Thẻ sự thật (Level ≥ 1) chưa có audio: hiện chữ sự thật ở dưới để cha mẹ
///   đọc to cho bé. KHÔNG hiện trích dẫn (Spec §1.3 — xem màn "Nguồn & trích dẫn").
class ChildCardView extends StatelessWidget {
  final ChildCard card;

  /// Ảnh của thẻ có trong gói app không.
  final bool hasImage;

  /// Audio của thẻ (tên hoặc sự thật) có trong gói app không.
  final bool hasAudio;

  const ChildCardView({
    super.key,
    required this.card,
    this.hasImage = false,
    this.hasAudio = false,
  });

  @override
  Widget build(BuildContext context) {
    final showReadAloud = card.isProgram && !hasAudio;

    return ColoredBox(
      color: Colors.white,
      child: Column(
        children: [
          Expanded(
            child: hasImage
                ? Image.asset(
                    IntelligenceRenderer.cardImagePathFor(card),
                    key: const ValueKey('child-card-image'),
                    fit: BoxFit.contain,
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (_, __, ___) => _NameFallback(card: card),
                  )
                : _NameFallback(card: card),
          ),
          if (showReadAloud) _ReadAloudCaption(card: card),
          // chừa chỗ cho thanh tiến độ của buổi học
          const SizedBox(height: 140),
        ],
      ),
    );
  }
}

class _NameFallback extends StatelessWidget {
  final ChildCard card;
  const _NameFallback({required this.card});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              card.bit.nameVi,
              style: theme.displayLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              card.bit.namePali,
              style: theme.headlineMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadAloudCaption extends StatelessWidget {
  final ChildCard card;
  const _ReadAloudCaption({required this.card});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('read-aloud-caption'),
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4EEE8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cha mẹ đọc cho con nghe · Level ${card.level}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSub,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            card.unit!.factVi,
            style: const TextStyle(fontSize: 18, height: 1.45),
          ),
        ],
      ),
    );
  }
}
