// APP-002-CHU-GIAI-TOGGLE — model2 trường chú giải (D36 §3).
//
// Kiểm: (1) `fromJson` có / không có trường; (2) Hive cũ (adapter 8 field)
// đọc ra `''` — không vỡ; (3) ghi/đọc qua Hive box giữ nguyên giá trị;
// (4) công tắc "Hiện chú giải" lưu bền trong `meta_box`, mặc định tắt.

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:microgems/data/datasources/local/hive_init.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/services/chu_giai_settings.dart';

import 'hive_test_support.dart';

/// BinaryReader giả cho **frame Hive cũ**: trả lời `readByte()` / `read()`
/// theo hàng đợi, các method khác ném lỗi. Adapter đọc hết8 field của bản
/// trước D36 rồi dừng — không được đụng tới field 8/9.
class _OldUnitReader implements BinaryReader {
  _OldUnitReader(this._values);

  final List<Object?> _values;
  int _i = 0;

  @override
  int readByte() => _values[_i++] as int;

  @override
  dynamic read([int? typeId]) => _values[_i++];

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

void main() {
  group('IntelligenceUnitHive.fromJson', () {
    test('có trường chu_giai_vi / chu_giai_nguon thì đọc được', () {
      final unit = IntelligenceUnitHive.fromJson({
        'level': 1,
        'fact_vi': 'Sự thật 1',
        'citation': 'Sn 2.4',
        'chu_giai_vi': 'Câu giải thích ngắn',
        'chu_giai_nguon': 'Chú giải Sāratthappakāsinī (SN 46.14)',
      });

      expect(unit.chuGiaiVi, 'Câu giải thích ngắn');
      expect(unit.chuGiaiNguon, 'Chú giải Sāratthappakāsinī (SN 46.14)');
    });

    test('không có2 trường (gói nội dung cũ) → đọc ra ""', () {
      final unit = IntelligenceUnitHive.fromJson({
        'level': 1,
        'fact_vi': 'Sự thật 1',
        'citation': 'Sn 2.4',
      });

      expect(unit.chuGiaiVi, '');
      expect(unit.chuGiaiNguon, '');
    });
  });

  group('Adapter Hive — dữ liệu cũ không vỡ', () {
    test('frame cũ8 field (trước D36) đọc ra ""', () {
      final reader = _OldUnitReader([
        8, // numOfFields — bản trước APP-002
        0, 1, // level
        1, 'Sự thật 1', // fact_vi
        2, null, // fact_pali
        3, 'Sn 2.4', // citation
        4, 'Sutta Nipāta 2.4', // citation_full
        5, QAStatus.approved, // qa_status
        6, null, // reviewed_by
        7, null, // dispute_note
      ]);

      final unit = IntelligenceUnitHiveAdapter().read(reader);

      expect(unit.level, 1);
      expect(unit.factVi, 'Sự thật 1');
      expect(unit.citation, 'Sn 2.4');
      expect(unit.chuGiaiVi, '');
      expect(unit.chuGiaiNguon, '');
    });

    test('ghi qua Hive box rồi đọc lại giữ nguyên chú giải', () async {
      final db = HiveTestDatabase();
      await db.open();
      addTearDown(db.close);

      await HiveInit.bits.put(
        'dc1',
        makeBitHiveModel(
          id: 'dc1',
          chuGiaiVi: 'Câu chú giải thử.',
          chuGiaiNguon: 'Chú giải Sāratthappakāsinī (SN 46.14)',
        ),
      );
      await HiveInit.bits.put('dc2', makeBitHiveModel(id: 'dc2'));

      final withChuGiai = HiveInit.bits.get('dc1')!;
      expect(withChuGiai.intelligencePrograms.first.chuGiaiVi,
          'Câu chú giải thử.');
      expect(withChuGiai.intelligencePrograms.first.chuGiaiNguon,
          'Chú giải Sāratthappakāsinī (SN 46.14)');

      final without = HiveInit.bits.get('dc2')!;
      expect(without.intelligencePrograms.first.chuGiaiVi, '');
      expect(without.intelligencePrograms.first.chuGiaiNguon, '');
    });
  });

  group('Công tắc "Hiện chú giải" (meta_box)', () {
    test('mặc định tắt; bật thì lưu bền (đọc lại được)', () async {
      final db = HiveTestDatabase();
      await db.open();
      addTearDown(db.close);

      expect(HiveChuGiaiStore(HiveInit.meta).enabled, isFalse);

      await HiveChuGiaiStore(HiveInit.meta).setEnabled(true);
      expect(HiveChuGiaiStore(HiveInit.meta).enabled, isTrue);

      await HiveChuGiaiStore(HiveInit.meta).setEnabled(false);
      expect(HiveChuGiaiStore(HiveInit.meta).enabled, isFalse);
    });
  });
}
