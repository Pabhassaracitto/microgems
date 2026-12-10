// APP-002-CHU-GIAI-TOGGLE — ContentValidator với2 trường chú giải (D36 §3).
//
// Luật: có `chu_giai_vi` mà thiếu `chu_giai_nguon` → LỖI; có nguồn mà thiếu
// câu → CẢNH BÁO; đủ2 trường hoặc không có → không lỗi (gói cũ không đổi).

import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/domain/content/content_validator.dart';

Map<String, dynamic> _level(int n, [Map<String, dynamic> extra = const {}]) =>
    {
      'level': n,
      'fact_vi': 'Sự thật $n',
      'fact_pali': 'Pāḷi $n',
      'citation': 'Sn 2.4',
      'citation_full': 'Sutta Nipāta 2.4',
      'qa_status': 'approved',
      'reviewed_by': 'Hội đồng',
      ...extra,
    };

Map<String, dynamic> _bit(List<Map<String, dynamic>> levels) => {
      'id': 'snp2.4',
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
      'qa_status': 'approved',
      'reviewed_by': 'Hội đồng',
      'intelligence_programs': levels,
    };

Set<String> _codes(Iterable<ContentIssue> issues, {bool errorsOnly = true}) =>
    issues.where((i) => !errorsOnly || i.isError).map((i) => i.code).toSet();

void main() {
  group('Chú giải (D36 §3)', () {
    test('có chu_giai_vi mà thiếu chu_giai_nguon → LỖI', () {
      final issues = ContentValidator.validateBit(_bit([
        _level(1, {'chu_giai_vi': 'Câu giải thích ngắn'}),
        _level(2),
        _level(3),
      ]));

      expect(_codes(issues), contains('chu_giai_no_source'));
      expect(_codes(issues, errorsOnly: false),
          isNot(contains('chu_giai_no_text')));
    });

    test('có chu_giai_nguon mà thiếu chu_giai_vi → CẢNH BÁO (không lỗi)', () {
      final issues = ContentValidator.validateBit(_bit([
        _level(1, {'chu_giai_nguon': 'Chú giải, cần dẫn cụ thể'}),
        _level(2),
        _level(3),
      ]));

      expect(_codes(issues, errorsOnly: false), contains('chu_giai_no_text'));
      expect(_codes(issues), isNot(contains('chu_giai_no_source')));
      expect(_codes(issues), isEmpty); // không LỖI nào
    });

    test('đủ2 trường → không lỗi, không cảnh báo chú giải', () {
      final issues = ContentValidator.validateBit(_bit([
        _level(1, {
          'chu_giai_vi': 'Câu giải thích ngắn',
          'chu_giai_nguon': 'Chú giải Sāratthappakāsinī (SN 46.14)',
        }),
        _level(2),
        _level(3),
      ]));

      expect(_codes(issues), isEmpty);
      expect(_codes(issues, errorsOnly: false),
          isNot(contains('chu_giai_no_text')));
    });

    test('không có chú giải (gói nội dung cũ) → không lỗi', () {
      final issues = ContentValidator.validateBit(
          _bit([_level(1), _level(2), _level(3)]));

      expect(_codes(issues), isEmpty);
      expect(_codes(issues, errorsOnly: false),
          isNot(contains('chu_giai_no_text')));
    });

    test('chuỗi toàn khoảng trắng thì coi như không có', () {
      final issues = ContentValidator.validateBit(_bit([
        _level(1, {'chu_giai_vi': '   ', 'chu_giai_nguon': '   '}),
        _level(2),
        _level(3),
      ]));

      expect(_codes(issues), isEmpty);
      expect(_codes(issues, errorsOnly: false),
          isNot(contains('chu_giai_no_text')));
    });
  });
}
