import 'dart:async';
import 'dart:js_interop';

@JS('microgemsStarterPackSupported')
external JSBoolean _supported();

@JS('microgemsStarterPackStatus')
external JSPromise<JSString> _status();

@JS('microgemsStarterPackStart')
external JSPromise<JSString> _start();

@JS('microgemsStarterPackProgress')
external JSString _progress();

bool get isSupported => _supported().toDart;

Future<String> statusJson() async => (await _status().toDart).toDart;

Future<String> download(void Function(String json) onProgress) async {
  var previous = '';
  void emitProgress() {
    try {
      final current = _progress().toDart;
      if (current != previous) {
        previous = current;
        onProgress(current);
      }
    } catch (_) {
      // Tiến độ là best-effort; lỗi cầu nối được trả qua Promise chính.
    }
  }

  emitProgress();
  final timer = Timer.periodic(const Duration(milliseconds: 250), (_) {
    emitProgress();
  });
  try {
    final result = await _start().toDart;
    emitProgress();
    return result.toDart;
  } catch (_) {
    emitProgress();
    rethrow;
  } finally {
    timer.cancel();
  }
}
