import '../../domain/repositories/bit_repository.dart';
import '../../domain/entities/bit_entity.dart';
import '../../domain/entities/progress_entity.dart';
import '../models/bit_hive_model.dart';
import '../datasources/local/hive_init.dart';
import '../../services/qa_gate_service.dart';
import '../../core/utils/natural_order.dart';

class BitRepositoryImpl implements BitRepository {
  @override
  Future<List<BitEntity>> getApprovedBitsForCategory({
    required String childId,
    required String categoryId,
  }) async {
    final bits = HiveInit.bits.values
        .where((b) =>
            b.categoryId == categoryId &&
            QAGateService.isVisibleStatus(b.qaStatus))
        .toList();

    // Gate theo từng level: level chưa approved không bao giờ tới UI
    return bits
        .map((b) => _toEntity(b, approvedLevelsOnly: true))
        .where(QAGateService.canRelease)
        .toList()
      ..sort((a, b) => naturalIdCompare(a.id, b.id));
  }

  @override
  Future<List<BitEntity>> getAllBitsForCategory(String categoryId) async {
    final bits = HiveInit.bits.values
        .where((b) => b.categoryId == categoryId)
        .toList();
    return bits.map((b) => _toEntity(b)).toList()
      ..sort((a, b) => naturalIdCompare(a.id, b.id));
  }

  @override
  Future<void> recordView({
    required String childId,
    required String bitId,
  }) async {
    final box = HiveInit.progress;
    final key = '${childId}_$bitId';
    final progress = box.get(key) ?? ChildBitProgressHive(childId: childId, bitId: bitId);
    
    progress.recordView();
    await box.put(key, progress);
  }

  @override
  Future<ProgressEntity?> getProgress({
    required String childId,
    required String bitId,
  }) async {
    final progress = HiveInit.progress.get('${childId}_$bitId');
    if (progress == null) return null;
    return _toProgressEntity(progress);
  }

  @override
  Future<List<ProgressEntity>> getAllProgressForChild(String childId) async {
    return HiveInit.progress.values
        .where((p) => p.childId == childId)
        .map((p) => _toProgressEntity(p))
        .toList();
  }

  @override
  Future<void> retireBit({required String childId, required String bitId}) async {
    final box = HiveInit.progress;
    final key = '${childId}_$bitId';
    final progress = box.get(key);
    if (progress != null) {
      progress.isRetired = true;
      progress.retiredAt = DateTime.now();
      await box.put(key, progress);
    }
  }

  @override
  Future<void> reintroduceBit({required String childId, required String bitId}) async {
    final box = HiveInit.progress;
    final key = '${childId}_$bitId';
    final progress = box.get(key);
    if (progress != null) {
      progress.reintroduce();
      await box.put(key, progress);
    }
  }

  BitEntity _toEntity(BitHiveModel model, {bool approvedLevelsOnly = false}) {
    return BitEntity(
      id: model.id,
      bitType: model.bitType,
      pitaka: model.pitaka,
      nikaya: model.nikaya,
      collection: model.collection,
      categoryId: model.categoryId,
      ref: model.ref,
      nameVi: model.nameVi,
      namePali: model.namePali,
      imagePath: model.imagePath,
      audioViPath: model.audioViPath,
      audioPaliPath: model.audioPaliPath,
      intelligencePrograms: model.intelligencePrograms
          .where((u) =>
              !approvedLevelsOnly || QAGateService.isVisibleStatus(u.qaStatus))
          .map((u) => IntelligenceUnit(
                level: u.level,
                factVi: u.factVi,
                factPali: u.factPali,
                citation: u.citation,
                citationFull: u.citationFull,
                qaStatus: u.qaStatus,
                reviewedBy: u.reviewedBy,
                disputeNote: u.disputeNote,
                chuGiaiVi: u.chuGiaiVi,
                chuGiaiNguon: u.chuGiaiNguon,
              ))
          .toList(),
      qaStatus: model.qaStatus,
    );
  }

  ProgressEntity _toProgressEntity(ChildBitProgressHive model) {
    return ProgressEntity(
      childId: model.childId,
      bitId: model.bitId,
      viewCount: model.viewCount,
      currentIntelligenceLevel: model.currentIntelligenceLevel,
      lastViewedAt: model.lastViewedAt,
      retiredAt: model.retiredAt,
      reintroductionCount: model.reintroductionCount,
      isRetired: model.isRetired,
    );
  }
}
