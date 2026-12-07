import 'package:flutter/foundation.dart';
import '../domain/entities/bit_entity.dart';
import '../data/models/bit_hive_model.dart';

class QAGateService {
  /// Chế độ xem trước cho người kiểm duyệt nội dung (D26).
  ///
  /// Chỉ bật khi chạy bản debug/profile với
  /// `--dart-define=MICROGEMS_CONTENT_PREVIEW=true`. Bản release LUÔN tắt
  /// (kReleaseMode) → người dùng thật chỉ thấy nội dung "approved".
  static const bool contentPreview =
      !kReleaseMode && bool.fromEnvironment('MICROGEMS_CONTENT_PREVIEW');

  /// Trạng thái nào được hiển thị. Mặc định: chỉ approved.
  /// Xem trước: thêm self_checked + peer_reviewed (KHÔNG bao giờ draft/disputed).
  static bool isVisibleStatus(QAStatus status, {bool preview = contentPreview}) {
    if (status == QAStatus.approved) return true;
    if (!preview) return false;
    return status == QAStatus.selfChecked || status == QAStatus.peerReviewed;
  }

  // Production Gate — PRD AC-57
  static bool canRelease(BitEntity bit, {bool preview = contentPreview}) {
    // 1. Chỉ "approved" — Spec v2.0 §1.4 (D-AC57, 2026-12-03)
    if (!isVisibleStatus(bit.qaStatus, preview: preview)) return false;

    // 2. Tên Pali và Việt không được trống
    if (bit.nameVi.isEmpty || bit.namePali.isEmpty) return false;

    // 3. Level 1 phải tồn tại và đã approved
    final level1 = bit.getLevel(1);
    if (level1 == null ||
        level1.factVi.isEmpty ||
        !isVisibleStatus(level1.qaStatus, preview: preview)) {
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
