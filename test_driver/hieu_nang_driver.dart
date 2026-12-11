// TEST-002-HIEU-NANG — driver ghi kết quả đo hiệu năng ra build/hieu_nang/*.json.
//
// Dùng với:
//   flutter drive --profile --no-dds \
//     --dart-define=MICROGEMS_CONTENT_PREVIEW=true \
//     --driver=test_driver/hieu_nang_driver.dart \
//     --target=integration_test/hieu_nang_test.dart
//
// Sau khi test xanh, driver nhận reportData từ thiết bị và ghi:
//   build/hieu_nang/hieu_nang.json         — file tổng (metadata + tóm tắt)
//   build/hieu_nang/perf_*.json            — tóm tắt khung hình từng phiên
//   build/hieu_nang/timeline_*.json        — timeline thô (traceAction)
//   build/hieu_nang/audio_lag.json         — độ trễ audio (nếu đo được)
//   build/hieu_nang/thong_tin.json         — metadata phiên đo
// Số đọc thế nào + ngưỡng đạt: docs/qa/DO_HIEU_NANG.md.
// ignore_for_file: avoid_print — script CLI, in thông báo là giao diện.

import 'dart:convert';
import 'dart:io';

import 'package:integration_test/integration_test_driver.dart';

const String _thuMuc = 'build/hieu_nang';
const JsonEncoder _dep = JsonEncoder.withIndent('  ');

Future<void> main() => integrationDriver(
      // Phiên học (~1 phút) + phiên ôn (~1 phút) + đo audio + dự phòng;
      // mặc định 20 phút nên nới nhẹ cho máy chậm.
      timeout: const Duration(minutes: 30),
      // Vẫn ghi JSON khi test đỏ — cần số để điều tra.
      writeResponseOnFailure: true,
      responseDataCallback: _ghiKetQua,
    );

Future<void> _ghiKetQua(Map<String, dynamic>? duLieu) async {
  final thuMuc = Directory(_thuMuc);
  await thuMuc.create(recursive: true);

  if (duLieu == null) {
    await File('$_thuMuc/hieu_nang.json')
        .writeAsString(_dep.convert(<String, dynamic>{
      'ma_viec': 'TEST-002-HIEU-NANG',
      'loi': 'thiết bị không trả dữ liệu (reportData = null)',
    }));
    print('hieu_nang: không có dữ liệu từ thiết bị → $_thuMuc/hieu_nang.json');
    return;
  }

  final tomTat = <String, dynamic>{};
  final gom = <String, dynamic>{};

  for (final khoa in duLieu.keys) {
    final giaTri = duLieu[khoa];
    if (khoa.startsWith('timeline_')) {
      // Timeline "all" có thể rất lớn → ghi compact, chỉ dò chiếu trong file tổng.
      await File('$_thuMuc/$khoa.json').writeAsString(jsonEncode(giaTri));
      gom[khoa] = 'xem $khoa.json';
      continue;
    }
    await File('$_thuMuc/$khoa.json').writeAsString(_dep.convert(giaTri));
    if (khoa.startsWith('perf_') && giaTri is Map) {
      tomTat[khoa.substring('perf_'.length)] = _tongHopKhungHinh(giaTri);
    }
    gom[khoa] = giaTri;
  }

  await File('$_thuMuc/hieu_nang.json').writeAsString(_dep.convert(
    <String, dynamic>{
      'ma_viec': 'TEST-002-HIEU-NANG',
      'thoi_gian_ghi': DateTime.now().toIso8601String(),
      'tom_tat_khung_hinh': tomTat,
      'du_lieu': gom,
    },
  ));

  print('hieu_nang: đã ghi $_thuMuc/*.json '
      '(${tomTat.length} bản tóm tắt khung hình)');
}

/// Tóm tắt FrameTiming theo đúng những gì D27 cần đọc:
/// build/raster trung bình · p90 · p99 · số khung > 16 ms.
///
/// Khung gộp = khung mà build HOẶC raster vượt 16 000 µs (hai danh sách
/// `frame_build_times` / `frame_rasterizer_times` xếp cùng thứ tự FrameTiming).
Map<String, dynamic> _tongHopKhungHinh(Map<dynamic, dynamic> raw) {
  List<num> danhSach(String khoa) =>
      (raw[khoa] as List?)?.cast<num>() ?? const <num>[];

  final build = danhSach('frame_build_times');
  final raster = danhSach('frame_rasterizer_times');
  final n = build.length < raster.length ? build.length : raster.length;
  var vuot16 = 0;
  for (var i = 0; i < n; i++) {
    if (build[i] > 16000 || raster[i] > 16000) vuot16++;
  }

  return <String, dynamic>{
    'so_khung': raw['frame_count'],
    'build_tb_ms': raw['average_frame_build_time_millis'],
    'build_p90_ms': raw['90th_percentile_frame_build_time_millis'],
    'build_p99_ms': raw['99th_percentile_frame_build_time_millis'],
    'build_xau_nhat_ms': raw['worst_frame_build_time_millis'],
    'raster_tb_ms': raw['average_frame_rasterizer_time_millis'],
    'raster_p90_ms': raw['90th_percentile_frame_rasterizer_time_millis'],
    'raster_p99_ms': raw['99th_percentile_frame_rasterizer_time_millis'],
    'raster_xau_nhat_ms': raw['worst_frame_rasterizer_time_millis'],
    'khung_build_gt_16ms': raw['missed_frame_build_budget_count'],
    'khung_raster_gt_16ms': raw['missed_frame_rasterizer_budget_count'],
    'khung_gt_16ms': vuot16,
    'gc_moi_tre': raw['new_gen_gc_count'],
    'gc_gia_cu': raw['old_gen_gc_count'],
  };
}
