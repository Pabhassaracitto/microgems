import '../content/intelligence_renderer.dart';
import '../entities/bit_entity.dart';
import '../repositories/bit_repository.dart';
import '../repositories/session_repository.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/seeded_shuffle.dart';

class StartSessionUseCase {
  final BitRepository _bitRepo;
  final SessionRepository _sessionRepo;

  StartSessionUseCase(this._bitRepo, this._sessionRepo);

  Future<StartSessionResult> execute({
    required String childId,
    required String categoryId,
  }) async {
    // Kiểm tra đã đủ 3 session hôm nay chưa — AC-11
    final sessionCount =
        await _sessionRepo.getSessionCountToday(childId);

    if (sessionCount >= AppConstants.sessionsPerDay) {
      return StartSessionResult.allSessionsComplete();
    }

    // Load approved bits — AC-57
    final bits = await _bitRepo.getApprovedBitsForCategory(
      childId: childId,
      categoryId: categoryId,
    );

    if (bits.isEmpty) {
      return StartSessionResult.noBitsAvailable();
    }

    // Doman shuffle — seed khác nhau cho mỗi session — AC-10
    final shuffled = SeededShuffle.shuffle(
      items: bits,
      seed: _buildSeed(childId, sessionCount),
    );

    // Vòng đời thẻ (Spec §1.2): bỏ thẻ đã cất, chọn giai đoạn theo số lượt xem.
    // Hard cap — AC-09; tối đa 5 thẻ sự thật để buổi học ≤ 5 phút.
    final withProgress = <(BitEntity, int, bool)>[];
    for (final bit in shuffled) {
      final p = await _bitRepo.getProgress(childId: childId, bitId: bit.id);
      withProgress.add((bit, p?.viewCount ?? 0, p?.isRetired ?? false));
    }
    final cards = IntelligenceRenderer.buildSession(
      withProgress,
      maxCards: AppConstants.maxSessionCards,
    );

    if (cards.isEmpty) {
      return StartSessionResult.allBitsRetired();
    }

    return StartSessionResult.success(
      cards: cards,
      sessionIndex: sessionCount,
    );
  }

  // Seed = date + sessionIndex + childId hash
  // Đảm bảo mỗi session trong ngày có thứ tự KHÁC NHAU
  int _buildSeed(String childId, int sessionIndex) {
    final now = DateTime.now();
    final datePart = now.year * 10000 + now.month * 100 + now.day;
    final childHash = childId.hashCode.abs() % 1000;
    return datePart + sessionIndex * 10000 + childHash;
  }
}

class StartSessionResult {
  final bool success;
  final List<ChildCard> cards;
  final int sessionIndex;
  final String? failureReason;

  const StartSessionResult._({
    required this.success,
    this.cards = const [],
    this.sessionIndex = 0,
    this.failureReason,
  });

  List<BitEntity> get queue => cards.map((c) => c.bit).toList();

  factory StartSessionResult.success({
    required List<ChildCard> cards,
    required int sessionIndex,
  }) => StartSessionResult._(
        success: true,
        cards: cards,
        sessionIndex: sessionIndex,
      );

  factory StartSessionResult.allSessionsComplete() =>
      const StartSessionResult._(
        success: false,
        failureReason: 'all_sessions_complete',
      );

  factory StartSessionResult.allBitsRetired() =>
      const StartSessionResult._(
        success: false,
        failureReason: 'all_bits_retired',
      );

  factory StartSessionResult.noBitsAvailable() =>
      const StartSessionResult._(
        success: false,
        failureReason: 'no_bits_available',
      );
}
