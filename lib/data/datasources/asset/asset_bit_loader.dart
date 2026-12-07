import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../../models/bit_hive_model.dart';
import '../local/hive_init.dart';

class AssetBitLoader {
  // Load 1 bit từ JSON file
  static Future<BitHiveModel> loadSingle(String assetPath) async {
    final jsonString = await rootBundle.loadString(assetPath);
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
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
  /// - Khi `version` trong index.json tăng: ghi đè (upsert) nội dung Bit mới.
  ///   Tiến độ học (progress, reviews) KHÔNG bị ảnh hưởng vì lưu ở box khác.
  static Future<void> seedDatabaseIfEmpty() async {
    final box = HiveInit.bits;
    final meta = HiveInit.meta;
    try {
      final (version, paths) = await _readIndex();
      final seeded = (meta.get(_seedVersionKey) as int?) ?? (box.isEmpty ? 0 : 1);
      if (box.isNotEmpty && seeded >= version) return;

      debugPrint('📦 Seeding content pack v$version (was v$seeded)...');
      final bits = await _loadAll(paths);
      for (final bit in bits) {
        await box.put(bit.id, bit);
      }
      await meta.put(_seedVersionKey, version);
      debugPrint('✅ Seeded ${bits.length} bits into Hive');
    } catch (e) {
      debugPrint('❌ Seeding failed: $e');
    }
  }
}
