import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class RetirementPromptOverlay extends StatelessWidget {
  final String childId;
  final String bitName;
  final VoidCallback onConfirm;
  final VoidCallback onContinue;

  const RetirementPromptOverlay({
    super.key,
    required this.childId,
    required this.bitName,
    required this.onConfirm,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.8),
      padding: const EdgeInsets.all(32),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 16),
              Text(
                'CON ĐÃ THUỘC THẺ NÀY!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Thẻ "$bitName" đã được xem đủ 30 lần. Con có muốn cất thẻ này đi để học thẻ mới không?',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppTheme.textSub),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onContinue,
                      child: const Text('HỌC TIẾP'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onConfirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('CẤT THẺ'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
