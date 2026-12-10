import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

import '../data/datasources/local/hive_init.dart';

/// APP-002-CHU-GIAI-TOGGLE — cài đặt công tắc "Hiện chú giải" (D36 §3).
///
/// Mặc định **TẮT**, lưu bền trong Hive `meta_box` (không thêm package).
/// Buổi học của bé không đọc cài đặt này: `session_screen` / `child_card_view`
/// không import file này và không bao giờ hiện chú giải.
abstract class ChuGiaiStore {
  bool get enabled;

  Future<void> setEnabled(bool value);
}

/// Bản thật: Hive box `meta_box` — khoá `hien_chu_giai`.
class HiveChuGiaiStore implements ChuGiaiStore {
  static const String boxKey = 'hien_chu_giai';

  final Box<dynamic> box;

  HiveChuGiaiStore(this.box);

  @override
  bool get enabled => box.get(boxKey, defaultValue: false) == true;

  @override
  Future<void> setEnabled(bool value) => box.put(boxKey, value);
}

/// Bản dùng cho test (và khi box chưa mở được): giữ trong bộ nhớ.
class InMemoryChuGiaiStore implements ChuGiaiStore {
  bool _enabled;

  InMemoryChuGiaiStore([this._enabled = false]);

  @override
  bool get enabled => _enabled;

  @override
  Future<void> setEnabled(bool value) async {
    _enabled = value;
  }
}

/// Store mặc định của app. Box `meta_box` được mở trong `HiveInit.initialize()`
/// trước `runApp`, nên bản thường là [HiveChuGiaiStore]; nếu chưa mở (test)
/// thì rơi về bản trong bộ nhớ để màn không văng lỗi.
final chuGiaiStoreProvider = Provider<ChuGiaiStore>((ref) {
  if (Hive.isBoxOpen(HiveInit.metaBox)) {
    return HiveChuGiaiStore(Hive.box<dynamic>(HiveInit.metaBox));
  }
  return InMemoryChuGiaiStore();
});

/// Trạng thái công tắc "Hiện chú giải" — UI watch provider này để rebuild.
class ChuGiaiNotifier extends StateNotifier<bool> {
  ChuGiaiNotifier(this._store) : super(_store.enabled);

  final ChuGiaiStore _store;

  Future<void> setEnabled(bool value) async {
    await _store.setEnabled(value);
    state = value;
  }
}

final chuGiaiProvider =
    StateNotifierProvider<ChuGiaiNotifier, bool>((ref) {
  return ChuGiaiNotifier(ref.watch(chuGiaiStoreProvider));
});
