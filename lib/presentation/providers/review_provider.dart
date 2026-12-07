import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../data/datasources/local/hive_init.dart';
import '../../data/models/bit_hive_model.dart';
import '../../data/repositories/review_repository.dart';
import '../../domain/entities/bit_entity.dart';
import '../../domain/srs/srs_scheduler.dart';
import 'bit_provider.dart';
import 'profile_provider.dart';

// ─── Repository ───────────────────────────────────────────

final reviewRepositoryProvider = Provider<ReviewRepository>((ref) {
  return ReviewRepository();
});

// ─── Review item ──────────────────────────────────────────

/// Một thẻ trong phiên ôn: nội dung Bit (chỉ level đã approved) + lịch ôn.
class ReviewItem {
  final BitEntity bit;
  final ReviewCardHive card;
  final bool isNew;

  const ReviewItem({
    required this.bit,
    required this.card,
    required this.isNew,
  });

  List<IntelligenceUnit> get _sortedLevels =>
      [...bit.intelligencePrograms]..sort((a, b) => a.level.compareTo(b.level));

  /// Sự thật của level đang ôn (level cao nhất đã approved ≤ currentLevel).
  IntelligenceUnit? get currentFact {
    final levels = _sortedLevels;
    if (levels.isEmpty) return null;
    IntelligenceUnit? best;
    for (final l in levels) {
      if (l.level <= card.currentLevel) best = l;
    }
    return best ?? levels.first;
  }

  /// Level approved kế tiếp sau [level], hoặc null nếu đã hết.
  int? nextLevelAfter(int level) {
    for (final l in _sortedLevels) {
      if (l.level > level) return l.level;
    }
    return null;
  }

  int get totalLevels => bit.intelligencePrograms.length;

  SrsState get srsState => SrsState(
        repetitions: card.repetitions,
        ease: card.ease,
        intervalDays: card.intervalDays,
        lapses: card.lapses,
      );
}

// ─── Session state ────────────────────────────────────────

enum ReviewStatus { loading, active, empty, done }

class ReviewSessionState {
  final ReviewStatus status;
  final List<ReviewItem> items;
  final int index;
  final bool revealed;
  final int reviewed; // số lượt đánh giá
  final int correct; // số lượt nhớ (không phải "Quên")
  final Set<String> newLearned; // bitId thẻ mới đã học
  final List<String> levelUps; // mô tả các lần mở level mới
  final int dueTomorrow;
  final int approvedBits; // số Bit đã kiểm duyệt trong các mục học
  final DateTime? nextDue; // lần ôn kế tiếp (khi hôm nay không còn thẻ)

  const ReviewSessionState({
    this.status = ReviewStatus.loading,
    this.items = const [],
    this.index = 0,
    this.revealed = false,
    this.reviewed = 0,
    this.correct = 0,
    this.newLearned = const {},
    this.levelUps = const [],
    this.dueTomorrow = 0,
    this.approvedBits = 0,
    this.nextDue,
  });

  ReviewItem? get current => index < items.length ? items[index] : null;

  /// Thẻ mới (lần đầu gặp) hiển thị luôn mặt sau để học — chưa có gì để
  /// nhớ lại. Thẻ đã học phải nhớ lại trước rồi mới lật.
  bool get isRevealed => revealed || (current?.isNew ?? false);

  int get remaining => items.length - index;

  double get accuracy => reviewed == 0 ? 0 : correct / reviewed;

  ReviewSessionState copyWith({
    ReviewStatus? status,
    List<ReviewItem>? items,
    int? index,
    bool? revealed,
    int? reviewed,
    int? correct,
    Set<String>? newLearned,
    List<String>? levelUps,
    int? dueTomorrow,
    int? approvedBits,
    DateTime? nextDue,
  }) {
    return ReviewSessionState(
      status: status ?? this.status,
      items: items ?? this.items,
      index: index ?? this.index,
      revealed: revealed ?? this.revealed,
      reviewed: reviewed ?? this.reviewed,
      correct: correct ?? this.correct,
      newLearned: newLearned ?? this.newLearned,
      levelUps: levelUps ?? this.levelUps,
      dueTomorrow: dueTomorrow ?? this.dueTomorrow,
      approvedBits: approvedBits ?? this.approvedBits,
      nextDue: nextDue ?? this.nextDue,
    );
  }
}

// ─── Session notifier ─────────────────────────────────────

class ReviewSessionNotifier extends StateNotifier<ReviewSessionState> {
  final Ref _ref;
  String _learnerId = '';

  ReviewSessionNotifier(this._ref) : super(const ReviewSessionState());

  ReviewRepository get _repo => _ref.read(reviewRepositoryProvider);

  /// Xây hàng đợi: thẻ đến hạn (cũ nhất trước) + thẻ mới (giới hạn/ngày).
  Future<void> start({
    required ChildProfileHive profile,
    String? categoryId,
  }) async {
    _learnerId = profile.id;
    state = const ReviewSessionState(status: ReviewStatus.loading);

    final now = DateTime.now();
    final categories =
        categoryId != null ? [categoryId] : profile.activeCategories;
    final bits = await _loadApprovedBits(profile.id, categories);

    final newBudget = max(
      0,
      AppConstants.newCardsPerDay - _repo.newIntroducedOn(profile.id, now),
    );

    final due = <ReviewItem>[];
    final fresh = <ReviewItem>[];
    for (final bit in bits) {
      final card = _repo.get(profile.id, bit.id);
      if (card == null) {
        if (fresh.length < newBudget) {
          fresh.add(ReviewItem(
            bit: bit,
            card: _repo.createNew(profile.id, bit.id, now),
            isNew: true,
          ));
        }
      } else if (card.isDue(now)) {
        due.add(ReviewItem(bit: bit, card: card, isNew: false));
      }
    }
    due.sort((a, b) => a.card.dueAt.compareTo(b.card.dueAt));

    final items = [
      ...due.take(AppConstants.maxReviewsPerSession),
      ...fresh,
    ];
    if (!mounted) return;
    state = ReviewSessionState(
      status: items.isEmpty ? ReviewStatus.empty : ReviewStatus.active,
      items: items,
      approvedBits: bits.length,
      nextDue: items.isEmpty ? _nextDue(bits.map((b) => b.id).toSet()) : null,
    );
  }

  Future<List<BitEntity>> _loadApprovedBits(
    String learnerId,
    List<String> categories,
  ) async {
    final repo = _ref.read(bitRepositoryProvider);
    final seen = <String>{};
    final result = <BitEntity>[];
    for (final c in categories) {
      final bits = await repo.getApprovedBitsForCategory(
        childId: learnerId,
        categoryId: c,
      );
      for (final b in bits) {
        if (seen.add(b.id)) result.add(b);
      }
    }
    return result;
  }

  DateTime? _nextDue(Set<String> bitIds) {
    DateTime? next;
    for (final c in _repo.cardsFor(_learnerId)) {
      if (!bitIds.contains(c.bitId)) continue;
      if (next == null || c.dueAt.isBefore(next)) next = c.dueAt;
    }
    return next;
  }

  void reveal() {
    if (state.status != ReviewStatus.active || state.isRevealed) return;
    state = state.copyWith(revealed: true);
  }

  Future<void> rate(ReviewRating rating) async {
    final item = state.current;
    if (item == null || !state.isRevealed) return;

    final now = DateTime.now();
    final card = item.card;
    final result = SrsScheduler.schedule(item.srsState, rating, now);

    card.repetitions = result.state.repetitions;
    card.ease = result.state.ease;
    card.intervalDays = result.state.intervalDays;
    card.lapses = result.state.lapses;
    card.dueAt = result.dueAt;
    card.lastReviewedAt = now;
    card.totalReviews = card.totalReviews + 1;
    if (rating.isCorrect) card.correctReviews = card.correctReviews + 1;

    // Thuần thục → mở level approved kế tiếp, học lại từ 1 ngày (D22)
    final levelUps = [...state.levelUps];
    if (SrsScheduler.isMastered(result.state)) {
      final next = item.nextLevelAfter(card.currentLevel);
      if (next != null) {
        card.currentLevel = next;
        card.repetitions = 0;
        card.intervalDays = 1;
        final today = DateTime(now.year, now.month, now.day);
        card.dueAt = today.add(const Duration(days: 1));
        levelUps.add('${item.bit.nameVi} → Level $next');
      }
    }

    await _repo.save(card);
    if (!mounted) return;

    final items = [...state.items];
    if (rating == ReviewRating.again) {
      // Học lại ngay trong phiên này (đặt cuối hàng đợi)
      items.add(ReviewItem(bit: item.bit, card: card, isNew: false));
    }

    final newLearned = {...state.newLearned};
    if (item.isNew) newLearned.add(item.bit.id);

    final nextIndex = state.index + 1;
    final finished = nextIndex >= items.length;

    state = state.copyWith(
      items: items,
      index: nextIndex,
      revealed: false,
      reviewed: state.reviewed + 1,
      correct: state.correct + (rating.isCorrect ? 1 : 0),
      newLearned: newLearned,
      levelUps: levelUps,
      status: finished ? ReviewStatus.done : ReviewStatus.active,
      dueTomorrow: finished ? _countDueTomorrow(now) : state.dueTomorrow,
    );
  }

  int _countDueTomorrow(DateTime now) {
    final endOfTomorrow =
        DateTime(now.year, now.month, now.day).add(const Duration(days: 2));
    return _repo
        .cardsFor(_learnerId)
        .where((c) => c.dueAt.isAfter(now) && c.dueAt.isBefore(endOfTomorrow))
        .length;
  }
}

final reviewSessionProvider = StateNotifierProvider.autoDispose<
    ReviewSessionNotifier, ReviewSessionState>((ref) {
  return ReviewSessionNotifier(ref);
});

// ─── Dashboard summary ────────────────────────────────────

class ReviewSummary {
  final int due;
  final int newAvailable;
  final int learning;
  final int mastered;
  final int totalApproved;

  const ReviewSummary({
    this.due = 0,
    this.newAvailable = 0,
    this.learning = 0,
    this.mastered = 0,
    this.totalApproved = 0,
  });

  int get todayTotal => due + newAvailable;
}

/// Tóm tắt hôm nay cho người học chế độ Hành giả.
final reviewSummaryProvider =
    FutureProvider.autoDispose.family<ReviewSummary, String>(
        (ref, learnerId) async {
  // Tính lại khi hồ sơ thay đổi (thêm/bớt mục học)
  ref.watch(profileNotifierProvider);
  final profile = HiveInit.profiles.get(learnerId);
  if (profile == null) return const ReviewSummary();

  final repo = ref.read(reviewRepositoryProvider);
  final bitRepo = ref.read(bitRepositoryProvider);
  final now = DateTime.now();

  final bitIds = <String>{};
  for (final c in profile.activeCategories) {
    final bits = await bitRepo.getApprovedBitsForCategory(
      childId: learnerId,
      categoryId: c,
    );
    bitIds.addAll(bits.map((b) => b.id));
  }

  var due = 0, learning = 0, mastered = 0, seen = 0;
  for (final id in bitIds) {
    final card = repo.get(learnerId, id);
    if (card == null) continue;
    seen++;
    if (card.isDue(now)) due++;
    if (card.intervalDays >= AppConstants.masteryIntervalDays) {
      mastered++;
    } else {
      learning++;
    }
  }

  final newBudget = max(
    0,
    AppConstants.newCardsPerDay - repo.newIntroducedOn(learnerId, now),
  );
  return ReviewSummary(
    due: due,
    newAvailable: min(newBudget, bitIds.length - seen),
    learning: learning,
    mastered: mastered,
    totalApproved: bitIds.length,
  );
});
