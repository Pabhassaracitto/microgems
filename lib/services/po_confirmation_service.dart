import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../data/datasources/local/hive_init.dart';

/// Lưu cục bộ các dòng `peer_reviewed` mà PO đã đánh dấu "PO xác nhận".
///
/// Vì sao không sửa thẳng `qa_status`: nội dung nằm trong asset chỉ đọc
/// (`assets/data/*.json`) và chỉ HUB được sửa (AGENTS.md §4, D29/D32). Bảng duyệt
/// chỉ ghi nhận ý kiến của PO; HUB nhập danh sách qua
/// `python3 tool/hoi_dong.py po <file>`.
///
/// Khoá của một dòng là `"<bit_id>#<level>"`, ví dụ `peer_reviewed` của
/// `snp2.4` level 1 là `snp2.4#1` — đúng định dạng `hoi_dong.py po` đọc được.
abstract class PoConfirmationStore {
  /// Các khoá đã xác nhận, theo kiểu trả về của box (thứ tự không đảm bảo).
  Iterable<String> get confirmedKeys;

  bool isConfirmed(String key);

  Future<void> setConfirmed(String key, bool value);
}

/// Bản thật: Hive box `po_confirmations` (mở trong [HiveInit]).
///
/// Giá trị lưu là ngày xác nhận dạng ISO (`2026-12-10`) để còn dấu vết về sau.
class HivePoConfirmationStore implements PoConfirmationStore {
  final Box<String> box;

  HivePoConfirmationStore(this.box);

  @override
  Iterable<String> get confirmedKeys => box.keys.cast<String>();

  @override
  bool isConfirmed(String key) => box.containsKey(key);

  @override
  Future<void> setConfirmed(String key, bool value) async {
    if (value) {
      await box.put(key, DateTime.now().toIso8601String().substring(0, 10));
    } else if (box.containsKey(key)) {
      await box.delete(key);
    }
  }
}

/// Bản dùng cho test (và cho trường hợp box chưa mở được).
class InMemoryPoConfirmationStore implements PoConfirmationStore {
  final Map<String, String> _rows = {};

  InMemoryPoConfirmationStore([Map<String, String>? seed]) {
    if (seed != null) _rows.addAll(seed);
  }

  @override
  Iterable<String> get confirmedKeys => _rows.keys;

  @override
  bool isConfirmed(String key) => _rows.containsKey(key);

  @override
  Future<void> setConfirmed(String key, bool value) async {
    if (value) {
      _rows[key] = DateTime.now().toIso8601String().substring(0, 10);
    } else {
      _rows.remove(key);
    }
  }
}

/// Store mặc định của app. Nếu box chưa mở (ví dụ chạy test không khởi tạo Hive)
/// thì rơi về bản trong bộ nhớ để màn duyệt không văng lỗi.
final poConfirmationStoreProvider = Provider<PoConfirmationStore>((ref) {
  if (Hive.isBoxOpen(HiveInit.poConfirmationsBox)) {
    return HivePoConfirmationStore(
      Hive.box<String>(HiveInit.poConfirmationsBox),
    );
  }
  return InMemoryPoConfirmationStore();
});
