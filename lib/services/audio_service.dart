import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> prefetchAll(List<String> paths) async {
    // Implement prefetch logic if needed — AC-37
  }

  /// Phát một file audio trong assets. Trả về độ dài file (nếu đọc được) để
  /// buổi học giữ thẻ sự thật đủ lâu cho bé nghe hết.
  Future<Duration?> playAsset(String path) async {
    try {
      if (path.isEmpty) return null;
      final duration = await _player.setAsset(path);
      // Không await play(): Future của play() chỉ xong khi audio dừng,
      // await sẽ làm treo luồng hiển thị thẻ.
      _player.play();
      return duration;
    } catch (e) {
      // Không làm hỏng buổi học vì lỗi audio
      debugPrint('Audio play error: $path — $e');
      return null;
    }
  }

  Future<void> stop() async {
    try {
      await _player.stop();
    } catch (_) {}
  }

  void dispose() {
    _player.dispose();
  }
}
