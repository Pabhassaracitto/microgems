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

  // Load toàn bộ starter pack từ index file
  static Future<List<BitHiveModel>> loadStarterPack() async {
    try {
      final indexString =
          await rootBundle.loadString('assets/data/index.json');
      final index = jsonDecode(indexString) as Map<String, dynamic>;
      final paths = (index['bits'] as List).cast<String>();

      final bits = <BitHiveModel>[];
      for (final path in paths) {
        try {
          final bit = await loadSingle(path);
          bits.add(bit);
        } catch (e) {
          debugPrint('⚠️ Failed to load bit: $path — $e');
        }
      }
      return bits;
    } catch (e) {
      debugPrint('❌ Starter pack load failed: $e');
      return [];
    }
  }

  // Seed Hive DB từ assets (chỉ chạy lần đầu)
  static Future<void> seedDatabaseIfEmpty() async {
    final box = HiveInit.bits;
    if (box.isNotEmpty) return; // Đã có data, không seed lại

    debugPrint('📦 Seeding database from assets...');
    final bits = await loadStarterPack();

    for (final bit in bits) {
      await box.put(bit.id, bit);
    }
    debugPrint('✅ Seeded ${bits.length} bits into Hive');
  }
}
