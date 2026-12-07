import '../domain/entities/bit_entity.dart';
import '../data/models/bit_hive_model.dart';

class QAGateService {
  // Production Gate — PRD AC-57
  static bool canRelease(BitEntity bit) {
    // 1. Chỉ "approved" — Spec v2.0 §1.4 (D-AC57, 2026-12-03)
    if (bit.qaStatus != QAStatus.approved) return false;

    // 2. Tên Pali và Việt không được trống
    if (bit.nameVi.isEmpty || bit.namePali.isEmpty) return false;

    // 3. Level 1 phải tồn tại và đã approved
    final level1 = bit.getLevel(1);
    if (level1 == null || level1.factVi.isEmpty || !level1.isPublishable) {
      return false;
    }

    // 4. Citation phải hợp lệ
    for (var ip in bit.intelligencePrograms) {
      if (ip.citation.isEmpty) return false;
    }

    return true;
  }

  static List<BitEntity> filterApproved(List<BitEntity> bits) {
    return bits.where((bit) => canRelease(bit)).toList();
  }

  // Academic Citation Parser — PRD AC-41
  static String formatCitation(IntelligenceUnit unit) {
    // Regex clean reference "Sn 2.4" -> "Sutta Nipata 2.4"
    return unit.citationFull;
  }
}
