// Kiểm tra gói nội dung (Spec 1.1 + 2.1, D24, D26).
//
// Thuần Dart (không import Flutter) để dùng được ở 3 nơi:
//   1. App — AssetBitLoader bỏ qua Bit lỗi thay vì làm hỏng cả gói.
//   2. Test — `flutter test` kiểm tra mọi file trong assets/data (chặn CI).
//   3. CLI — `dart run tool/validate_content.dart` cho người làm nội dung.

enum IssueLevel { error, warning }

class ContentIssue {
  final IssueLevel level;
  final String bitId;
  final String code;
  final String message;

  const ContentIssue(this.level, this.bitId, this.code, this.message);

  bool get isError => level == IssueLevel.error;

  @override
  String toString() =>
      '${isError ? 'LỖI' : 'CẢNH BÁO'} [$bitId] $code: $message';
}

/// Tình trạng sẵn sàng launch của một Bit (D24: Level 1–3 approved).
class BitReadiness {
  final String bitId;
  final String ref;
  final String nameVi;
  final int levels;
  final Map<String, int> statusCounts; // qa_status → số level
  final int approvedCoreLevels; // số level 1–3 đã approved

  const BitReadiness({
    required this.bitId,
    required this.ref,
    required this.nameVi,
    required this.levels,
    required this.statusCounts,
    required this.approvedCoreLevels,
  });

  bool get launchReady => approvedCoreLevels >= ContentValidator.coreLevels;
}

class ContentValidator {
  static const int coreLevels = 3; // D24
  static const int maxLevels = 10; // Spec 1.1

  static const bitTypes = {'sutta', 'dhamma', 'vinaya', 'abhidhamma'};
  static const pitakas = {'sutta', 'vinaya', 'abhidhamma'};
  static const qaStatuses = {
    'draft',
    'self_checked',
    'peer_reviewed',
    'disputed',
    'approved',
  };
  static const categories = {
    'foundation_suttas',
    'digha_nikaya',
    'majjhima_nikaya',
    'dhamma_concepts',
    'vinaya_parajika',
    'abhidhamma_cetasika',
  };

  static final _idPattern = RegExp(r'^[a-z]+[0-9]+(\.[0-9]+)*(-[0-9]+)?$');

  /// Dấu kết hợp rời (U+0300–U+036F): chữ chưa chuẩn hóa NFC. Gõ "ṃ" bằng
  /// "m + ̣" sẽ hiển thị lệch và làm hỏng tìm kiếm.
  static final _combining = RegExp('[\u0300-\u036F]');

  /// Kiểm tra một Bit (JSON đã decode).
  static List<ContentIssue> validateBit(Map<String, dynamic> json) {
    final issues = <ContentIssue>[];
    final id = json['id'] is String ? json['id'] as String : '?';
    void err(String code, String msg) =>
        issues.add(ContentIssue(IssueLevel.error, id, code, msg));
    void warn(String code, String msg) =>
        issues.add(ContentIssue(IssueLevel.warning, id, code, msg));

    String? str(String key, {bool required = true, bool allowEmpty = false}) {
      final v = json[key];
      if (v == null) {
        if (required) err('missing_field', 'thiếu trường "$key"');
        return null;
      }
      if (v is! String) {
        err('wrong_type', '"$key" phải là chuỗi');
        return null;
      }
      if (!allowEmpty && v.trim().isEmpty) {
        err('empty_field', '"$key" không được để trống');
      }
      return v;
    }

    final rawId = str('id');
    if (rawId != null && !_idPattern.hasMatch(rawId)) {
      err('bad_id',
          'id "$rawId" không đúng dạng SuttaCentral (vd. snp2.4, sn56.11, an3.65)');
    }
    final bitType = str('bit_type');
    if (bitType != null && !bitTypes.contains(bitType)) {
      err('bad_enum', 'bit_type "$bitType" không hợp lệ ($bitTypes)');
    }
    final pitaka = str('pitaka');
    if (pitaka != null && !pitakas.contains(pitaka)) {
      err('bad_enum', 'pitaka "$pitaka" không hợp lệ ($pitakas)');
    }
    str('nikaya');
    str('collection');
    final category = str('category_id');
    if (category != null && !categories.contains(category)) {
      err('bad_category', 'category_id "$category" không có trong danh mục');
    }
    str('ref');
    str('name_vi');
    str('name_pali');
    str('image', allowEmpty: true);
    str('audio_vi', allowEmpty: true);
    str('audio_pali', required: false, allowEmpty: true);

    final bitStatus = str('qa_status');
    if (bitStatus != null && !qaStatuses.contains(bitStatus)) {
      err('bad_enum', 'qa_status "$bitStatus" không hợp lệ');
    }
    if (bitStatus == 'approved' && _blank(json['reviewed_by'])) {
      err('approved_without_reviewer',
          'Bit "approved" phải có "reviewed_by" (D26 — ai duyệt?)');
    }

    for (final key in ['name_vi', 'name_pali']) {
      final v = json[key];
      if (v is String && _combining.hasMatch(v)) {
        err('not_nfc', '"$key" chứa dấu rời — cần chuẩn hóa Unicode NFC');
      }
    }

    // ── Intelligence programs ──
    final ips = json['intelligence_programs'];
    if (ips is! List || ips.isEmpty) {
      err('no_levels', 'intelligence_programs phải là danh sách không rỗng');
      return issues;
    }

    final seen = <int>{};
    for (var i = 0; i < ips.length; i++) {
      final raw = ips[i];
      if (raw is! Map) {
        err('bad_level', 'intelligence_programs[$i] không phải object');
        continue;
      }
      final u = raw.cast<String, dynamic>();
      final level = u['level'];
      final where = level is int ? 'Level $level' : 'intelligence_programs[$i]';
      if (level is! int || level < 1 || level > maxLevels) {
        err('bad_level', '$where: "level" phải là số nguyên 1–$maxLevels');
      } else if (!seen.add(level)) {
        err('duplicate_level', '$where bị trùng');
      }

      for (final key in ['fact_vi', 'citation']) {
        final v = u[key];
        if (v is! String || v.trim().isEmpty) {
          err('missing_field', '$where: thiếu "$key"');
        }
      }
      final pali = u['fact_pali'];
      if (pali is! String || pali.trim().isEmpty) {
        warn('no_pali', '$where: chưa có "fact_pali"');
      }
      if (_blank(u['citation_full'])) {
        warn('no_citation_full', '$where: chưa có "citation_full"');
      }
      // APP-002-CHU-GIAI-TOGGLE / D36 §3: chú giải phải có nguồn.
      // Có câu mà thiếu nguồn → LỖI; có nguồn mà thiếu câu → CẢNH BÁO.
      if (!_blank(u['chu_giai_vi']) && _blank(u['chu_giai_nguon'])) {
        err('chu_giai_no_source',
            '$where: có "chu_giai_vi" nhưng thiếu "chu_giai_nguon" (D36 §3)');
      }
      if (_blank(u['chu_giai_vi']) && !_blank(u['chu_giai_nguon'])) {
        warn('chu_giai_no_text',
            '$where: có "chu_giai_nguon" nhưng thiếu "chu_giai_vi"');
      }
      for (final key in ['fact_vi', 'fact_pali']) {
        final v = u[key];
        if (v is String && _combining.hasMatch(v)) {
          err('not_nfc', '$where: "$key" chứa dấu rời — cần chuẩn hóa NFC');
        }
      }

      final status = u['qa_status'];
      if (status is! String || !qaStatuses.contains(status)) {
        err('bad_enum', '$where: qa_status "$status" không hợp lệ');
      } else {
        if (status == 'approved' && _blank(u['reviewed_by'])) {
          err('approved_without_reviewer',
              '$where "approved" phải có "reviewed_by" (D26)');
        }
        if (status == 'disputed' && _blank(u['dispute_note'])) {
          err('disputed_without_note', '$where "disputed" phải có "dispute_note"');
        }
      }
    }

    // Level liên tục từ 1 (1, 2, 3… không nhảy cóc)
    if (seen.isNotEmpty) {
      final sorted = seen.toList()..sort();
      for (var i = 0; i < sorted.length; i++) {
        if (sorted[i] != i + 1) {
          err('level_gap', 'các level phải liên tục từ 1 (đang có $sorted)');
          break;
        }
      }
      if (sorted.length < coreLevels) {
        warn('below_core_levels',
            'mới có ${sorted.length} level — launch cần Level 1–$coreLevels (D24)');
      }
    }

    // Bit approved thì Level 1 cũng phải approved (khớp QAGateService)
    if (bitStatus == 'approved') {
      final l1 = ips.whereType<Map>().where((u) => u['level'] == 1);
      if (l1.isEmpty || l1.first['qa_status'] != 'approved') {
        err('approved_bit_unapproved_l1',
            'Bit "approved" nhưng Level 1 chưa approved');
      }
    }

    return issues;
  }

  /// Kiểm tra toàn bộ gói: từng Bit + id trùng.
  static List<ContentIssue> validatePack(List<Map<String, dynamic>> bits) {
    final issues = <ContentIssue>[];
    final ids = <String, int>{};
    for (final b in bits) {
      issues.addAll(validateBit(b));
      final id = b['id'];
      if (id is String) ids[id] = (ids[id] ?? 0) + 1;
    }
    ids.forEach((id, n) {
      if (n > 1) {
        issues.add(ContentIssue(
            IssueLevel.error, id, 'duplicate_id', 'id xuất hiện $n lần'));
      }
    });
    return issues;
  }

  static BitReadiness readiness(Map<String, dynamic> json) {
    final ips = (json['intelligence_programs'] as List? ?? const [])
        .whereType<Map>()
        .toList();
    final counts = <String, int>{};
    var approvedCore = 0;
    for (final u in ips) {
      final s = u['qa_status'] is String ? u['qa_status'] as String : 'draft';
      counts[s] = (counts[s] ?? 0) + 1;
      final level = u['level'];
      if (s == 'approved' && level is int && level <= coreLevels) {
        approvedCore++;
      }
    }
    return BitReadiness(
      bitId: json['id']?.toString() ?? '?',
      ref: json['ref']?.toString() ?? '',
      nameVi: json['name_vi']?.toString() ?? '',
      levels: ips.length,
      statusCounts: counts,
      approvedCoreLevels: json['qa_status'] == 'approved' ? approvedCore : 0,
    );
  }

  static bool _blank(Object? v) => v is! String || v.trim().isEmpty;
}
