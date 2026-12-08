import '../datasources/local/hive_init.dart';
import '../models/bit_hive_model.dart';

/// Lưu trữ thẻ ôn tập (lặp lại ngắt quãng) — D22, chế độ Hành giả.
class ReviewRepository {
  ReviewCardHive? get(String learnerId, String bitId) =>
      HiveInit.reviews.get(ReviewCardHive.keyFor(learnerId, bitId));

  List<ReviewCardHive> cardsFor(String learnerId) => HiveInit.reviews.values
      .where((c) => c.learnerId == learnerId)
      .toList();

  /// Số thẻ mới đã bắt đầu học trong ngày [day] (giới hạn thẻ mới/ngày).
  int newIntroducedOn(String learnerId, DateTime day) =>
      cardsFor(learnerId).where((c) => _sameDay(c.createdAt, day)).length;

  /// Tạo thẻ mới (chưa lưu — chỉ lưu khi người học đánh giá lần đầu).
  ReviewCardHive createNew(String learnerId, String bitId, DateTime now) =>
      ReviewCardHive(
        learnerId: learnerId,
        bitId: bitId,
        dueAt: now,
        createdAt: now,
      );

  Future<void> save(ReviewCardHive card) => HiveInit.reviews
      .put(ReviewCardHive.keyFor(card.learnerId, card.bitId), card);

  /// Xóa toàn bộ tiến độ ôn tập của một người học.
  Future<void> deleteAllFor(String learnerId) async {
    final keys = HiveInit.reviews.keys
        .where((k) => HiveInit.reviews.get(k)?.learnerId == learnerId)
        .toList();
    await HiveInit.reviews.deleteAll(keys);
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
