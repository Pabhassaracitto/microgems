import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Danh mục asset đóng gói trong app (đọc từ AssetManifest một lần lúc khởi động).
///
/// Dùng để biết ảnh / audio của một thẻ đã có hay chưa, trước khi hiển thị:
/// - chưa có ảnh  → hiện tên thẻ chữ lớn thay ảnh;
/// - chưa có audio → hiện chữ sự thật để cha mẹ đọc to cho bé.
/// Nhờ vậy app chạy đúng cả khi bộ ảnh/audio (task 0.4, D25) chưa hoàn tất.
class AssetCatalog {
  AssetCatalog._();

  static Set<String>? _assets;

  static Future<void> load() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      _assets = manifest.listAssets().toSet();
    } catch (e) {
      debugPrint('AssetCatalog: không đọc được AssetManifest — $e');
      _assets = null;
    }
  }

  static bool has(String path) =>
      path.isNotEmpty && (_assets?.contains(path) ?? false);

  @visibleForTesting
  static void debugSetAssets(Set<String>? assets) => _assets = assets;
}
