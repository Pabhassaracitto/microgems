import 'package:flutter/material.dart';

import '../../services/web_offline_pack_service.dart';

/// Nút tải tiếp những tệp media còn thiếu trong starter pack của bản web.
class OfflinePackCard extends StatefulWidget {
  const OfflinePackCard({super.key});

  @override
  State<OfflinePackCard> createState() => _OfflinePackCardState();
}

class _OfflinePackCardState extends State<OfflinePackCard> {
  final WebOfflinePackService _service = const WebOfflinePackService();
  OfflinePackProgress _progress = const OfflinePackProgress(
    done: 0,
    total: 0,
    bytes: 0,
    status: 'idle',
  );
  bool _checking = true;
  bool _downloading = false;
  bool _supported = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    if (!_service.isSupported) {
      if (!mounted) return;
      setState(() {
        _supported = false;
        _checking = false;
      });
      return;
    }

    try {
      final progress = await _service.status();
      if (!mounted) return;
      setState(() {
        _progress = progress;
        _supported = true;
        _checking = false;
        _error = progress.error;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _checking = false;
        _error = 'Chưa đọc được trạng thái offline. Hãy thử lại khi có mạng.';
      });
    }
  }

  Future<void> _download() async {
    if (_downloading || !_supported) return;
    setState(() {
      _downloading = true;
      _error = null;
    });

    try {
      final progress = await _service.download(
        onProgress: (value) {
          if (!mounted) return;
          setState(() => _progress = value);
        },
      );
      if (!mounted) return;
      setState(() {
        _progress = progress;
        _error = null;
      });
    } catch (_) {
      await _refresh();
      if (!mounted) return;
      setState(() => _error = 'Đã tạm dừng. Có thể bấm Tiếp tục khi có mạng.');
    } finally {
      if (mounted) setState(() => _downloading = false);
    }
  }

  String get _buttonLabel {
    if (_downloading) return 'Đang tải';
    if (_progress.isComplete) return 'Đã tải';
    if (_progress.done > 0) return 'Tiếp tục';
    return 'Tải';
  }

  @override
  Widget build(BuildContext context) {
    final progressLabel = _progress.total == 0
        ? 'Gói 49 Bit dùng offline'
        : 'Dùng offline: ${_progress.done}/${_progress.total} tệp · '
            '${_progress.formattedBytes}';

    return Card(
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.brown.withOpacity(0.12)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.cloud_download_outlined, color: Colors.brown),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _checking ? 'Đang kiểm tra gói offline…' : progressLabel,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (!_supported)
                        const Text(
                          'Trình duyệt này chưa hỗ trợ lưu offline.',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      if (_error != null)
                        Text(
                          _error!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.deepOrange,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: _checking ||
                          _downloading ||
                          !_supported ||
                          _progress.isComplete
                      ? null
                      : _download,
                  child: Text(_buttonLabel),
                ),
              ],
            ),
            if (_downloading) ...[
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: _progress.total > 0
                    ? (_progress.done / _progress.total).clamp(0.0, 1.0).toDouble()
                    : null,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
