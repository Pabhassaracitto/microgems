// lib/domain/entities/session_entity.dart

class SessionEntity {
  final String id;
  final String childId;
  final String categoryId;
  final DateTime startTime;
  final DateTime? endTime;
  final int bitsViewed;
  final int sessionIndex;

  SessionEntity({
    required this.id,
    required this.childId,
    required this.categoryId,
    required this.startTime,
    this.endTime,
    required this.bitsViewed,
    required this.sessionIndex,
  });

  Duration get duration => (endTime ?? DateTime.now()).difference(startTime);
}

class SessionEntityFactory {
  static SessionEntity create({
    required String childId,
    required String categoryId,
    required int bitsViewed,
    required int sessionIndex,
  }) {
    return SessionEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      childId: childId,
      categoryId: categoryId,
      startTime: DateTime.now().subtract(const Duration(minutes: 5)), // Mock start time for now
      endTime: DateTime.now(),
      bitsViewed: bitsViewed,
      sessionIndex: sessionIndex,
    );
  }
}
