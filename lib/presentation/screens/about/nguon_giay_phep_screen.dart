import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

/// Màn **"Nguồn & giấy phép"** (APP-004-NGUON-GIAY-PHEP — D37).
///
/// Chữ dẫn theo đúng file `NOTICE` ở gốc repo — không thêm khẳng định pháp
/// lý mới. App chạy offline: địa chỉ chỉ hiển thị dạng chữ thường, **không**
/// mở link ra ngoài.
class NguonGiayPhepScreen extends StatelessWidget {
  const NguonGiayPhepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWarm,
      appBar: AppBar(
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        title: const Text('Nguồn & giấy phép'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MicroGems ghi công các nguồn dùng trong ứng dụng:',
              style: TextStyle(fontSize: 15, color: AppTheme.textSub),
            ),
            const SizedBox(height: 14),

            // 1. Kinh văn Pali — CST © VRI, tipitaka.org.
            const _SourceCard(
              icon: Icons.menu_book_outlined,
              title: 'Kinh văn Pali',
              body:
                  'Chaṭṭha Saṅgāyana Tipiṭaka (CST) © Vipassana Research '
                  'Institute — tipitaka.org. Dùng cho mục đích học tập phi '
                  'thương mại.',
            ),

            // 2. Số hiệu kinh — SuttaCentral, CC0.
            const _SourceCard(
              icon: Icons.tag_outlined,
              title: 'Số hiệu kinh',
              body:
                  'Số hiệu kinh theo SuttaCentral — suttacentral.net. Dữ '
                  'liệu số hiệu dùng chung theo giấy phép CC0.',
            ),

            // 3. Tên kinh tiếng Việt — HT. Thích Minh Châu.
            const _SourceCard(
              icon: Icons.translate_outlined,
              title: 'Tên kinh tiếng Việt',
              body:
                  'Tên kinh tiếng Việt theo bản dịch của HT. Thích Minh '
                  'Châu. Phần tiếng Việt trên thẻ là diễn ý của dự án; '
                  'thẻ AN 8.39 trích nguyên văn bản dịch của Ngài, thẻ '
                  'AN 3.65 dựa theo bản dịch của Ngài, sửa theo Pali; '
                  'cả hai có ghi nguồn ở phần chú giải.',
            ),

            // 4. Ảnh & giọng đọc — Arena.ai.
            const _SourceCard(
              icon: Icons.record_voice_over_outlined,
              title: 'Ảnh và giọng đọc',
              body:
                  'Ảnh minh họa và giọng đọc được tạo bằng công cụ AI trên '
                  'Arena.ai.',
            ),

            // 5. Phông chữ — Noto Sans, OFL 1.1.
            const _SourceCard(
              icon: Icons.font_download_outlined,
              title: 'Phông chữ',
              body: 'Phông Noto Sans theo SIL Open Font License 1.1.',
            ),

            // 6. MicroGems — PolyForm NC + CC BY-NC-SA 4.0 (D37).
            const _SourceCard(
              icon: Icons.favorite_outline,
              title: 'MicroGems',
              body:
                  'Mã nguồn MicroGems theo PolyForm Noncommercial 1.0.0; '
                  'nội dung theo CC BY-NC-SA 4.0. Kho mã: '
                  'github.com/Pabhassaracitto/microgems. Phi thương mại. Khi '
                  'chia sẻ, xin ghi nguồn MicroGems.',
            ),

            const SizedBox(height: 10),

            // Ghi nhận license package (LicenseRegistry) — Flutter tự liệt
            // kê, gồm cả Noto OFL đăng ký ở lib/main.dart.
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                key: const Key('giay-phep-phan-mem-button'),
                onPressed: () => showLicensePage(context: context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: const Icon(Icons.description_outlined),
                label: const Text(
                  'Giấy phép phần mềm',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Nút trên liệt kê giấy phép của các package Flutter mà app đang '
              'dùng.',
              style: TextStyle(fontSize: 13, color: AppTheme.textSub),
            ),
          ],
        ),
      ),
    );
  }
}

/// Một nhóm nguồn: tiêu đề + chữ to dễ đọc, không mở link.
class _SourceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _SourceCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primary.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.primary, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textMain,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: const TextStyle(
              fontSize: 15.5,
              height: 1.5,
              color: AppTheme.textMain,
            ),
          ),
        ],
      ),
    );
  }
}
