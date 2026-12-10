// APP-001-REVIEW-PANEL — lưu/đọc lại xác nhận của PO qua Hive.
//
// Nguyên tắc: dữ liệu nội dung (`assets/data/*.json`) không bị sửa. Xác nhận của
// PO chỉ là dấu "x" cục bộ, tách hẳn khỏi Bit, để HUB nhập bằng
// `python3 tool/hoi_dong.py po <tệp>`.

import 'package:hive/hive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/datasources/local/hive_init.dart';
import 'package:microgems/services/po_confirmation_service.dart';

import '../data/hive_test_support.dart';

void main() {
  group('PoConfirmationService — xác nhận cục bộ của PO', () {
    late HiveTestDatabase database;
    late HivePoConfirmationStore store;

    setUp(() async {
      database = HiveTestDatabase();
      await database.open();
      store = HivePoConfirmationStore(HiveInit.poConfirmations);
    });

    tearDown(() async {
      await database.close();
    });

    test('đánh dấu rồi đọc lại được sau khi mở lại box', () async {
      await store.setConfirmed('snp2.4#1', true);
      expect(store.isConfirmed('snp2.4#1'), isTrue);

      // Mở lại box trên cùng thư mục tạm: xác nhận vẫn còn (sống qua lần mở app).
      await HiveInit.poConfirmations.close();
      final reopened = await Hive.openBox<String>(HiveInit.poConfirmationsBox);
      final store2 = HivePoConfirmationStore(reopened);

      expect(store2.isConfirmed('snp2.4#1'), isTrue);
      expect(store2.confirmedKeys, contains('snp2.4#1'));
      // Giá trị là ngày xác nhận (yyyy-MM-dd) để còn dấu vết.
      expect(reopened.get('snp2.4#1'), matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
    });

    test('bỏ đánh dấu thì xoá khỏi box', () async {
      await store.setConfirmed('dc6#2', true);
      await store.setConfirmed('dc6#2', false);

      expect(store.isConfirmed('dc6#2'), isFalse);
      expect(store.confirmedKeys, isEmpty);
    });

    test('bỏ đánh dấu dòng chưa có không tạo dòng rác', () async {
      await store.setConfirmed('an3.65#3', false);
      expect(HiveInit.poConfirmations.length, 0);
    });
  });

  group('InMemoryPoConfirmationStore — dùng khi box chưa mở', () {
    test('hành xử như bản Hive', () async {
      final store = InMemoryPoConfirmationStore(const {'dc1#1': '2026-12-10'});
      expect(store.isConfirmed('dc1#1'), isTrue);

      await store.setConfirmed('dc1#1', false);
      await store.setConfirmed('dc2#1', true);

      expect(store.confirmedKeys, ['dc2#1']);
    });
  });
}
