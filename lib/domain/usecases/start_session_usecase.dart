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

    // Hard cap — AC-09
    final queue = shuffled
        .take(AppConstants.maxSessionCards)
        .toList();

    return StartSessionResult.success(
      queue: queue,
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
  final List<BitEntity> queue;
  final int sessionIndex;
  final String? failureReason;

  const StartSessionResult._({
    required this.success,
    this.queue = const [],
    this.sessionIndex = 0,
    this.failureReason,
  });

  factory StartSessionResult.success({
    required List<BitEntity> queue,
    required int sessionIndex,
  }) => StartSessionResult._(
        success: true,
        queue: queue,
        sessionIndex: sessionIndex,
      );

  factory StartSessionResult.allSessionsComplete() =>
      const StartSessionResult._(
        success: false,
        failureReason: 'all_sessions_complete',
      );

  factory StartSessionResult.noBitsAvailable() =>
      const StartSessionResult._(
        success: false,
        failureReason: 'no_bits_available',
      );
}
