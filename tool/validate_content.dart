// Kiểm tra gói nội dung trong assets/data (Spec 2.1 — Content Pipeline).
//
//   dart run tool/validate_content.dart             # báo cáo dạng chữ
//   dart run tool/validate_content.dart --markdown  # bảng Markdown (CI Summary)
//
// Thoát với mã 1 nếu có LỖI (cảnh báo không chặn).
import 'dart:convert';
import 'dart:io';

import 'package:microgems/domain/content/content_validator.dart';

void main(List<String> args) {
  final markdown = args.contains('--markdown');
  final indexFile = File('assets/data/index.json');
  if (!indexFile.existsSync()) {
    stderr.writeln('Không tìm thấy assets/data/index.json — chạy ở thư mục gốc dự án.');
    exit(2);
  }

  final index = jsonDecode(indexFile.readAsStringSync()) as Map<String, dynamic>;
  final paths = (index['bits'] as List).cast<String>();
  final bits = <Map<String, dynamic>>[];
  final issues = <ContentIssue>[];

  for (final p in paths) {
    final f = File(p);
    if (!f.existsSync()) {
      issues.add(ContentIssue(IssueLevel.error, p, 'missing_file', 'không tìm thấy file'));
      continue;
    }
    try {
      bits.add(jsonDecode(f.readAsStringSync()) as Map<String, dynamic>);
    } catch (e) {
      issues.add(ContentIssue(IssueLevel.error, p, 'bad_json', '$e'));
    }
  }
  issues.addAll(ContentValidator.validatePack(bits));

  final errors = issues.where((i) => i.isError).toList();
  final warnings = issues.where((i) => !i.isError).toList();
  final ready = bits.map(ContentValidator.readiness).toList();
  final readyCount = ready.where((r) => r.launchReady).length;

  if (markdown) {
    stdout.writeln('## Gói nội dung v${index['version']} — ${bits.length} Bit');
    stdout.writeln();
    stdout.writeln('- Lỗi: **${errors.length}** · Cảnh báo: ${warnings.length}');
    stdout.writeln('- Sẵn sàng launch (Level 1–3 approved, D24): **$readyCount/${bits.length}** · mục tiêu 49 (D23)');
    stdout.writeln();
    stdout.writeln('| Bit | Kinh | Level | Trạng thái QA | L1–3 approved |');
    stdout.writeln('|---|---|---|---|---|');
    for (final r in ready) {
      final st = r.statusCounts.entries.map((e) => '${e.key}×${e.value}').join(', ');
      stdout.writeln('| `${r.bitId}` | ${r.ref} · ${r.nameVi} | ${r.levels} | $st | ${r.approvedCoreLevels}/3 ${r.launchReady ? '✅' : '⏳'} |');
    }
    if (issues.isNotEmpty) {
      stdout.writeln();
      stdout.writeln('### Chi tiết');
      for (final i in issues) {
        stdout.writeln('- ${i.isError ? '❌' : '⚠️'} `${i.bitId}` **${i.code}** — ${i.message}');
      }
    }
  } else {
    stdout.writeln('Gói nội dung v${index['version']}: ${bits.length} Bit, '
        '${errors.length} lỗi, ${warnings.length} cảnh báo, '
        '$readyCount sẵn sàng launch.');
    for (final r in ready) {
      final st = r.statusCounts.entries.map((e) => '${e.key}×${e.value}').join(', ');
      stdout.writeln('  ${r.launchReady ? '✅' : '⏳'} ${r.bitId.padRight(8)} ${r.ref.padRight(9)} '
          '${r.levels} level · $st');
    }
    for (final i in issues) {
      stdout.writeln('  $i');
    }
  }

  exit(errors.isEmpty ? 0 : 1);
}
