import '../entities/bit_entity.dart';
import '../entities/progress_entity.dart';

abstract class BitRepository {
  // Lấy bits đã approved cho category — AC-57
  Future<List<BitEntity>> getApprovedBitsForCategory({
    required String childId,
    required String categoryId,
  });

  // Lấy tất cả bits (kể cả draft — cho admin)
  Future<List<BitEntity>> getAllBitsForCategory(String categoryId);

  // Increment view count
  Future<void> recordView({
    required String childId,
    required String bitId,
  });

  // Retire bit
  Future<void> retireBit({
    required String childId,
    required String bitId,
  });

  // Reintroduce bit (unlock next IP level)
  Future<void> reintroduceBit({
    required String childId,
    required String bitId,
  });

  // Progress cho 1 bit
  Future<ProgressEntity?> getProgress({
    required String childId,
    required String bitId,
  });

  // Tất cả progress của child
  Future<List<ProgressEntity>> getAllProgressForChild(String childId);
}
