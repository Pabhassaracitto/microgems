bool get isSupported => false;

Future<String> statusJson() async =>
    '{"done":0,"total":0,"bytes":0,"status":"unsupported"}';

Future<String> download(void Function(String json) onProgress) =>
    Future<String>.error(UnsupportedError('Starter pack chỉ hỗ trợ trên web.'));
