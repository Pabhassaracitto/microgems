import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

/// Phát audio của thẻ, có nạp trước (AC-37: nạp sẵn 5 clip, độ trễ ≤ 50 ms).
///
/// [prefetchAll] giữ một "cửa sổ" tối đa [maxPreloaded] trình phát đã nạp sẵn
/// file (thẻ hiện tại + các thẻ kế tiếp). Khi tới thẻ, [playAsset] chỉ cần
/// tua về đầu và phát — không phải đọc/giải mã file nữa, nên audio bắt đầu
/// gần như cùng lúc với ảnh. Clip không nằm trong cửa sổ vẫn phát được
/// (nạp ngay lúc đó, chậm hơn một chút).
class AudioService {
  AudioService({this.maxPreloaded = 5});

  final int maxPreloaded;

  final AudioPlayer _fallback = AudioPlayer();
  final Map<String, _Preloaded> _preloaded = {};
  AudioPlayer? _current;
  bool _disposed = false;

  /// Nạp trước các clip trong [paths] (theo thứ tự ưu tiên), giải phóng các
  /// clip không còn cần. Không chờ nạp xong — gọi xong là trả về ngay.
  Future<void> prefetchAll(List<String> paths) async {
    if (_disposed) return;
    final wanted = <String>[];
    for (final p in paths) {
      if (p.isNotEmpty && !wanted.contains(p)) wanted.add(p);
      if (wanted.length >= maxPreloaded) break;
    }
    for (final key in _preloaded.keys.toList()) {
      final entry = _preloaded[key]!;
      if (!wanted.contains(key) && !identical(entry.player, _current)) {
        _preloaded.remove(key);
        entry.player.dispose();
      }
    }
    for (final p in wanted) {
      if (_preloaded.containsKey(p)) continue;
      final player = AudioPlayer();
      final ready = player.setAsset(p).catchError((Object e) {
        debugPrint('Audio prefetch error: $p — $e');
        return null;
      });
      _preloaded[p] = _Preloaded(player, ready);
    }
  }

  /// Phát một file audio trong assets. Trả về độ dài file (nếu đọc được) để
  /// buổi học giữ thẻ sự thật đủ lâu cho bé nghe hết.
  Future<Duration?> playAsset(String path) async {
    if (path.isEmpty || _disposed) return null;
    await _pauseCurrent();
    try {
      final pre = _preloaded[path];
      if (pre != null) {
        final duration = await pre.ready ?? pre.player.duration;
        if (duration != null) {
          await pre.player.seek(Duration.zero);
          _current = pre.player;
          // Không await play(): Future của play() chỉ xong khi audio dừng.
          pre.player.play();
          return duration;
        }
      }
      final duration = await _fallback.setAsset(path);
      _current = _fallback;
      _fallback.play();
      return duration;
    } catch (e) {
      // Không làm hỏng buổi học vì lỗi audio
      debugPrint('Audio play error: $path — $e');
      return null;
    }
  }

  Future<void> _pauseCurrent() async {
    final player = _current;
    if (player == null) return;
    try {
      // pause thay vì stop: giữ clip đã nạp để còn phát lại.
      await player.pause();
    } catch (_) {}
  }

  Future<void> stop() => _pauseCurrent();

  void dispose() {
    _disposed = true;
    _fallback.dispose();
    for (final entry in _preloaded.values) {
      entry.player.dispose();
    }
    _preloaded.clear();
  }
}

class _Preloaded {
  final AudioPlayer player;
  final Future<Duration?> ready;

  _Preloaded(this.player, this.ready);
}
