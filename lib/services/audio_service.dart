import 'package:just_audio/just_audio.dart';
import '../core/constants/app_constants.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();

  Future<void> prefetchAll(List<String> paths) async {
    // Implement prefetch logic if needed — AC-37
    // For now simple play
  }

  Future<void> playAsset(String path) async {
    try {
      if (path.isEmpty) return;
      await _player.setAsset(path);
      // Không await play(): Future của play() chỉ xong khi audio dừng,
      // await sẽ làm treo luồng hiển thị thẻ.
      _player.play();
    } catch (e) {
      // Log error but don't crash the session
      print('Audio play error: $path — $e');
    }
  }

  void dispose() {
    _player.dispose();
  }
}
