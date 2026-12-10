import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/bit_hive_model.dart';
import '../../../domain/entities/bit_entity.dart';
import '../../../domain/content/intelligence_renderer.dart';
import '../../../domain/srs/srs_scheduler.dart';
import '../../../services/asset_catalog.dart';
import '../../../services/audio_service.dart';
import '../../providers/review_provider.dart';
import '../../widgets/parent_ip_panel.dart';

/// Mở phiên ôn tập (chế độ Hành giả), khi quay lại thì làm mới tóm tắt.
Future<void> openReviewAndRefresh(
  BuildContext context, {
  required ChildProfileHive profile,
  String? categoryId,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ReviewScreen(profile: profile, categoryId: categoryId),
    ),
  );
  container.invalidate(reviewSummaryProvider);
}

/// Màn hình ôn tập chủ động + lặp lại ngắt quãng — D22.
///
/// Luồng mỗi thẻ: tiêu đề → tự nhớ lại → "Lật thẻ" → nội dung + trích dẫn
/// → tự đánh giá Quên / Khó / Nhớ / Dễ → lịch ôn kế tiếp (SM-2).
/// Bàn phím (web/desktop): Space/Enter = lật thẻ, 1–4 = đánh giá.
class ReviewScreen extends ConsumerStatefulWidget {
  final ChildProfileHive profile;
  final String? categoryId;

  const ReviewScreen({super.key, required this.profile, this.categoryId});

  @override
  ConsumerState<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends ConsumerState<ReviewScreen> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref.read(reviewSessionProvider.notifier).start(
            profile: widget.profile,
            categoryId: widget.categoryId,
          );
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _flipOrNothing() => ref.read(reviewSessionProvider.notifier).reveal();

  void _rate(ReviewRating r) {
    final s = ref.read(reviewSessionProvider);
    if (s.status != ReviewStatus.active || !s.isRevealed) return;
    ref.read(reviewSessionProvider.notifier).rate(r);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(reviewSessionProvider);

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.space): _flipOrNothing,
        const SingleActivator(LogicalKeyboardKey.enter): _flipOrNothing,
        const SingleActivator(LogicalKeyboardKey.digit1): () =>
            _rate(ReviewRating.again),
        const SingleActivator(LogicalKeyboardKey.digit2): () =>
            _rate(ReviewRating.hard),
        const SingleActivator(LogicalKeyboardKey.digit3): () =>
            _rate(ReviewRating.good),
        const SingleActivator(LogicalKeyboardKey.digit4): () =>
            _rate(ReviewRating.easy),
      },
      child: Focus(
        focusNode: _focusNode,
        autofocus: true,
        child: Scaffold(
          backgroundColor: AppTheme.backgroundWarm,
          appBar: AppBar(
            backgroundColor: AppTheme.backgroundWarm,
            foregroundColor: AppTheme.textMain,
            elevation: 0,
            title: const Text(
              'Ôn tập',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              if (state.status == ReviewStatus.active)
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Center(
                    child: Text(
                      'Còn ${state.remaining}',
                      style: const TextStyle(
                        color: AppTheme.textSub,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
            ],
            bottom: state.status == ReviewStatus.active
                ? PreferredSize(
                    preferredSize: const Size.fromHeight(4),
                    child: LinearProgressIndicator(
                      value: state.items.isEmpty
                          ? 0
                          : state.index / state.items.length,
                      minHeight: 4,
                      backgroundColor: AppTheme.primary.withOpacity(0.1),
                      color: AppTheme.primary,
                    ),
                  )
                : null,
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: switch (state.status) {
                        ReviewStatus.loading =>
                          const Center(child: CircularProgressIndicator()),
                        ReviewStatus.empty => _EmptyView(state: state),
                        ReviewStatus.done => _DoneView(state: state),
                        ReviewStatus.active => _CardView(
                            state: state,
                            paliFirst: widget.profile.paliFirst,
                            onFlip: _flipOrNothing,
                            onRate: _rate,
                          ),
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Preview banner ───────────────────────────────────────

// ─── Card view ────────────────────────────────────────────

class _CardView extends StatelessWidget {
  final ReviewSessionState state;
  final bool paliFirst;
  final VoidCallback onFlip;
  final void Function(ReviewRating) onRate;

  const _CardView({
    required this.state,
    required this.paliFirst,
    required this.onFlip,
    required this.onRate,
  });

  @override
  Widget build(BuildContext context) {
    final item = state.current!;
    final fact = item.currentFact;
    final revealed = state.isRevealed;
    final bit = item.bit;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (item.isNew) const _Badge('Thẻ mới', highlight: true),
                      if (fact != null)
                        _Badge('Level ${fact.level}/${item.totalLevels}'),
                      _Badge(bit.ref),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Title (Pali / Việt theo thứ tự ưu tiên)
                  ..._ordered(
                    paliFirst,
                    vi: Text(
                      bit.nameVi,
                      style: TextStyle(
                        fontSize: paliFirst ? 16 : 24,
                        fontWeight:
                            paliFirst ? FontWeight.w500 : FontWeight.bold,
                        color: paliFirst ? AppTheme.textSub : AppTheme.textMain,
                      ),
                    ),
                    pali: Text(
                      bit.namePali,
                      style: TextStyle(
                        fontSize: paliFirst ? 24 : 16,
                        fontStyle: FontStyle.italic,
                        fontWeight:
                            paliFirst ? FontWeight.bold : FontWeight.w500,
                        color: paliFirst ? AppTheme.textMain : AppTheme.textSub,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Divider(height: 1),
                  const SizedBox(height: 20),

                  if (!revealed) ...[
                    _RecallPrompt(item: item, fact: fact),
                  ] else if (fact != null) ...[
                    if (item.isNew)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: Text(
                          'Đọc chậm, chiêm nghiệm, rồi tự đánh giá mức nhớ.',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSub,
                          ),
                        ),
                      ),
                    _FactBlock(
                      fact: fact,
                      paliFirst: paliFirst,
                      bitId: bit.id,
                    ),
                    // APP-002-CHU-GIAI-TOGGLE (D36 §3): chú giải dưới câu
                    // học, chỉ khi công tắc "Hiện chú giải" đang bật.
                    ChuGiaiBlock(
                      chuGiaiVi: fact.chuGiaiVi,
                      chuGiaiNguon: fact.chuGiaiNguon,
                    ),
                    const SizedBox(height: 18),
                    _CitationBox(fact: fact),
                  ],
                ],
              ),
            ),
          ),
        ),

        // Bottom actions
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: revealed
              ? _RatingBar(item: item, onRate: onRate)
              : SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onFlip,
                    icon: const Icon(Icons.flip),
                    label: const Text(
                      'Lật thẻ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

List<Widget> _ordered(bool paliFirst, {required Widget vi, required Widget pali}) {
  return paliFirst
      ? [pali, const SizedBox(height: 4), vi]
      : [vi, const SizedBox(height: 4), pali];
}

class _Badge extends StatelessWidget {
  final String text;
  final bool highlight;

  const _Badge(this.text, {this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: highlight
            ? Colors.green.shade50
            : AppTheme.primary.withOpacity(0.07),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: highlight ? Colors.green.shade800 : AppTheme.primary,
        ),
      ),
    );
  }
}

/// Mặt trước: gợi ý để tự nhớ lại (đoạn trước làm ngữ cảnh khi level > 1).
class _RecallPrompt extends StatelessWidget {
  final ReviewItem item;
  final IntelligenceUnit? fact;

  const _RecallPrompt({required this.item, required this.fact});

  @override
  Widget build(BuildContext context) {
    final level = fact?.level ?? 1;
    IntelligenceUnit? previous;
    for (final l in item.bit.intelligencePrograms) {
      if (l.level < level && (previous == null || l.level > previous.level)) {
        previous = l;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.psychology_alt_outlined, color: AppTheme.primary),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Hãy tự nhớ lại nội dung trước khi lật thẻ.',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textMain,
                ),
              ),
            ),
          ],
        ),
        if (previous != null) ...[
          const SizedBox(height: 16),
          Text(
            'Đoạn trước (Level ${previous.level}):',
            style: const TextStyle(fontSize: 12, color: AppTheme.textSub),
          ),
          const SizedBox(height: 4),
          Text(
            previous.factVi,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: AppTheme.textSub,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '→ Đoạn tiếp theo là gì?',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.primary,
            ),
          ),
        ],
      ],
    );
  }
}

class _FactBlock extends StatelessWidget {
  final IntelligenceUnit fact;
  final bool paliFirst;
  final String bitId;

  const _FactBlock({
    required this.fact,
    required this.paliFirst,
    required this.bitId,
  });

  @override
  Widget build(BuildContext context) {
    final block = _text();
    // Nút nghe chỉ hiện khi clip đã được đóng gói (D25 · D34).
    final viPath = IntelligenceRenderer.levelAudioPath(bitId, fact.level);
    final piPath =
        IntelligenceRenderer.levelAudioPath(bitId, fact.level, pali: true);
    final chips = [
      if (AssetCatalog.has(piPath)) (piPath, 'Nghe Pali'),
      if (AssetCatalog.has(viPath)) (viPath, 'Nghe tiếng Việt'),
    ];
    if (chips.isEmpty) return block;
    final ordered = paliFirst ? chips : chips.reversed.toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        block,
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: [
            for (final (path, label) in ordered)
              _ListenChip(key: ValueKey(path), path: path, label: label),
          ],
        ),
      ],
    );
  }

  Widget _text() {
    final vi = Text(
      fact.factVi,
      style: const TextStyle(
        fontSize: 18,
        height: 1.55,
        color: AppTheme.textMain,
      ),
    );
    final pali = fact.factPali;
    if (pali == null || pali.isEmpty) return vi;

    final paliWidget = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        pali,
        style: const TextStyle(
          fontSize: 16,
          height: 1.6,
          fontStyle: FontStyle.italic,
          color: AppTheme.textMain,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: paliFirst
          ? [paliWidget, const SizedBox(height: 14), vi]
          : [vi, const SizedBox(height: 14), paliWidget],
    );
  }
}

/// Nút nghe một clip audio (mỗi nút giữ trình phát riêng, dừng khi rời thẻ).
class _ListenChip extends StatefulWidget {
  final String path;
  final String label;

  const _ListenChip({super.key, required this.path, required this.label});

  @override
  State<_ListenChip> createState() => _ListenChipState();
}

class _ListenChipState extends State<_ListenChip> {
  final _audio = AudioService();

  @override
  void dispose() {
    _audio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: const Icon(Icons.volume_up_outlined, size: 18),
      label: Text(widget.label),
      onPressed: () => _audio.playAsset(widget.path),
    );
  }
}

/// Trích dẫn luôn hiển thị ở chế độ Hành giả (D22).
class _CitationBox extends StatelessWidget {
  final IntelligenceUnit fact;

  const _CitationBox({required this.fact});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.menu_book_outlined, size: 16, color: AppTheme.textSub),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            fact.citationFull.isNotEmpty
                ? '${fact.citation} · ${fact.citationFull}'
                : fact.citation,
            style: const TextStyle(fontSize: 12, color: AppTheme.textSub),
          ),
        ),
      ],
    );
  }
}

// ─── Rating bar ───────────────────────────────────────────

class _RatingBar extends StatelessWidget {
  final ReviewItem item;
  final void Function(ReviewRating) onRate;

  const _RatingBar({required this.item, required this.onRate});

  static const _colors = {
    ReviewRating.again: Color(0xFFB91C1C),
    ReviewRating.hard: Color(0xFFB45309),
    ReviewRating.good: Color(0xFF15803D),
    ReviewRating.easy: Color(0xFF1D4ED8),
  };

  @override
  Widget build(BuildContext context) {
    final preview = SrsScheduler.preview(item.srsState, DateTime.now());

    return Row(
      children: [
        for (final r in ReviewRating.values) ...[
          if (r != ReviewRating.again) const SizedBox(width: 8),
          Expanded(
            child: OutlinedButton(
              onPressed: () => onRate(r),
              style: OutlinedButton.styleFrom(
                foregroundColor: _colors[r],
                side: BorderSide(color: _colors[r]!.withOpacity(0.5)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    r.label,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    SrsScheduler.formatInterval(preview[r]!),
                    style: const TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

// ─── Empty / Done ─────────────────────────────────────────

class _EmptyView extends StatelessWidget {
  final ReviewSessionState state;

  const _EmptyView({required this.state});

  @override
  Widget build(BuildContext context) {
    final noContent = state.approvedBits == 0;
    final next = state.nextDue;

    return _CenteredMessage(
      emoji: noContent ? '📜' : '🌿',
      title: noContent ? 'Chưa có nội dung đã kiểm duyệt' : 'Hôm nay đã ôn xong',
      body: noContent
          ? 'Nội dung trong các mục học đang chờ học giả kiểm duyệt. '
              'MicroGems chỉ hiển thị nội dung đã được duyệt để bảo đảm '
              'chính xác theo Tam Tạng.'
          : next == null
              ? 'Không còn thẻ cần ôn. Hãy quay lại vào ngày mai.'
              : 'Lần ôn kế tiếp: ${_formatDate(next)}.',
    );
  }
}

class _DoneView extends StatelessWidget {
  final ReviewSessionState state;

  const _DoneView({required this.state});

  @override
  Widget build(BuildContext context) {
    final pct = (state.accuracy * 100).round();
    final lines = <String>[
      'Đã ôn ${state.reviewed} lượt · nhớ $pct%',
      if (state.newLearned.isNotEmpty) 'Học mới: ${state.newLearned.length} thẻ',
      ...state.levelUps.map((l) => 'Mở level mới: $l'),
      if (state.dueTomorrow > 0) 'Đến ngày mai: ${state.dueTomorrow} thẻ cần ôn',
    ];

    return _CenteredMessage(
      emoji: '🙏',
      title: 'Sādhu! Phiên ôn hoàn tất',
      body: lines.join('\n'),
    );
  }
}

class _CenteredMessage extends StatelessWidget {
  final String emoji;
  final String title;
  final String body;

  const _CenteredMessage({
    required this.emoji,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 56)),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.textMain,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            body,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppTheme.textSub,
            ),
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text('Về trang chính'),
          ),
        ],
      ),
    );
  }
}

String _formatDate(DateTime d) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(d.year, d.month, d.day);
  final diff = day.difference(today).inDays;
  final hh = d.hour.toString().padLeft(2, '0');
  final mm = d.minute.toString().padLeft(2, '0');
  if (diff <= 0) return 'hôm nay lúc $hh:$mm';
  if (diff == 1) return 'ngày mai';
  return '${d.day}/${d.month}/${d.year} (sau $diff ngày)';
}
