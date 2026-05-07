import 'package:flutter/material.dart';

class SessionCompleteOverlay extends StatelessWidget {
  final VoidCallback onDismiss;

  const SessionCompleteOverlay({super.key, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withOpacity(0.9),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 16),
            const Text('TUYỆT VỜI!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const Text('Buổi học đã hoàn thành'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: onDismiss,
              child: const Text('QUAY LẠI'),
            ),
          ],
        ),
      ),
    );
  }
}
