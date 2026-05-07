// lib/presentation/screens/session/session_screen.dart

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/session_provider.dart';
import 'bit_card_widget.dart';
import '../../../core/constants/app_constants.dart';

class SessionScreen extends ConsumerStatefulWidget {
  const SessionScreen({super.key});

  @override
  ConsumerState<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends ConsumerState<SessionScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(
      const Duration(milliseconds: AppConstants.defaultDisplayMs),
      (timer) {
        final state = ref.read(sessionProvider);
        if (state != null && state.isPlaying && !state.isComplete) {
          ref.read(sessionProvider.notifier).advance();
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionProvider);

    if (session == null) return const SizedBox.shrink();

    if (session.isComplete) {
      return _buildCompleteScreen();
    }

    final currentBit = session.currentBit;
    if (currentBit == null) return const SizedBox.shrink();

    return Scaffold(
      body: Stack(
        children: [
          BitCardWidget(
            bit: currentBit,
            currentIpLevel: 1,
            showParentView: false,
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(
              value: (session.currentIndex + 1) / session.queue.length,
              backgroundColor: Colors.transparent,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF5B4A3F)),
              minHeight: 6,
            ),
          ),
          Positioned(
            bottom: 30,
            right: 30,
            child: IconButton(
              icon: const Icon(Icons.home, color: Colors.grey),
              onPressed: () => ref.read(sessionProvider.notifier).reset(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompleteScreen() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🙏', style: TextStyle(fontSize: 64)),
            const SizedBox(height: 24),
            const Text(
              'Buổi học hoàn tất!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () => ref.read(sessionProvider.notifier).reset(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B4A3F),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Quay lại Trang chủ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
