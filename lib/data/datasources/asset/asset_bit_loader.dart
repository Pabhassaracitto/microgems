import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../../models/bit_hive_model.dart';
import '../local/hive_init.dart';
import '../../../domain/content/content_validator.dart';

class AssetBitLoader {
  /// id cũ → id mới (chuẩn SuttaCentral, v3). "sn" trước đây bị dùng cho
  /// Sutta Nipāta, trùng với Saṃyutta Nikāya (SN 56.11…) → đổi thành "snp".
  static const Map<String, String> legacyIds = {
    'sn1.1': 'snp1.1',
    'sn2.4': 'snp2.4',
  };

  // Load 1 bit từ JSON file (có kiểm tra schema — Spec 1.1)
  static Future<BitHiveModel> loadSingle(String assetPath) async {
    final jsonString = await rootBundle.loadString(assetPath);
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    final issues = ContentValidator.validateBit(json);
    final errors = issues.where((i) => i.isError).toList();
    if (errors.isNotEmpty) {
      throw FormatException(
        'Bit không hợp lệ ($assetPath):\n${errors.join('\n')}',
      );
    }
    if (kDebugMode) {
      for (final w in issues) {
        debugPrint('⚠️ $w');
      }
    }
    return BitHiveModel.fromJson(json);
  }

  static const String _seedVersionKey = 'content_pack_version';

  /// Đọc index.json: {"version": n, "bits": [...]}
  static Future<(int, List<String>)> _readIndex() async {
    final indexString = await rootBundle.loadString('assets/data/index.json');
    final index = jsonDecode(indexString) as Map<String, dynamic>;
    final version = (index['version'] as num?)?.toInt() ?? 1;
    final paths = (index['bits'] as List).cast<String>();
    return (version, paths);
  }

  // Load toàn bộ starter pack từ index file
  static Future<List<BitHiveModel>> loadStarterPack() async {
    try {
      final (_, paths) = await _readIndex();
      return await _loadAll(paths);
    } catch (e) {
      debugPrint('❌ Starter pack load failed: $e');
      return [];
    }
  }

  /// Bit lỗi bị bỏ qua (ghi log) — một file hỏng không làm hỏng cả gói.
  static Future<List<BitHiveModel>> _loadAll(List<String> paths) async {
    final bits = <BitHiveModel>[];
    for (final path in paths) {
      try {
        bits.add(await loadSingle(path));
      } catch (e) {
        debugPrint('⚠️ Failed to load bit: $path — $e');
      }
    }
    return bits;
  }

  /// Seed / cập nhật Hive từ assets.
  ///
  /// - Lần đầu chạy: nạp toàn bộ gói nội dung.
  /// - Khi `version` trong index.json tăng: ghi đè (upsert) nội dung Bit mới,
  ///   xóa Bit "official" không còn trong gói, và chuyển tiến độ học của id cũ
  ///   sang id mới ([legacyIds]). Tiến độ học không bị mất.
  static Future<void> seedDatabaseIfEmpty() async {
    final box = HiveInit.bits;
    final meta = HiveInit.meta;
    try {
      final (version, paths) = await _readIndex();
      final seeded = (meta.get(_seedVersionKey) as int?) ?? (box.isEmpty ? 0 : 1);
      if (box.isNotEmpty && seeded >= version) return;

      debugPrint('📦 Seeding content pack v$version (was v$seeded)...');
      final bits = await _loadAll(paths);
      if (bits.isEmpty) {
        debugPrint('❌ Gói nội dung rỗng/lỗi — giữ nguyên dữ liệu cũ');
        return;
      }
      for (final bit in bits) {
        await box.put(bit.id, bit);
      }

      // Xóa Bit chính thức không còn trong gói (vd. id cũ trước khi đổi tên)
      final packIds = bits.map((b) => b.id).toSet();
      final stale = box.values
          .where((b) => b.source == 'official' && !packIds.contains(b.id))
          .map((b) => b.key)
          .toList();
      if (stale.isNotEmpty) {
        await box.deleteAll(stale);
        debugPrint('🧹 Removed ${stale.length} stale bits');
      }

      await migrateLegacyProgress();
      await meta.put(_seedVersionKey, version);
      debugPrint('✅ Seeded ${bits.length} bits into Hive');
    } catch (e) {
      debugPrint('❌ Seeding failed: $e');
    }
  }

  /// Chuyển thẻ ôn (Hành giả) và tiến độ Doman từ id cũ sang id mới.
  static Future<void> migrateLegacyProgress() async {
    final reviews = HiveInit.reviews;
    for (final card in reviews.values.toList()) {
      final newId = legacyIds[card.bitId];
      if (newId == null) continue;
      final newKey = ReviewCardHive.keyFor(card.learnerId, newId);
      if (!reviews.containsKey(newKey)) {
        await reviews.put(
          newKey,
          ReviewCardHive(
            learnerId: card.learnerId,
            bitId: newId,
            currentLevel: card.currentLevel,
            repetitions: card.repetitions,
            ease: card.ease,
            intervalDays: card.intervalDays,
            dueAt: card.dueAt,
            lastReviewedAt: card.lastReviewedAt,
            lapses: card.lapses,
            totalReviews: card.totalReviews,
            correctReviews: card.correctReviews,
            createdAt: card.createdAt,
          ),
        );
      }
      await card.delete();
    }

    final progress = HiveInit.progress;
    for (final p in progress.values.toList()) {
      final newId = legacyIds[p.bitId];
      if (newId == null) continue;
      final newKey = '${p.childId}_$newId';
      if (!progress.containsKey(newKey)) {
        await progress.put(
          newKey,
          ChildBitProgressHive(
            childId: p.childId,
            bitId: newId,
            viewCount: p.viewCount,
            currentIntelligenceLevel: p.currentIntelligenceLevel,
            lastViewedAt: p.lastViewedAt,
            retiredAt: p.retiredAt,
            reintroductionCount: p.reintroductionCount,
            isRetired: p.isRetired,
            viewHistory: [...p.viewHistory],
          ),
        );
      }
      await p.delete();
    }
  }
}
