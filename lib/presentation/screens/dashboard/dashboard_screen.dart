import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/bit_hive_model.dart';
import '../../providers/profile_provider.dart';
import '../../providers/bit_provider.dart';
import '../session/session_screen.dart';
import '../intelligence/intelligence_program_screen.dart';
import '../about/nguon_giay_phep_screen.dart';
import '../review/review_screen.dart';
import '../reviewer/reviewer_panel_screen.dart';
import '../../../services/qa_gate_service.dart';
import '../../providers/review_provider.dart';
import '../../widgets/offline_pack_card.dart';
import '../../../services/notification_service.dart';
import '../../../services/chu_giai_settings.dart';
import '../../../domain/schedule/reminder_schedule.dart';
import '../../../domain/content/intelligence_renderer.dart';
import '../../../domain/entities/bit_entity.dart';

final _dashboardLevelProgressProvider = FutureProvider.family<
    _CategoryIntelligenceProgress, (String, String)>((ref, params) async {
  final (childId, categoryId) = params;
  final repository = ref.read(bitRepositoryProvider);
  final bits = await repository.getApprovedBitsForCategory(
    childId: childId,
    categoryId: categoryId,
  );
  if (bits.isEmpty) return const _CategoryIntelligenceProgress.empty();

  var currentLevels = 0;
  var availableLevels = 0;
  var openedBits = 0;
  for (final bit in bits) {
    final progress = await repository.getProgress(
      childId: childId,
      bitId: bit.id,
    );
    final current =
        IntelligenceRenderer.unlockedLevel(bit, progress?.viewCount ?? 0);
    currentLevels += current;
    availableLevels += IntelligenceRenderer.availableLevels(bit);
    if (current > 0) openedBits++;
  }

  return _CategoryIntelligenceProgress(
    averageCurrentLevel: currentLevels / bits.length,
    averageAvailableLevels: availableLevels / bits.length,
    openedBits: openedBits,
    totalBits: bits.length,
  );
});

class _CategoryIntelligenceProgress {
  final double averageCurrentLevel;
  final double averageAvailableLevels;
  final int openedBits;
  final int totalBits;

  const _CategoryIntelligenceProgress({
    required this.averageCurrentLevel,
    required this.averageAvailableLevels,
    required this.openedBits,
    required this.totalBits,
  });

  const _CategoryIntelligenceProgress.empty()
      : averageCurrentLevel = 0,
        averageAvailableLevels = 0,
        openedBits = 0,
        totalBits = 0;

  String get label =>
      'Level TB ${averageCurrentLevel.toStringAsFixed(1)}/'
      '${averageAvailableLevels.toStringAsFixed(1)} · '
      '$openedBits/$totalBits thẻ đã mở';
}

/// Chỉ báo mức Intelligence hiện mở theo category trên Dashboard (PRD AC-07).
class CategoryLevelProgressIndicator extends ConsumerWidget {
  final String childId;
  final String categoryId;

  const CategoryLevelProgressIndicator({
    super.key,
    required this.childId,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(
      _dashboardLevelProgressProvider((childId, categoryId)),
    );
    return progress.when(
      data: (value) => value.totalBits == 0
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                value.label,
                style: const TextStyle(fontSize: 11, color: AppTheme.textSub),
              ),
            ),
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch toàn bộ ProfileState: mỗi lần cập nhật là một state mới,
    // nên Dashboard luôn rebuild (kể cả khi profile được sửa tại chỗ).
    final profile = ref.watch(profileNotifierProvider).activeProfile;

    return Scaffold(
      backgroundColor: AppTheme.backgroundWarm,
      // APP-001-REVIEW-PANEL: lối vào duy nhất của Bảng duyệt. Chỉ có ở bản xem
      // trước (D26) — bản release `QAGateService.contentPreview` luôn false nên
      // AppBar không có nút này, và màn cũng tự chặn (xem reviewer_panel_screen).
      appBar: QAGateService.contentPreview
          ? AppBar(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
              title: const Text('Bản xem trước'),
              actions: [
                IconButton(
                  key: const Key('dashboard-reviewer-entry'),
                  tooltip: 'Bảng duyệt (bản xem trước)',
                  icon: const Icon(Icons.fact_check),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ReviewerPanelScreen(
                        enabled: QAGateService.contentPreview,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            _DashboardHeader(profile: profile),
            if (kIsWeb) const OfflinePackCard(),
            Expanded(
              child: profile == null
                  ? const _NoProfileView()
                  : profile.isPractitioner
                      ? _PractitionerBody(profile: profile)
                      : _DashboardBody(profile: profile),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Header ───────────────────────────────────────────────

class _DashboardHeader extends ConsumerWidget {
  final ChildProfileHive? profile;

  const _DashboardHeader({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
      decoration: const BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: Logo + Profile switcher
          Row(
            children: [
              const Text(
                '🙏 MicroGem',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (profile != null)
                // Expanded + Align (KHÔNG dùng Spacer + Flexible cùng flex:1
                // — hai flex con chia đôi không gian, pill bị bóp còn ~69px
                // → RenderFlex overflow → test D27 đỏ). Align nhận loose
                // constraints: pill = min(cần intrinsic, không gian còn lại),
                // bám mép phải, tên dài thì ellipsis.
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                    onTap: () => _showProfileSwitcher(context, ref),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            profile!.avatarEmoji,
                            style: const TextStyle(fontSize: 18),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              profile!.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.expand_more,
                            color: Colors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                  ),
                ),
            ],
          ),

          if (profile != null && profile!.isPractitioner) ...[
            const SizedBox(height: 20),
            _ReviewHeaderSummary(profile: profile!),
          ] else if (profile != null) ...[
            const SizedBox(height: 20),

            // Session progress hôm nay
            _TodaySessionBadge(childId: profile!.id),

            const SizedBox(height: 12),

            // Next session time
            _NextSessionHint(childId: profile!.id),
          ],
        ],
      ),
    );
  }

  void _showProfileSwitcher(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => const _ProfileSwitcherSheet(),
    );
  }
}

// ─── Hành giả: header summary (D22) ───────────────────────

class _ReviewHeaderSummary extends ConsumerWidget {
  final ChildProfileHive profile;

  const _ReviewHeaderSummary({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(reviewSummaryProvider(profile.id));
    final textStyle = TextStyle(
      color: Colors.white.withOpacity(0.9),
      fontSize: 13,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${LearnerType.emoji(profile.learnerType)} ${profile.learnerTypeLabel} · Chế độ Hành giả',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        summary.when(
          data: (s) => Text(
            s.todayTotal == 0
                ? '✅ Hôm nay không còn thẻ cần ôn'
                : '🔁 ${s.due} thẻ cần ôn · ✨ ${s.newAvailable} thẻ mới',
            style: textStyle,
          ),
          loading: () => Text('Đang tính lịch ôn...', style: textStyle),
          error: (_, __) => const SizedBox.shrink(),
        ),
      ],
    );
  }
}

// ─── Today Session Badge ──────────────────────────────────

class _TodaySessionBadge extends ConsumerWidget {
  final String childId;

  const _TodaySessionBadge({required this.childId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionCount = ref.watch(todaySessionCountProvider(childId));

    return sessionCount.when(
      // Wrap thay Row: 4 badge "Buổi N" cố định từng tràn width khi tên
      // dài/màn hẹp — để badge tự xuống dòng thay vì vỡ layout.
      data: (count) => Wrap(
        runSpacing: 8,
        children: List.generate(
          AppConstants.sessionsPerDay,
          (i) => Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color:
                    i < count ? Colors.white : Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    i < count ? Icons.check_circle : Icons.circle_outlined,
                    size: 14,
                    color: i < count ? AppTheme.primary : Colors.white,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    'Buổi ${i + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: i < count ? AppTheme.primary : Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

// ─── Next Session Hint ────────────────────────────────────

class _NextSessionHint extends ConsumerWidget {
  final String childId;

  const _NextSessionHint({required this.childId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(todaySessionCountProvider(childId));

    return count.when(
      data: (sessionsDone) {
        if (sessionsDone >= AppConstants.sessionsPerDay) {
          return const Text(
            '✅ Hoàn thành 3 buổi hôm nay! Tuyệt vời 🎉',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
            ),
          );
        }

        final nextTimes = ['8:00', '14:00', '19:00'];
        final nextTime =
            sessionsDone < nextTimes.length ? nextTimes[sessionsDone] : '—';

        return Text(
          '⏰ Buổi tiếp theo: $nextTime',
          style: TextStyle(
            color: Colors.white.withOpacity(0.85),
            fontSize: 13,
          ),
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

// ─── Dashboard Body ───────────────────────────────────────

class _DashboardBody extends ConsumerWidget {
  final ChildProfileHive profile;

  const _DashboardBody({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = profile.activeCategories;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Start button
          _StartSessionButton(profile: profile),

          const SizedBox(height: 28),

          // Active categories
          Row(
            children: [
              const Text(
                '📚 Đang học',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textMain,
                ),
              ),
              const Spacer(),
              Text(
                '${categories.length}/${AppConstants.maxActiveCategories}',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSub,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          if (categories.isEmpty)
            _EmptyCategoryHint(profile: profile)
          else
            ...categories.map(
              (catId) => _CategoryCard(
                childId: profile.id,
                categoryId: catId,
                onTap: () => _startSession(context, catId, profile),
              ),
            ),

          const SizedBox(height: 20),

          // Add category button
          if (profile.canAddCategory) _AddCategoryButton(profile: profile),

          // Nhắc giờ học (AC-51) — chỉ hiện trên nền tảng hỗ trợ
          if (NotificationService.isSupported) ...[
            const SizedBox(height: 12),
            const _ReminderSwitch(),
          ],

          // Hiện chú giải (D36 §3) — mặc định TẮT, lưu bền trong meta_box.
          const SizedBox(height: 12),
          const ChuGiaiSwitch(),

          // APP-004-NGUON-GIAY-PHEP — ghi nguồn bắt buộc theo D37.
          const SizedBox(height: 4),
          ListTile(
            key: const Key('nguon-giay-phep-tile'),
            contentPadding: EdgeInsets.zero,
            leading:
                const Icon(Icons.policy_outlined, color: AppTheme.primary),
            title: const Text('Nguồn & giấy phép'),
            subtitle: const Text('Ghi công nguồn & giấy phép (D37)'),
            trailing:
                const Icon(Icons.chevron_right, color: AppTheme.textSub),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const NguonGiayPhepScreen(),
              ),
            ),
          ),

          // Doman lifecycle (D22/D32): chỉ mở lại thẻ sau cooldown 30 ngày.
          if (categories.isNotEmpty) ...[
            const SizedBox(height: 12),
            ReintroducibleBitsCard(
              childId: profile.id,
              categoryIds: categories,
            ),
          ],
        ],
      ),
    );
  }

  void _startSession(
    BuildContext context,
    String categoryId,
    ChildProfileHive profile,
  ) {
    openSessionAndRefresh(
      context,
      categoryId: categoryId,
      profile: profile,
    );
  }
}

/// Các thẻ đã được cha mẹ cất, đủ 30 ngày nghỉ và có thể mở lại (PRD §4.2).
/// Chỉ dùng ở Dashboard chế độ Bé; Hành giả theo lịch SM-2 của D22.
class ReintroducibleBitsCard extends ConsumerStatefulWidget {
  final String childId;
  final List<String> categoryIds;

  const ReintroducibleBitsCard({
    super.key,
    required this.childId,
    required this.categoryIds,
  });

  @override
  ConsumerState<ReintroducibleBitsCard> createState() =>
      _ReintroducibleBitsCardState();
}

class _ReintroducibleBitsCardState
    extends ConsumerState<ReintroducibleBitsCard> {
  late Future<List<_ReintroducibleBit>> _bits;
  String? _busyBitId;

  @override
  void initState() {
    super.initState();
    _bits = _loadReintroducibleBits();
  }

  @override
  void didUpdateWidget(covariant ReintroducibleBitsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.childId != widget.childId ||
        oldWidget.categoryIds != widget.categoryIds) {
      _bits = _loadReintroducibleBits();
    }
  }

  Future<List<_ReintroducibleBit>> _loadReintroducibleBits() async {
    final repository = ref.read(bitRepositoryProvider);
    final seenIds = <String>{};
    final result = <_ReintroducibleBit>[];

    for (final categoryId in widget.categoryIds) {
      final bits = await repository.getApprovedBitsForCategory(
        childId: widget.childId,
        categoryId: categoryId,
      );
      for (final bit in bits) {
        if (!seenIds.add(bit.id)) continue;
        final progress = await repository.getProgress(
          childId: widget.childId,
          bitId: bit.id,
        );
        if (progress?.canReintroduce ?? false) {
          result.add(_ReintroducibleBit(id: bit.id, name: bit.nameVi));
        }
      }
    }
    return result;
  }

  Future<void> _reintroduce(_ReintroducibleBit bit) async {
    setState(() => _busyBitId = bit.id);
    await ref.read(bitRepositoryProvider).reintroduceBit(
          childId: widget.childId,
          bitId: bit.id,
        );
    ref.invalidate(categoryStatsProvider);
    if (!mounted) return;
    setState(() {
      _busyBitId = null;
      _bits = _loadReintroducibleBits();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<_ReintroducibleBit>>(
      future: _bits,
      builder: (context, snapshot) {
        final candidates = snapshot.data;
        if (snapshot.hasError || candidates == null || candidates.isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '🔁 Có thể mở lại',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textMain,
                ),
              ),
              const SizedBox(height: 8),
              for (final bit in candidates)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(bit.name),
                  subtitle: const Text('Đã nghỉ đủ 30 ngày'),
                  trailing: TextButton(
                    key: Key('reintroduce-${bit.id}'),
                    onPressed: _busyBitId == null
                        ? () => _reintroduce(bit)
                        : null,
                    child: _busyBitId == bit.id
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Mở lại'),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ReintroducibleBit {
  final String id;
  final String name;

  const _ReintroducibleBit({required this.id, required this.name});
}

/// Mở buổi học, khi quay lại Dashboard thì làm mới số buổi hôm nay + thống kê.
Future<void> openSessionAndRefresh(
  BuildContext context, {
  required String categoryId,
  required ChildProfileHive profile,
}) async {
  final container = ProviderScope.containerOf(context, listen: false);
  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => SessionScreen(
        childId: profile.id,
        categoryId: categoryId,
        displaySpeedMs: profile.displaySpeedMs,
      ),
    ),
  );
  container.invalidate(todaySessionCountProvider);
  container.invalidate(categoryStatsProvider);
  container.invalidate(_dashboardLevelProgressProvider);
}

/// Công tắc nhắc giờ học 08:30 · 13:00 · 17:30 (AC-51).
class _ReminderSwitch extends StatefulWidget {
  const _ReminderSwitch();

  @override
  State<_ReminderSwitch> createState() => _ReminderSwitchState();
}

class _ReminderSwitchState extends State<_ReminderSwitch> {
  late bool _on = NotificationService.isEnabled;
  bool _busy = false;

  Future<void> _toggle(bool value) async {
    setState(() => _busy = true);
    final result = await NotificationService.setEnabled(value);
    if (!mounted) return;
    setState(() {
      _on = result;
      _busy = false;
    });
    if (value && !result) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Chưa được cấp quyền thông báo — có thể bật lại trong '
            'cài đặt của máy.'),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      value: _on,
      activeColor: AppTheme.primary,
      title: const Text('Nhắc giờ học'),
      subtitle: Text(ReminderSchedule.label),
      onChanged: _busy ? null : _toggle,
    );
  }
}

/// Công tắc **"Hiện chú giải"** (D36 §3) — APP-002-CHU-GIAI-TOGGLE.
///
/// Mặc định **tắt**, lưu bền trong Hive `meta_box`. Khi bật thì màn cha mẹ,
/// mặt sau thẻ màn Hành giả và màn "Nguồn & trích dẫn" hiện chú giải dưới câu
/// học. Buổi học của bé **không bao giờ** hiện (không đọc cài đặt này).
class ChuGiaiSwitch extends ConsumerStatefulWidget {
  const ChuGiaiSwitch({super.key});

  @override
  ConsumerState<ChuGiaiSwitch> createState() => _ChuGiaiSwitchState();
}

class _ChuGiaiSwitchState extends ConsumerState<ChuGiaiSwitch> {
  bool _busy = false;

  Future<void> _toggle(bool value) async {
    setState(() => _busy = true);
    await ref.read(chuGiaiProvider.notifier).setEnabled(value);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final on = ref.watch(chuGiaiProvider);
    return SwitchListTile(
      key: const Key('chu-giai-switch'),
      contentPadding: EdgeInsets.zero,
      value: on,
      activeColor: AppTheme.primary,
      title: const Text('Hiện chú giải'),
      subtitle: const Text(
        'Câu chú giải dưới sự thật — chỉ màn cha mẹ / Hành giả (D36)',
      ),
      onChanged: _busy ? null : _toggle,
    );
  }
}

// ─── Hành giả: Dashboard body (D22) ───────────────────────

class _PractitionerBody extends ConsumerWidget {
  final ChildProfileHive profile;

  const _PractitionerBody({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = profile.activeCategories;
    final summary = ref.watch(reviewSummaryProvider(profile.id));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Nút ôn tập hôm nay
          summary.when(
            data: (s) => _StartReviewButton(profile: profile, summary: s),
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('Lỗi tải lịch ôn: $e'),
          ),

          const SizedBox(height: 12),

          // Thống kê ngắn
          summary.maybeWhen(
            data: (s) => Row(
              children: [
                _StatChip(label: 'Đang học', value: s.learning),
                const SizedBox(width: 8),
                _StatChip(label: 'Thuần thục', value: s.mastered),
                const SizedBox(width: 8),
                _StatChip(
                  label: QAGateService.contentPreview ? 'Có thể ôn' : 'Đã duyệt',
                  value: s.totalApproved,
                ),
              ],
            ),
            orElse: () => const SizedBox.shrink(),
          ),

          const SizedBox(height: 28),

          Row(
            children: [
              const Text(
                '📚 Mục ôn tập',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textMain,
                ),
              ),
              const Spacer(),
              Text(
                '${categories.length}/${AppConstants.maxActiveCategories}',
                style: const TextStyle(fontSize: 13, color: AppTheme.textSub),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (categories.isEmpty)
            _EmptyCategoryHint(profile: profile)
          else
            ...categories.map(
              (catId) => _PractitionerCategoryTile(
                profile: profile,
                categoryId: catId,
              ),
            ),

          const SizedBox(height: 20),
          if (profile.canAddCategory) _AddCategoryButton(profile: profile),

          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: profile.paliFirst,
            activeColor: AppTheme.primary,
            title: const Text('Hiển thị Pali trước tiếng Việt'),
            onChanged: (v) => ref
                .read(profileNotifierProvider.notifier)
                .setPaliFirst(profileId: profile.id, value: v),
          ),

          // Hiện chú giải (D36 §3) — cũng cần cho màn Hành giả (mặt sau thẻ).
          const SizedBox(height: 8),
          const ChuGiaiSwitch(),

          // APP-004-NGUON-GIAY-PHEP — ghi nguồn bắt buộc theo D37.
          const SizedBox(height: 4),
          ListTile(
            key: const Key('nguon-giay-phep-tile'),
            contentPadding: EdgeInsets.zero,
            leading:
                const Icon(Icons.policy_outlined, color: AppTheme.primary),
            title: const Text('Nguồn & giấy phép'),
            subtitle: const Text('Ghi công nguồn & giấy phép (D37)'),
            trailing:
                const Icon(Icons.chevron_right, color: AppTheme.textSub),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const NguonGiayPhepScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StartReviewButton extends StatelessWidget {
  final ChildProfileHive profile;
  final ReviewSummary summary;

  const _StartReviewButton({required this.profile, required this.summary});

  @override
  Widget build(BuildContext context) {
    final hasWork = summary.todayTotal > 0;
    final hasCategories = profile.activeCategories.isNotEmpty;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: hasCategories
            ? () => openReviewAndRefresh(context, profile: profile)
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: hasWork ? AppTheme.primary : Colors.grey.shade300,
          foregroundColor: hasWork ? Colors.white : AppTheme.textSub,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: hasWork ? 4 : 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              hasWork ? Icons.play_arrow_rounded : Icons.check_circle_outline,
              size: 28,
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                !hasCategories
                    ? 'Thêm mục học để bắt đầu'
                    : hasWork
                        ? 'Ôn tập hôm nay (${summary.todayTotal} thẻ)'
                        : 'Hôm nay đã ôn xong',
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final int value;

  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Column(
          children: [
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: AppTheme.textSub),
            ),
          ],
        ),
      ),
    );
  }
}

class _PractitionerCategoryTile extends ConsumerWidget {
  final ChildProfileHive profile;
  final String categoryId;

  const _PractitionerCategoryTile({
    required this.profile,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(categoryStatsProvider(
      CategoryStatsParams(childId: profile.id, categoryId: categoryId),
    ));

    return stats.when(
      data: (data) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade100),
        ),
        // Material trong suốt: Flutter test bắt lỗi "ListTile background
        // color or ink splashes may be invisible" khi ListTile nằm trong
        // DecoratedBox có nền → làm test D27 đỏ.
        child: Material(
          color: Colors.transparent,
          child: ListTile(
          leading: Text(data.emoji, style: const TextStyle(fontSize: 26)),
          title: Text(
            data.displayName,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            data.totalBits == 0
                ? 'Đang chờ kiểm duyệt nội dung'
                : QAGateService.contentPreview
                    ? '${data.totalBits} bài (bản xem trước)'
                    : '${data.totalBits} bài đã kiểm duyệt',
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'Trích dẫn & nguồn',
                icon: const Icon(Icons.menu_book_outlined),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => IntelligenceProgramScreen(
                      childId: profile.id,
                      categoryId: categoryId,
                      categoryName: data.displayName,
                    ),
                  ),
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
          onTap: () => openReviewAndRefresh(
            context,
            profile: profile,
            categoryId: categoryId,
          ),
          ),
        ),
      ),
      loading: () => const _CategoryCardSkeleton(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

// ─── Start Session Button ─────────────────────────────────

class _StartSessionButton extends ConsumerWidget {
  final ChildProfileHive profile;

  const _StartSessionButton({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionCount = ref.watch(todaySessionCountProvider(profile.id));

    return sessionCount.when(
      data: (count) {
        final isDone = count >= AppConstants.sessionsPerDay;
        final firstCategory = profile.activeCategories.isNotEmpty
            ? profile.activeCategories.first
            : null;

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isDone || firstCategory == null
                ? null
                : () => openSessionAndRefresh(
                      context,
                      categoryId: firstCategory,
                      profile: profile,
                    ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isDone ? Colors.grey.shade300 : AppTheme.primary,
              foregroundColor: isDone ? AppTheme.textSub : Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              elevation: isDone ? 0 : 4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isDone
                      ? Icons.check_circle_outline
                      : Icons.play_arrow_rounded,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Text(
                  isDone
                      ? 'Hoàn thành hôm nay!'
                      : firstCategory == null
                          ? 'Thêm mục học để bắt đầu'
                          : 'Bắt đầu buổi ${count + 1}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const LinearProgressIndicator(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

// ─── Category Card ────────────────────────────────────────

class _CategoryCard extends ConsumerWidget {
  final String childId;
  final String categoryId;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.childId,
    required this.categoryId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(categoryStatsProvider(
      CategoryStatsParams(childId: childId, categoryId: categoryId),
    ));

    return stats.when(
      data: (data) => GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: data.hasWarning
                ? Border.all(color: Colors.orange.shade300, width: 1.5)
                : null,
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  // Category icon
                  Text(
                    data.emoji,
                    style: const TextStyle(fontSize: 28),
                  ),
                  const SizedBox(width: 14),

                  // Name + stats
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                data.displayName,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textMain,
                                ),
                              ),
                            ),
                            // Warning badge — AC-21
                            if (data.hasWarning)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade50,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  '⚠️ Cần thêm thẻ',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.orange,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        // Lifecycle badge
                        Text(
                          data.lifecycleSummary,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.textSub,
                          ),
                        ),
                        CategoryLevelProgressIndicator(
                          childId: childId,
                          categoryId: categoryId,
                        ),
                      ],
                    ),
                  ),

                  // Nguồn & trích dẫn (parent-only) — Spec v2.0 §1.3
                  IconButton(
                    tooltip: 'Nguồn & trích dẫn (cha mẹ)',
                    icon: const Icon(
                      Icons.menu_book_outlined,
                      color: AppTheme.primary,
                    ),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => IntelligenceProgramScreen(
                          childId: childId,
                          categoryId: categoryId,
                          categoryName: data.displayName,
                        ),
                      ),
                    ),
                  ),

                  // Arrow
                  const Icon(
                    Icons.chevron_right,
                    color: AppTheme.textSub,
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Progress bar tổng
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: data.overallProgress,
                  backgroundColor: Colors.grey.shade100,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    data.hasWarning ? Colors.orange : AppTheme.primary,
                  ),
                  minHeight: 6,
                ),
              ),

              const SizedBox(height: 6),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${data.totalBits} thẻ',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSub,
                    ),
                  ),
                  Text(
                    '${(data.overallProgress * 100).round()}% hoàn thành',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSub,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      loading: () => const _CategoryCardSkeleton(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _CategoryCardSkeleton extends StatelessWidget {
  const _CategoryCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      height: 100,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}

// ─── Add Category Button ──────────────────────────────────

class _AddCategoryButton extends ConsumerWidget {
  final ChildProfileHive profile;

  const _AddCategoryButton({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => _showCategoryPicker(context, ref),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.primary.withOpacity(0.3),
            style: BorderStyle.solid,
            width: 1.5,
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline, color: AppTheme.primary),
            SizedBox(width: 10),
            Text(
              'Thêm mục học',
              style: TextStyle(
                color: AppTheme.primary,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCategoryPicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _CategoryPickerSheet(profile: profile),
    );
  }
}

// ─── Empty + No Profile ───────────────────────────────────

class _EmptyCategoryHint extends StatelessWidget {
  final ChildProfileHive profile;

  const _EmptyCategoryHint({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Text('📖', style: TextStyle(fontSize: 48)),
          SizedBox(height: 16),
          Text(
            'Chưa có mục học nào.\nThêm mục đầu tiên để bắt đầu!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.textSub,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _NoProfileView extends ConsumerWidget {
  const _NoProfileView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🧒', style: TextStyle(fontSize: 64)),
            const SizedBox(height: 24),
            const Text(
              'Tạo hồ sơ người học\nđể bắt đầu',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textMain,
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _createProfile(context, ref),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Tạo hồ sơ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createProfile(BuildContext context, WidgetRef ref) =>
      showCreateProfileDialog(context);
}

/// Hộp thoại tạo hồ sơ người học.
/// - Chọn loại người học (D22): Cư sĩ / Người tu → chế độ Hành giả (ôn tập
///   chủ động + lặp lại ngắt quãng); Trẻ em → chế độ Gia đình (Doman).
/// - Bấm "Tạo" hoặc nhấn Enter đều tạo hồ sơ (trên web người dùng hay nhấn Enter).
/// - Dùng context của chính dialog để đóng, và chờ lưu Hive xong.
Future<void> showCreateProfileDialog(BuildContext context) async {
  // Dùng ProviderContainer thay vì WidgetRef: widget gọi hàm này (vd. bottom
  // sheet) có thể đã bị dispose khi người dùng bấm "Tạo".
  final container = ProviderScope.containerOf(context, listen: false);
  final messenger = ScaffoldMessenger.maybeOf(context);
  final nameController = TextEditingController();
  var saving = false;
  var learnerType = LearnerType.layperson;
  var paliFirst = false;

  await showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, setDialogState) {
        Future<void> submit() async {
          final name = nameController.text.trim();
          if (name.isEmpty || saving) return;
          setDialogState(() => saving = true);
          try {
            await container.read(profileNotifierProvider.notifier).createProfile(
                  name: name,
                  learnerType: learnerType,
                  paliFirst: learnerType == LearnerType.child ? false : paliFirst,
                );
            if (dialogContext.mounted) Navigator.of(dialogContext).pop();
          } catch (e) {
            setDialogState(() => saving = false);
            messenger?.showSnackBar(
              SnackBar(content: Text('Không tạo được hồ sơ: $e')),
            );
          }
        }

        return AlertDialog(
          title: const Text('Hồ sơ người học'),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: nameController,
                    autofocus: true,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => submit(),
                    onChanged: (_) => setDialogState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Tên / Pháp danh',
                      hintText: 'Nhập tên rồi bấm Tạo hoặc Enter...',
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Bạn là',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSub,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...LearnerType.all.map(
                    (type) => _LearnerTypeOption(
                      type: type,
                      selected: type == learnerType,
                      onTap: () => setDialogState(() {
                        learnerType = type;
                        paliFirst = type == LearnerType.monastic;
                      }),
                    ),
                  ),
                  if (learnerType != LearnerType.child)
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      value: paliFirst,
                      activeColor: AppTheme.primary,
                      onChanged: (v) => setDialogState(() => paliFirst = v),
                      title: const Text('Hiển thị Pali trước tiếng Việt'),
                    ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Huỷ'),
            ),
            ElevatedButton(
              onPressed: nameController.text.trim().isEmpty || saving
                  ? null
                  : submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                foregroundColor: Colors.white,
              ),
              child: saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Tạo'),
            ),
          ],
        );
      },
    ),
  );
}

class _LearnerTypeOption extends StatelessWidget {
  final String type;
  final bool selected;
  final VoidCallback onTap;

  const _LearnerTypeOption({
    required this.type,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected
                ? AppTheme.primary.withOpacity(0.07)
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? AppTheme.primary : Colors.grey.shade200,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(LearnerType.emoji(type), style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LearnerType.label(type),
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textMain,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      LearnerType.description(type),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSub,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                const Icon(Icons.check_circle, color: AppTheme.primary, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Profile Switcher Sheet ───────────────────────────────

class _ProfileSwitcherSheet extends ConsumerWidget {
  const _ProfileSwitcherSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileNotifierProvider);
    final list = profileState.allProfiles;
    final activeId = profileState.activeProfile?.id;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Chọn người học',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...list.map(
              (p) => ListTile(
                leading: Text(
                  p.avatarEmoji,
                  style: const TextStyle(fontSize: 28),
                ),
                title: Text(p.name),
                subtitle: Text(
                  p.ageDisplay ??
                      '${p.activeCategories.length} mục học · ${p.displaySpeedMs}ms/thẻ',
                ),
                trailing: p.id == activeId
                    ? const Icon(Icons.check_circle, color: AppTheme.primary)
                    : null,
                onTap: () {
                  ref
                      .read(profileNotifierProvider.notifier)
                      .setActiveProfile(p.id);
                  Navigator.pop(context);
                },
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.add, color: AppTheme.primary),
              title: const Text(
                'Thêm người học',
                style: TextStyle(color: AppTheme.primary),
              ),
              onTap: () {
                // Đóng sheet rồi mở hộp thoại tạo hồ sơ trên context gốc
                final rootContext =
                    Navigator.of(context, rootNavigator: true).context;
                Navigator.pop(context);
                showCreateProfileDialog(rootContext);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Category Picker Sheet ────────────────────────────────

class _CategoryPickerSheet extends ConsumerWidget {
  final ChildProfileHive profile;

  const _CategoryPickerSheet({required this.profile});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Lấy profile mới nhất từ state (rebuild khi thêm mục học)
    final profile =
        ref.watch(profileNotifierProvider).activeProfile ?? this.profile;

    // Các categories có sẵn từ Spec — 5 Realms MVP
    const availableCategories = [
      _CategoryOption(
        id: 'foundation_suttas',
        emoji: '🪷',
        name: 'Kinh nền tảng',
        desc: 'Hạnh Phúc, Chuyển Pháp Luân, Từ Bi, Kālāma...',
        phase: 1,
      ),
      _CategoryOption(
        id: 'majjhima_nikaya',
        emoji: '📖',
        name: 'Trung Bộ (Majjhima)',
        desc: '15 kinh tiêu biểu',
        phase: 1,
      ),
      _CategoryOption(
        id: 'digha_nikaya',
        emoji: '📚',
        name: 'Trường Bộ (Dīgha)',
        desc: '34 bài kinh',
        phase: 1,
      ),
      _CategoryOption(
        id: 'dhamma_concepts',
        emoji: '☸️',
        name: 'Khái niệm Pháp học',
        desc: 'Tứ Diệu Đế, Bát Chánh Đạo...',
        phase: 1,
      ),
      _CategoryOption(
        id: 'vinaya_parajika',
        emoji: '⚖️',
        name: 'Luật Tạng — Pārājika',
        desc: '4 giới nặng nhất',
        phase: 2,
      ),
      _CategoryOption(
        id: 'abhidhamma_cetasika',
        emoji: '🧠',
        name: 'Luận Tạng — Tâm sở',
        desc: '52 Tâm sở (Cetasika)',
        phase: 3,
      ),
    ];

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      expand: false,
      builder: (_, controller) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Thêm mục học',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${profile.activeCategories.length}/${AppConstants.maxActiveCategories} mục đang học',
              style: const TextStyle(
                color: AppTheme.textSub,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                controller: controller,
                itemCount: availableCategories.length,
                itemBuilder: (_, i) {
                  final cat = availableCategories[i];
                  final isActive = profile.activeCategories.contains(cat.id);
                  final isPhase1 = cat.phase == 1;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppTheme.primary.withOpacity(0.05)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isActive
                            ? AppTheme.primary.withOpacity(0.3)
                            : Colors.grey.shade100,
                      ),
                    ),
                    // Material trong suốt — tránh lỗi test "ListTile
                    // background color or ink splashes may be invisible".
                    child: Material(
                      color: Colors.transparent,
                      child: ListTile(
                      leading: Text(
                        cat.emoji,
                        style: const TextStyle(fontSize: 24),
                      ),
                      title: Text(
                        cat.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color:
                              isPhase1 ? AppTheme.textMain : AppTheme.textSub,
                        ),
                      ),
                      subtitle: Text(cat.desc),
                      trailing: isActive
                          ? const Icon(
                              Icons.check_circle,
                              color: AppTheme.primary,
                            )
                          : isPhase1
                              ? const Icon(
                                  Icons.add_circle_outline,
                                  color: AppTheme.primary,
                                )
                              : Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Phase ${cat.phase}',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppTheme.textSub,
                                    ),
                                  ),
                                ),
                      onTap: isActive || !isPhase1
                          ? null
                          : () {
                              ref
                                  .read(profileNotifierProvider.notifier)
                                  .addCategory(
                                    profileId: profile.id,
                                    categoryId: cat.id,
                                  );
                                  Navigator.pop(context);
                            },
                    ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryOption {
  final String id;
  final String emoji;
  final String name;
  final String desc;
  final int phase;

  const _CategoryOption({
    required this.id,
    required this.emoji,
    required this.name,
    required this.desc,
    required this.phase,
  });
}
