// Kiểm tra gói nội dung thật trong assets/data + các luật của ContentValidator.
// Chạy trong CI (`flutter test`) → file nội dung sai schema sẽ chặn bản build.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/datasources/asset/asset_bit_loader.dart';
import 'package:microgems/domain/content/content_validator.dart';

Map<String, dynamic> _bit({
  String id = 'snp2.4',
  String status = 'self_checked',
  List<Map<String, dynamic>>? levels,
  String? reviewedBy,
}) =>
    {
      'id': id,
      'bit_type': 'sutta',
      'pitaka': 'sutta',
      'nikaya': 'khuddaka',
      'collection': 'sutta_nipata',
      'category_id': 'foundation_suttas',
      'ref': 'Sn 2.4',
      'name_vi': 'Kinh Hạnh Phúc',
      'name_pali': 'Maṅgala Sutta',
      'image': '',
      'audio_vi': '',
      'qa_status': status,
      if (reviewedBy != null) 'reviewed_by': reviewedBy,
      'intelligence_programs': levels ??
          [
            for (var l = 1; l <= 3; l++)
              {
                'level': l,
                'fact_vi': 'Sự thật $l',
                'fact_pali': 'Pāḷi $l',
                'citation': 'Sn 2.4',
                'citation_full': 'Sutta Nipāta 2.4',
                'qa_status': status,
                if (reviewedBy != null) 'reviewed_by': reviewedBy,
              },
          ],
    };

Set<String> _codes(List<ContentIssue> issues, {bool errorsOnly = true}) =>
    issues.where((i) => !errorsOnly || i.isError).map((i) => i.code).toSet();

void main() {
  group('Gói nội dung assets/data', () {
    final index =
        jsonDecode(File('assets/data/index.json').readAsStringSync())
            as Map<String, dynamic>;
    final paths = (index['bits'] as List).cast<String>();
    final bits = [
      for (final p in paths)
        jsonDecode(File(p).readAsStringSync()) as Map<String, dynamic>,
    ];

    test('index.json có version và trỏ tới file tồn tại', () {
      expect(index['version'], isA<int>());
      for (final p in paths) {
        expect(File(p).existsSync(), isTrue, reason: p);
      }
    });

    test('mọi Bit hợp lệ (không có LỖI)', () {
      final errors =
          ContentValidator.validatePack(bits).where((i) => i.isError).toList();
      expect(errors, isEmpty, reason: errors.join('\n'));
    });

    test('Bit mẫu Mangala có đủ 10 level (D24)', () {
      final mangala = bits.firstWhere((b) => b['id'] == 'snp2.4');
      expect((mangala['intelligence_programs'] as List).length, 10);
    });

    test('nhóm A (Kinh nền tảng) có đủ 10 Bit, mỗi Bit ≥ 3 level', () {
      final groupA =
          bits.where((b) => b['category_id'] == 'foundation_suttas').toList();
      expect(groupA.length, 10);
      for (final b in groupA) {
        expect((b['intelligence_programs'] as List).length,
            greaterThanOrEqualTo(3),
            reason: b['id'] as String);
      }
    });

    test('nhóm D (Khái niệm Pháp học) có đủ 14 Bit dc1–dc14, mỗi Bit ≥ 3 level', () {
      final groupD =
          bits.where((b) => b['category_id'] == 'dhamma_concepts').toList();
      expect(groupD.map((b) => b['id']).toSet(),
          {for (var i = 1; i <= 14; i++) 'dc$i'});
      for (final b in groupD) {
        expect((b['intelligence_programs'] as List).length,
            greaterThanOrEqualTo(3),
            reason: b['id'] as String);
      }
    });

    test('nhóm C (Trung Bộ) có đủ 15 Bit theo mã SuttaCentral, mỗi Bit ≥ 3 level', () {
      final groupC =
          bits.where((b) => b['category_id'] == 'majjhima_nikaya').toList();
      expect(groupC.map((b) => b['id']).toSet(), {
        for (final n in [2, 7, 9, 10, 18, 21, 22, 26, 28, 61, 63, 86, 118, 131, 135])
          'mn$n',
      });
      for (final b in groupC) {
        expect((b['intelligence_programs'] as List).length,
            greaterThanOrEqualTo(3),
            reason: b['id'] as String);
        expect(b['ref'], 'MN ${(b['id'] as String).substring(2)}');
      }
    });

    test('nhóm B (Trường Bộ) có đủ 10 Bit theo mã SuttaCentral, mỗi Bit ≥ 3 level', () {
      final groupB =
          bits.where((b) => b['category_id'] == 'digha_nikaya').toList();
      expect(groupB.map((b) => b['id']).toSet(), {
        for (final n in [1, 2, 11, 13, 15, 16, 22, 26, 27, 31]) 'dn$n',
      });
      for (final b in groupB) {
        expect((b['intelligence_programs'] as List).length,
            greaterThanOrEqualTo(3),
            reason: b['id'] as String);
        expect(b['ref'], 'DN ${(b['id'] as String).substring(2)}');
      }
    });

    test('đủ 49 Bit theo danh mục MVP (D23)', () {
      expect(bits.length, 49);
      expect(bits.map((b) => b['id']).toSet().length, 49);
    });

    test('audio đặt tên đúng quy ước D34 và thuộc một Bit/level có thật', () {
      final pattern = RegExp(r'^(.+)_(name|l(\d+))_(vi|pi)\.mp3$');
      final byId = {for (final b in bits) b['id'] as String: b};
      final files = Directory('assets/audio')
          .listSync()
          .whereType<File>()
          .map((f) => f.uri.pathSegments.last)
          .toList();
      for (final name in files) {
        final m = pattern.firstMatch(name);
        expect(m, isNotNull, reason: 'tên file sai quy ước: $name');
        final bit = byId[m!.group(1)];
        expect(bit, isNotNull, reason: 'không có Bit cho $name');
        expect(File('assets/audio/$name').lengthSync(), greaterThan(1000),
            reason: '$name rỗng');
        if (m.group(3) != null) {
          final levels = (bit!['intelligence_programs'] as List)
              .map((ip) => (ip as Map)['level'])
              .toSet();
          expect(levels, contains(int.parse(m.group(3)!)), reason: name);
        }
      }
    });

    test('id cũ được ánh xạ tới id có trong gói', () {
      final ids = bits.map((b) => b['id']).toSet();
      for (final newId in AssetBitLoader.legacyIds.values) {
        expect(ids, contains(newId));
      }
      for (final oldId in AssetBitLoader.legacyIds.keys) {
        expect(ids, isNot(contains(oldId)));
      }
    });
  });

  group('ContentValidator', () {
    test('Bit chuẩn → không có lỗi', () {
      expect(_codes(ContentValidator.validateBit(_bit())), isEmpty);
    });

    test('"approved" mà không có reviewed_by → LỖI (D26)', () {
      final issues = ContentValidator.validateBit(_bit(status: 'approved'));
      expect(_codes(issues), contains('approved_without_reviewer'));
      expect(
        _codes(ContentValidator.validateBit(
            _bit(status: 'approved', reviewedBy: 'Ven. X'))),
        isEmpty,
      );
    });

    test('level nhảy cóc / trùng → LỖI', () {
      Map<String, dynamic> u(int l) => {
            'level': l,
            'fact_vi': 'x',
            'citation': 'Sn 2.4',
            'qa_status': 'draft',
          };
      expect(
        _codes(ContentValidator.validateBit(_bit(levels: [u(1), u(3)]))),
        contains('level_gap'),
      );
      expect(
        _codes(ContentValidator.validateBit(_bit(levels: [u(1), u(1)]))),
        contains('duplicate_level'),
      );
    });

    test('"disputed" phải có dispute_note', () {
      final b = _bit();
      (b['intelligence_programs'] as List).first['qa_status'] = 'disputed';
      expect(_codes(ContentValidator.validateBit(b)),
          contains('disputed_without_note'));
    });

    test('chữ Pali có dấu rời (chưa NFC) → LỖI', () {
      // "ṃ" viết rời: m + U+0323 (dấu chấm dưới)
      final b = _bit();
      (b['intelligence_programs'] as List).first['fact_pali'] =
          'Evam\u0323 me sutam\u0323';
      expect(_codes(ContentValidator.validateBit(b)), contains('not_nfc'));
    });

    test('ít hơn 3 level → chỉ CẢNH BÁO (D24, không chặn)', () {
      final b = _bit(levels: [
        {
          'level': 1,
          'fact_vi': 'x',
          'fact_pali': 'y',
          'citation': 'Sn 1.1',
          'citation_full': 'Sutta Nipāta 1.1',
          'qa_status': 'draft',
        },
      ]);
      final issues = ContentValidator.validateBit(b);
      expect(_codes(issues), isEmpty);
      expect(_codes(issues, errorsOnly: false), contains('below_core_levels'));
    });

    test('id sai dạng / category lạ → LỖI', () {
      expect(_codes(ContentValidator.validateBit(_bit(id: 'Mangala Sutta'))),
          contains('bad_id'));
      final b = _bit()..['category_id'] = 'khuddaka_sutta_nipata';
      expect(_codes(ContentValidator.validateBit(b)), contains('bad_category'));
    });

    test('readiness: chỉ tính level 1–3 approved khi Bit approved', () {
      final r = ContentValidator.readiness(
          _bit(status: 'approved', reviewedBy: 'Ven. X'));
      expect(r.approvedCoreLevels, 3);
      expect(r.launchReady, isTrue);
      expect(ContentValidator.readiness(_bit()).launchReady, isFalse);
    });
  });
}
