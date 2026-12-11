// TEST-002-HIEU-NANG — Đo hiệu năng D27 + 60 FPS (tiêu chí launch #6, #7).
//
// Chạy bằng `flutter drive` trên MÁY THẬT (profile — số tin được):
//
//   flutter drive --profile --no-dds \
//     --dart-define=MICROGEMS_CONTENT_PREVIEW=true \
//     --driver=test_driver/hieu_nang_driver.dart \
//     --target=integration_test/hieu_nang_test.dart
//
// Hoặc trên emulator (CI, debug — chỉ để theo dõi xu hướng, KHÔNG chấm điểm):
//   xem .github/workflows/hieu-nang.yml
//
// Kết quả ghi ra build/hieu_nang/*.json (test_driver/hieu_nang_driver.dart);
// hướng dẫn đọc số + đo cold/warm start: docs/qa/DO_HIEU_NANG.md.
//
// LƯU Ý NỘI DUNG: gói nội dung hiện chưa có Bit `approved` (chờ học giả duyệt)
// nên PHẢI chạy với --dart-define=MICROGEMS_CONTENT_PREVIEW=true thì buổi học /
// phiên ôn mới có thẻ — cùng cờ với CI web-preview. Bản release không bao giờ
// bật cờ này (QAGateService.contentPreview).

import 'dart:async';

import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, debugPrint, kProfileMode, kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:just_audio/just_audio.dart';
import 'package:microgems/data/datasources/asset/asset_bit_loader.dart';
import 'package:microgems/data/datasources/local/hive_init.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/main.dart';
import 'package:microgems/services/asset_catalog.dart';
import 'package:microgems/services/qa_gate_service.dart';

/// Mục học dùng cho đo: "Kinh nền tảng" — 10 Bit, đủ cho một phiên.
const String _mucHoc = 'foundation_suttas';

/// Clip audio đo độ trễ (D27: gọi phát → player báo đang phát ≤ 50 ms).
const String _clipDo = 'assets/audio/snp2.4_name_vi.mp3';

const String _idBe = 'hieu-nang-be';
const String _idHanhGia = 'hieu-nang-hanh-gia';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await HiveInit.initialize();
    await AssetBitLoader.seedDatabaseIfEmpty();
    await AssetCatalog.load();
    await _resetNguoiDung();

    binding.reportData ??= <String, dynamic>{};
    binding.reportData!['thong_tin'] = <String, dynamic>{
      'ma_viec': 'TEST-002-HIEU-NANG',
      'che_do': kReleaseMode
          ? 'release'
          : (kProfileMode ? 'profile' : 'debug'),
      'nen_tang': defaultTargetPlatform.name,
      'gio_do': DateTime.now().toIso8601String(),
      'content_preview': QAGateService.contentPreview,
    };
  });

  // ── Phiên học của bé: để app tự lật hết thẻ một phiên (60 FPS) ──────────
  testWidgets('TEST-002 · phiên học bé — lật đủ thẻ một phiên', (tester) async {
    _yeuCauPreview();

    await _resetNguoiDung();
    await HiveInit.profiles.put(
      _idBe,
      ChildProfileHive(
        id: _idBe,
        name: 'Bé Đo Hiệu Năng',
        createdAt: DateTime.now(),
        learnerType: LearnerType.child,
        activeCategories: const [_mucHoc],
      ),
    );

    // D27 · audio lag: đo trước buổi học (không thuộc phần đo khung hình).
    await _doAudioLag(binding);

    await tester.pumpWidget(const ProviderScope(child: MicroGemApp()));
    await _cho(
      tester,
      () => find.text('Bắt đầu buổi 1').evaluate().isNotEmpty,
      lyDo: 'Dashboard không thấy nút "Bắt đầu buổi 1" '
          '(kiểm tra hồ sơ + thẻ trong $_mucHoc + cờ MICROGEMS_CONTENT_PREVIEW)',
    );

    await _do(
      binding,
      khoa: 'phien_hoc_be',
      action: () async {
        await tester.tap(find.text('Bắt đầu buổi 1'));
        // App tự đổi thẻ theo nhịp Doman — chờ tới lúc buổi học hoàn tất.
        await _cho(
          tester,
          () => find.text('Buổi học đã hoàn thành').evaluate().isNotEmpty,
          toiDa: const Duration(minutes: 3),
          lyDo: 'Phiên học không tới màn "Buổi học đã hoàn thành" trong 3 phút '
              '(xem lại nội dung/preview hoặc số buổi hôm nay)',
        );
      },
    );

    expect(find.text('Buổi học đã hoàn thành'), findsOneWidget);
    _kiemTraCoKhung(binding, 'perf_phien_hoc_be');
  });

  // ── Phiên ôn Hành giả: lật từng thẻ rồi đánh giá đến hết ────────────────
  testWidgets('TEST-002 · phiên ôn Hành giả — lật và đánh giá hết thẻ',
      (tester) async {
    _yeuCauPreview();

    await _resetNguoiDung();
    final hanhGia = ChildProfileHive(
      id: _idHanhGia,
      name: 'Hành giả Đo Hiệu Năng',
      createdAt: DateTime.now(),
      learnerType: LearnerType.layperson,
      activeCategories: const [_mucHoc],
    );
    await HiveInit.profiles.put(hanhGia.id, hanhGia);

    // 10 thẻ ôn đã đến hạn (cũ trước) — thẻ "đã học" phải LẬT mới đánh giá.
    final gio = DateTime.now();
    final bitIds = HiveInit.bits.values
        .where((b) => b.categoryId == _mucHoc)
        .map((b) => b.id)
        .toList();
    expect(bitIds, isNotEmpty, reason: 'gói nội dung không có Bit ở $_mucHoc');
    for (final bitId in bitIds) {
      await HiveInit.reviews.put(
        ReviewCardHive.keyFor(_idHanhGia, bitId),
        ReviewCardHive(
          learnerId: _idHanhGia,
          bitId: bitId,
          currentLevel: 1,
          repetitions: 2,
          ease: 2.5,
          intervalDays: 1,
          dueAt: gio.subtract(const Duration(days: 2)),
          lastReviewedAt: gio.subtract(const Duration(days: 3)),
          createdAt: gio.subtract(const Duration(days: 30)),
        ),
      );
    }

    await tester.pumpWidget(const ProviderScope(child: MicroGemApp()));
    await _cho(
      tester,
      () => find.textContaining('Ôn tập hôm nay').evaluate().isNotEmpty,
      lyDo: 'Dashboard Hành giả không thấy nút "Ôn tập hôm nay (...)"',
    );

    await _do(
      binding,
      khoa: 'phien_on_hanh_gia',
      action: () async {
        await tester.tap(find.textContaining('Ôn tập hôm nay'));
        await _cho(
          tester,
          () => find.text('Lật thẻ').evaluate().isNotEmpty,
          lyDo: 'Màn ôn tập không thấy nút "Lật thẻ"',
        );

        // Mỗi thẻ: Lật (nếu đang mặt trước) → đánh giá "Nhớ" → CHỜ thẻ đổi
        // rồi mới tiếp. Chờ là bắt buộc: `rate()` lưu Hive bất đồng bộ, nếu bấm
        // lần nữa trước khi index++ thì thẻ bị nhảy qua (lật thiếu thẻ).
        // "Nhớ" không đưa thẻ lại vào hàng đợi nên phiên tiến tới cùng.
        for (var lan = 0; lan < 80; lan++) {
          final xong = find.text('Sādhu! Phiên ôn hoàn tất');
          if (xong.evaluate().isNotEmpty) break;

          final nutLat = find.widgetWithText(ElevatedButton, 'Lật thẻ');
          if (nutLat.evaluate().isNotEmpty) {
            await tester.tap(nutLat);
            await tester.pump(const Duration(milliseconds: 100));
            continue;
          }

          final nutDanhGia = find.widgetWithText(OutlinedButton, 'Nhớ');
          if (nutDanhGia.evaluate().isNotEmpty) {
            await tester.tap(nutDanhGia);
            // Trạng thái đổi TẤT CẢ trong một frame: thẻ kế (nút "Lật thẻ")
            // hoặc màn hoàn tất hiện ra — chỉ khi đó mới bấm tiếp.
            await _cho(
              tester,
              () =>
                  find.text('Lật thẻ').evaluate().isNotEmpty ||
                  xong.evaluate().isNotEmpty ||
                  find.widgetWithText(OutlinedButton, 'Nhớ').evaluate().isEmpty,
              toiDa: const Duration(seconds: 15),
              lyDo: 'Thẻ không chuyển sau khi đánh giá "Nhớ" (lan $lan)',
            );
            continue;
          }

          // Chưa có nút nào (đang giữa frame) — chờ frame kế.
          await tester.pump(const Duration(milliseconds: 100));
        }
        expect(
          find.text('Sādhu! Phiên ôn hoàn tất'),
          findsOneWidget,
          reason: 'Phiên ôn chưa hoàn tất sau 80 lượt bấm',
        );
      },
    );

    expect(find.text('Sādhu! Phiên ôn hoàn tất'), findsOneWidget);
    _kiemTraCoKhung(binding, 'perf_phien_on_hanh_gia');
  });
}

// ─── Nghiệp vụ đo ─────────────────────────────────────────────────────────

/// Chạy [action] bên trong `watchPerformance` (bọc NGOÀI — tóm tắt khung hình)
/// và `traceAction` (bọc TRONG — timeline). Thứ tự này bắt buộc: cả hai đều
/// bật/tắt cờ timeline của VM service, để `watchPerformance` ở ngoài thì
/// timeline của `traceAction` vẫn ghi đủ stream `all`.
///
/// An toàn khi công cụ đo lỗi:
/// - lỗi XẢY RA TRƯỚC khi [action] chạy → tự chạy [action] (test không chết);
/// - [action] lỗi → ném lại (test vẫn đỏ đúng lỗi thật);
/// - lỗi XẢY RA SAU khi [action] chạy → ghi vào reportData `*_loi`, bỏ qua.
Future<void> _do(
  IntegrationTestWidgetsFlutterBinding binding, {
  required String khoa,
  required Future<void> Function() action,
}) async {
  await _benngoai(
    (body) => binding.watchPerformance(body, reportKey: 'perf_$khoa'),
    body: () async {
      await _benngoai(
        (body) => binding.traceAction(body, reportKey: 'timeline_$khoa'),
        body: action,
        loiCongCu: (e) => _ghiLoiCongCu(binding, 'timeline_$khoa', e),
      );
    },
    loiCongCu: (e) => _ghiLoiCongCu(binding, 'perf_$khoa', e),
  );
}

Future<void> _benngoai(
  Future<void> Function(Future<void> Function() body) boc, {
  required Future<void> Function() body,
  required void Function(Object loi) loiCongCu,
}) async {
  var daChay = false;
  Object? loiBody;
  try {
    await boc(() async {
      daChay = true;
      try {
        await body();
      } catch (e) {
        loiBody = e;
        rethrow;
      }
    });
  } catch (e) {
    if (!daChay) {
      // Công cụ đo hỏng trước khi chạy action → tự chạy, ghi lỗi đo.
      await body();
      loiCongCu(e);
    } else if (loiBody != null) {
      throw e; // lỗi thật từ thao tác test — làm đỏ test
    } else {
      loiCongCu(e);
    }
  }
}

void _ghiLoiCongCu(
  IntegrationTestWidgetsFlutterBinding binding,
  String khoa,
  Object e,
) {
  binding.reportData ??= <String, dynamic>{};
  binding.reportData!['${khoa}_loi'] = '$e';
  debugPrint('⚠️ $khoa: công cụ đo lỗi (test vẫn tiếp tục) — $e');
}

/// Chờ [ok] đúng — giới hạn thời gian để test không treo vô hạn.
/// Binding integration chạy đồng hồ THẬT nên vừa `pump` (buộc render) vừa
/// để frame thật trôi qua.
Future<void> _cho(
  WidgetTester tester,
  bool Function() ok, {
  Duration toiDa = const Duration(seconds: 60),
  String? lyDo,
}) async {
  final han = DateTime.now().add(toiDa);
  while (!ok()) {
    if (DateTime.now().isAfter(han)) {
      expect(ok(), isTrue, reason: lyDo ?? 'Hết ${toiDa.inSeconds}s chờ điều kiện');
      return;
    }
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// D27 · độ trễ audio: từ lúc GỌI phát tới lúc player BÁO đang phát (≤ 50 ms).
/// Đo được thì ghi số; không đo được (thiết bị/thiếu clip) thì ghi lý do —
/// không làm đỏ test (phiếu: "đo … nếu đo được").
Future<void> _doAudioLag(IntegrationTestWidgetsFlutterBinding binding) async {
  final ketQua = <String, dynamic>{'clip': _clipDo};
  if (!AssetCatalog.has(_clipDo)) {
    ketQua['trang_thai'] = 'không có clip trong gói — không đo được';
  } else {
    final player = AudioPlayer();
    try {
      final sw = Stopwatch()..start();
      await player.setAsset(_clipDo);
      ketQua['thoi_gian_nap_ms'] = sw.elapsedMicroseconds / 1000.0;

      // Đăng ký nghe TRƯỚC khi gọi play để không bỏ lỡ sự kiện "đang phát".
      final dangPhat = player.playerStateStream
          .firstWhere((s) => s.playing)
          .timeout(const Duration(seconds: 5));
      final truocGoi = sw.elapsedMicroseconds;
      unawaited(player.play());
      await dangPhat;
      ketQua['goi_phat_toi_dang_phat_ms'] =
          (sw.elapsedMicroseconds - truocGoi) / 1000.0;
      ketQua['trang_thai'] = 'ok';
    } catch (e) {
      ketQua['trang_thai'] = 'không đo được: $e';
    } finally {
      try {
        await player.dispose();
      } catch (_) {
        // bỏ qua — đã xong phần đo
      }
    }
  }
  binding.reportData ??= <String, dynamic>{};
  binding.reportData!['audio_lag'] = ketQua;
}

/// Bắt buộc có dữ liệu khung hình (đây là sanity check CÔNG CỤ, KHÔNG phải
/// ngưỡng hiệu năng — ngưỡng do Thầy chấm theo docs/qa/DO_HIEU_NANG.md).
void _kiemTraCoKhung(
  IntegrationTestWidgetsFlutterBinding binding,
  String khoa,
) {
  final perf = binding.reportData?[khoa];
  expect(
    perf,
    isNotNull,
    reason: 'Thiếu $khoa — watchPerformance không ghi được dữ liệu; '
        'thử chạy lại với --no-dds (docs/qa/DO_HIEU_NANG.md)',
  );
  final soKhung = (perf as Map)['frame_count'];
  expect(soKhung, isA<int>(), reason: '$khoa thiếu frame_count');
  expect(
    soKhung as int,
    greaterThan(0),
    reason: 'Không ghi nhận được khung hình nào trong $khoa',
  );
}

/// Dọn trạng thái người dùng để chạy lại được trên máy đã có dữ liệu cũ:
/// hồ sơ / tiến độ Doman / lịch sử buổi / thẻ ôn. Giữ nguyên box nội dung.
Future<void> _resetNguoiDung() async {
  await HiveInit.profiles.clear();
  await HiveInit.progress.clear();
  await HiveInit.sessions.clear();
  await HiveInit.reviews.clear();
}

/// Gói nội dung chưa có Bit `approved` → không có cờ preview thì không có thẻ.
void _yeuCauPreview() {
  expect(
    QAGateService.contentPreview,
    isTrue,
    reason: 'Phải chạy với --dart-define=MICROGEMS_CONTENT_PREVIEW=true '
        '(xem đầu file integration_test/hieu_nang_test.dart)',
  );
}
