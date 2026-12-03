import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/session_provider.dart';
import '../../widgets/bit_card_widget.dart';
import '../../widgets/parent_ip_panel.dart';
import '../../widgets/session_complete_overlay.dart';
import '../../widgets/viewing_distance_reminder.dart';
import '../../widgets/retirement_prompt.dart';

class SessionScreen extends ConsumerStatefulWidget {
  final String childId;
  final String categoryId;
  final int displaySpeedMs;

  const SessionScreen({
    super.key,
    required this.childId,
    required this.categoryId,
    this.displaySpeedMs = 800,
  });

  @override
  ConsumerState<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends ConsumerState<SessionScreen> {
  @override
  void initState() {
    super.initState();
    // Tự động start session khi vào màn hình
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(sessionProvider.notifier).startSession(
            childId: widget.childId,
            categoryId: widget.categoryId,
            displaySpeedMs: widget.displaySpeedMs,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionProvider);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // 1. Main Display Area
            _buildMainDisplay(session),

            // 2. HUD — Hiển thị khoảng cách và tiến độ
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: const ViewingDistanceReminder(),
            ),

            // 3. Tiến độ buổi học
            Positioned(
              bottom: 120,
              left: 40,
              right: 40,
              child: _buildProgressBar(session),
            ),

            // 4. Overlays
            if (session.status == SessionStatus.completed)
              SessionCompleteOverlay(
                onDismiss: () => Navigator.pop(context),
              ),

            if (session.showRetirementPromptId != null)
              RetirementPromptOverlay(
                childId: widget.childId,
                bitName: session.currentBit?.nameVi ?? '',
                onConfirm: () =>
                    ref.read(sessionProvider.notifier).confirmRetirement(),
                onContinue: () =>
                    ref.read(sessionProvider.notifier).skipRetirement(),
              ),

            if (session.status == SessionStatus.loading)
              const Center(child: CircularProgressIndicator()),

            if (session.status == SessionStatus.error)
              _buildErrorView(session.errorMessage),
          ],
        ),
      ),
    );
  }

  Widget _buildMainDisplay(SessionState session) {
    if (session.currentBit == null) return Container();

    return Column(
      children: [
        Expanded(
          child: BitCardWidget(
            bit: session.currentBit!,
            isFastMode: true, // Chế độ cho bé
          ),
        ),
        // Panel thông tin cho cha mẹ (vùng nhạy cảm)
        ParentIPPanel(bit: session.currentBit!),
      ],
    );
  }

  Widget _buildProgressBar(SessionState session) {
    if (session.queue.isEmpty) return const SizedBox();
    return LinearProgressIndicator(
      value: (session.currentIndex + 1) / session.queue.length,
      backgroundColor: Colors.grey[200],
      valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
      minHeight: 8,
      borderRadius: BorderRadius.circular(4),
    );
  }

  Widget _buildErrorView(String? error) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(error ?? 'Lỗi không xác định'),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('QUAY LẠI'),
          ),
        ],
      ),
    );
  }
}
