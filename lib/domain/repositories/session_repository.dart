// lib/domain/repositories/session_repository.dart

abstract class SessionRepository {
  // Số session hôm nay (0, 1, hoặc 2)
  Future<int> getSessionCountToday(String childId);

  // Lưu session record
  // Note: SessionEntity is assumed to be defined in domain/entities
  Future<void> saveSession(dynamic session);

  // Lịch sử session
  Future<List<dynamic>> getSessionHistory({
    required String childId,
    int limit = 30,
  });

  // Kiểm tra đã đủ 3 session hôm nay chưa
  Future<bool> hasCompletedAllSessionsToday(String childId);
}
