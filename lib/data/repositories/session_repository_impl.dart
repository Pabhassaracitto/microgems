import '../../domain/repositories/session_repository.dart';
import '../../domain/entities/session_entity.dart';
import '../models/bit_hive_model.dart';
import '../datasources/local/hive_init.dart';

class SessionRepositoryImpl implements SessionRepository {
  @override
  Future<int> getSessionCountToday(String childId) async {
    final now = DateTime.now();
    final today = HiveInit.sessions.values.where((s) =>
        s.childId == childId &&
        s.startTime.year == now.year &&
        s.startTime.month == now.month &&
        s.startTime.day == now.day);
    return today.length;
  }

  @override
  Future<void> saveSession(dynamic session) async {
    if (session is! SessionEntity) return;

    final record = SessionRecord(
      id: session.id,
      childId: session.childId,
      categoryId: session.categoryId,
      startTime: session.startTime,
      endTime: session.endTime,
      bitsViewed: session.bitsViewed,
      sessionIndexToday: session.sessionIndex,
    );

    await HiveInit.sessions.put(record.id, record);
  }

  @override
  Future<List<dynamic>> getSessionHistory({
    required String childId,
    int limit = 30,
  }) async {
    final history = HiveInit.sessions.values
        .where((s) => s.childId == childId)
        .toList();
    
    // Sort and limit
    history.sort((a, b) => b.startTime.compareTo(a.startTime));
    return history.take(limit).toList();
  }

  @override
  Future<bool> hasCompletedAllSessionsToday(String childId) async {
    final count = await getSessionCountToday(childId);
    return count >= 3;
  }
}
