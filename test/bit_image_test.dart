// IMG-001-BIT-49 — ảnh cho 49 Bit (Spec §1.2 · task 0.4).
//
// Khoá ba hành vi:
//   1. `IntelligenceRenderer.imagePathFor` — có `image` trong JSON thì dùng,
//      rỗng thì theo quy ước `assets/bits/<id>.webp`.
//   2. Mỗi file trong `assets/bits/` phải khớp một Bit CÓ THẬT trong index.json
//      (không có ảnh mồ côi, không có file rác).
//   3. Mọi ảnh đã có đều đúng chuẩn gói: WebP, vuông, ≤ 200 KB
//      (49 ảnh ≤ 10 MB — ngân sách của HUB cho build web).
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/domain/content/intelligence_renderer.dart';
import 'package:microgems/domain/entities/bit_entity.dart';
import 'package:microgems/presentation/widgets/child_card_view.dart';

BitEntity _bit({String id = 'snp2.4', String image = ''}) => BitEntity(
      id: id,
      bitType: BitType.sutta,
      pitaka: Pitaka.sutta,
      nikaya: 'khuddaka',
      collection: 'sutta_nipata',
      categoryId: 'foundation_suttas',
      ref: 'Sn 2.4',
      nameVi: 'Kinh Hạnh Phúc',
      namePali: 'Maṅgala Sutta',
      imagePath: image,
      audioViPath: '',
      audioPaliPath: '',
      intelligencePrograms: const [],
      qaStatus: QAStatus.selfChecked,
    );

/// Đọc cạnh ảnh từ header WebP (VP8 / VP8L / VP8X).
({int w, int h})? _webpSize(List<int> b) {
  if (b.length < 30) return null;
  String tag(int o) => String.fromCharCodes(b.sublist(o, o + 4));
  if (tag(0) != 'RIFF' || tag(8) != 'WEBP') return null;
  int u16(int o) => b[o] | (b[o + 1] << 8);
  int u24(int o) => b[o] | (b[o + 1] << 8) | (b[o + 2] << 16);
  int u32(int o) =>
      b[o] | (b[o + 1] << 8) | (b[o + 2] << 16) | (b[o + 3] << 24);
  switch (tag(12)) {
    case 'VP8 ':
      return (w: u16(26) & 0x3FFF, h: u16(28) & 0x3FFF);
    case 'VP8L':
      final bits = u32(21);
      return (w: (bits & 0x3FFF) + 1, h: ((bits >> 14) & 0x3FFF) + 1);
    case 'VP8X':
      return (w: u24(24) + 1, h: u24(27) + 1);
  }
  return null;
}

void main() {
  group('IntelligenceRenderer.imagePathFor', () {
    test('JSON có image thì dùng đường dẫn đó', () {
      final bit = _bit(image: 'assets/images/khac.png');
      expect(IntelligenceRenderer.imagePathFor(bit), 'assets/images/khac.png');
    });

    test('JSON để rỗng thì theo quy ước assets/bits/<id>.webp', () {
      final bit = _bit(id: 'snp2.4');
      expect(IntelligenceRenderer.imagePathFor(bit), 'assets/bits/snp2.4.webp');
      expect(IntelligenceRenderer.bitImagePath('sn56.11'),
          'assets/bits/sn56.11.webp');
    });

    test('thẻ sự thật dùng cùng ảnh với thẻ tên của Bit đó', () {
      final bit = _bit(id: 'snp2.4');
      final nameCard = ChildCard(bit: bit, level: 0);
      final levelCard = ChildCard(bit: bit, level: 3);
      expect(IntelligenceRenderer.cardImagePathFor(nameCard),
          'assets/bits/snp2.4.webp');
      expect(IntelligenceRenderer.cardImagePathFor(levelCard),
          IntelligenceRenderer.cardImagePathFor(nameCard));
    });

    testWidgets('có ảnh thì ChildCardView dựng ảnh, không rơi về chữ',
        (tester) async {
      final bit = _bit();
      await tester.pumpWidget(MaterialApp(
        home: ChildCardView(card: ChildCard(bit: bit, level: 0), hasImage: true),
      ));
      final image = tester.widget<Image>(find.byKey(const ValueKey('child-card-image')));
      expect((image.image as AssetImage).assetName, 'assets/bits/snp2.4.webp');
    });
  });

  group('Gói ảnh assets/bits', () {
    final dir = Directory('assets/bits');
    final index = jsonDecode(File('assets/data/index.json').readAsStringSync())
        as Map<String, dynamic>;
    final bitIds = {
      for (final p in (index['bits'] as List).cast<String>())
        p.split('/').last.replaceAll('.json', ''),
    };
    final files = dir.existsSync()
        ? dir
            .listSync()
            .whereType<File>()
            .where((f) => f.path.endsWith('.webp'))
            .toList()
        : <File>[];

    test('không có ảnh mồ côi (mỗi file khớp một Bit có thật)', () {
      for (final f in files) {
        final id = f.uri.pathSegments.last.replaceAll('.webp', '');
        expect(bitIds, contains(id),
            reason: '${f.path} không khớp Bit nào trong index.json');
      }
    });

    test('không còn file giữ chỗ trong assets/bits', () {
      expect(File('assets/bits/123.txt').existsSync(), isFalse);
    });

    test('mỗi ảnh là WebP vuông 1024×1024, ≤ 200 KB', () {
      for (final f in files) {
        final bytes = f.readAsBytesSync();
        expect(bytes.length, lessThanOrEqualTo(200 * 1024),
            reason: '${f.path} quá 200 KB');
        final size = _webpSize(bytes);
        expect(size, isNotNull, reason: '${f.path} không đọc được header WebP');
        expect(size!.w, 1024, reason: '${f.path} không vuông 1024');
        expect(size.h, 1024, reason: '${f.path} không vuông 1024');
      }
    });

    test('tổng dung lượng assets/bits ≤ 10 MB', () {
      final total = files.fold<int>(0, (s, f) => s + f.lengthSync());
      expect(total, lessThanOrEqualTo(10 * 1024 * 1024));
    });
  });
}
