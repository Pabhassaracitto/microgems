import 'package:flutter/foundation.dart'
    show LicenseEntryWithLineBreaks, LicenseRegistry;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/local/hive_init.dart';
import 'data/datasources/asset/asset_bit_loader.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';
import 'services/asset_catalog.dart';
import 'services/notification_service.dart';
import 'presentation/widgets/preview_banner.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // APP-004-NGUON-GIAY-PHEP — ghi công phông Noto Sans (OFL 1.1) vào
  // LicenseRegistry để màn "Giấy phép phần mềm" (LicensePage) liệt kê đủ.
  // Callback chạy lười khi người dùng mở trang; văn bản OFL đóng gói sẵn
  // trong assets/fonts/ (flutter.assets).
  LicenseRegistry.addLicense(() async* {
    final ofl = await rootBundle.loadString('assets/fonts/NotoSans-OFL.txt');
    yield LicenseEntryWithLineBreaks(
      const ['SIL Open Font License 1.1', 'Noto Sans'],
      ofl,
    );
  });

  // 1. Khởi tạo Local DB (Hive) — AC-02
  await HiveInit.initialize();

  // 2. Seed data từ assets nếu DB trống — PRD v4.0 Section 5
  await AssetBitLoader.seedDatabaseIfEmpty();

  // 3. Danh mục ảnh/audio có trong gói app (Spec §1.2 — fallback khi chưa có)
  await AssetCatalog.load();

  // 4. Nhắc lịch học (AC-51) — lên lịch lại các ngày tới nếu đang bật.
  //    Không chờ: không làm chậm lúc mở app.
  NotificationService.refresh();

  runApp(
    const ProviderScope(
      child: MicroGemApp(),
    ),
  );
}

class MicroGemApp extends StatelessWidget {
  const MicroGemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MicroGem',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const DashboardScreen(),
      builder: (context, child) =>
          PreviewBanner(child: child ?? const SizedBox.shrink()),
    );
  }
}
