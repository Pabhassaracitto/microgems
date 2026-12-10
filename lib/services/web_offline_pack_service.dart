import 'dart:convert';

import 'web_offline_pack_service_stub.dart'
    if (dart.library.js_interop) 'web_offline_pack_service_web.dart' as platform;

/// Tiến độ các tệp media đã được lưu trong Cache Storage của bản web hiện tại.
class OfflinePackProgress {
  final int done;
  final int total;
  final int bytes;
  final String status;
  final String? error;

  const OfflinePackProgress({
    required this.done,
    required this.total,
    required this.bytes,
    required this.status,
    this.error,
  });

  factory OfflinePackProgress.fromJson(String json) {
    try {
      final value = jsonDecode(json);
      if (value is Map) {
        int readInt(String key) => (value[key] as num?)?.toInt() ?? 0;
        return OfflinePackProgress(
          done: readInt('done'),
          total: readInt('total'),
          bytes: readInt('bytes'),
          status: value['status'] as String? ?? 'idle',
          error: value['error'] as String?,
        );
      }
    } on FormatException {
      // Giữ trạng thái rỗng nếu cầu nối chưa có dữ liệu.
    } on TypeError {
      // Manifest/bridge cũ hoặc không hợp lệ không được làm hỏng Dashboard.
    }
    return const OfflinePackProgress(
      done: 0,
      total: 0,
      bytes: 0,
      status: 'idle',
    );
  }

  bool get isComplete => total > 0 && done >= total;

  String get formattedBytes {
    if (bytes >= 1000000) {
      return '${(bytes / 1000000).toStringAsFixed(1).replaceAll('.', ',')} MB';
    }
    if (bytes >= 1000) {
      return '${(bytes / 1000).toStringAsFixed(1).replaceAll('.', ',')} KB';
    }
    return '$bytes B';
  }
}

/// API chung; bản Android dùng stub nên không phụ thuộc dart:js_interop.
class WebOfflinePackService {
  const WebOfflinePackService();

  bool get isSupported => platform.isSupported;

  Future<OfflinePackProgress> status() async =>
      OfflinePackProgress.fromJson(await platform.statusJson());

  Future<OfflinePackProgress> download({
    required void Function(OfflinePackProgress progress) onProgress,
  }) async {
    final result = await platform.download((json) {
      onProgress(OfflinePackProgress.fromJson(json));
    });
    return OfflinePackProgress.fromJson(result);
  }
}
