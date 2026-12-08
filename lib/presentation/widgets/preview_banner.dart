import 'package:flutter/material.dart';
import '../../services/qa_gate_service.dart';

/// Băng cảnh báo luôn hiện ở đầu màn hình khi app chạy ở chế độ xem trước
/// nội dung (D26), ví dụ bản web công khai trên GitHub Pages.
///
/// Bản release không bao giờ bật chế độ này ([QAGateService.contentPreview]).
class PreviewBanner extends StatelessWidget {
  final Widget child;

  const PreviewBanner({super.key, required this.child});

  static const message =
      'BẢN THỬ NGHIỆM — nội dung chưa được kiểm duyệt; '
      'tiếng Việt là diễn ý, chưa dùng làm nguồn trích dẫn';

  @override
  Widget build(BuildContext context) {
    if (!QAGateService.contentPreview) return child;
    return Column(
      children: [
        Material(
          color: Colors.orange.shade100,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Text(
                message,
                key: const Key('preview-banner'),
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: Colors.orange.shade900),
              ),
            ),
          ),
        ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: true,
            child: child,
          ),
        ),
      ],
    );
  }
}
