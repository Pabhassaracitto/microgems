import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/services/web_offline_pack_service.dart';

void main() {
  test('đọc tiến độ gói offline và định dạng dung lượng thập phân', () {
    final progress = OfflinePackProgress.fromJson(
      '{"done":37,"total":203,"bytes":12400000,"status":"starter-pack-progress"}',
    );

    expect(progress.done, 37);
    expect(progress.total, 203);
    expect(progress.bytes, 12400000);
    expect(progress.status, 'starter-pack-progress');
    expect(progress.isComplete, isFalse);
    expect(progress.formattedBytes, '12,4 MB');
  });

  test('bản không phải web không gọi cầu nối JavaScript', () async {
    const service = WebOfflinePackService();

    expect(service.isSupported, isFalse);
    expect((await service.status()).status, 'unsupported');
  });
}
