// lib/presentation/providers/session_provider.dart

import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/bit_model.dart';
import '../../core/constants/app_constants.dart';

class SessionState {
  final List<BitModel> queue;
  final int currentIndex;
  final bool isPlaying;
  final bool isComplete;
  final String childId;
  final DateTime startTime;

  const SessionState({
    required this.queue,
    this.currentIndex = 0,
    this.isPlaying = false,
    this.isComplete = false,
    required this.childId,
    required this.startTime,
  });

  BitModel? get currentBit =>
      currentIndex < queue.length ? queue[currentIndex] : null;

  SessionState copyWith({
    int? currentIndex,
    bool? isPlaying,
    bool? isComplete,
  }) {
    return SessionState(
      queue: queue,
      currentIndex: currentIndex ?? this.currentIndex,
      isPlaying: isPlaying ?? this.isPlaying,
      isComplete: isComplete ?? this.isComplete,
      childId: childId,
      startTime: startTime,
    );
  }
}

class SessionNotifier extends StateNotifier<SessionState?> {
  SessionNotifier() : super(null);

  void startSession({
    required List<BitModel> bits,
    required String childId,
  }) {
    // 1. Filter approved bits
    final approved = bits.where((b) => b.qaStatus == QAStatus.approved || b.qaStatus == QAStatus.peerReviewed).toList();
    
    // 2. Doman Shuffle
    final shuffled = _domainShuffle(approved.isEmpty ? bits : approved, childId);

    // 3. Cap at max cards
    final capped = shuffled.take(AppConstants.maxSessionCards).toList();

    state = SessionState(
      queue: capped,
      childId: childId,
      startTime: DateTime.now(),
      isPlaying: true,
    );
  }

  List<BitModel> _domainShuffle(List<BitModel> bits, String childId) {
    final today = DateTime.now();
    final seed = today.day * 1000 + today.month * 100 + childId.length;
    final random = Random(seed);
    
    final shuffled = List<BitModel>.from(bits);
    for (int i = shuffled.length - 1; i > 0; i--) {
      final j = random.nextInt(i + 1);
      final temp = shuffled[i];
      shuffled[i] = shuffled[j];
      shuffled[j] = temp;
    }
    return shuffled;
  }

  void advance() {
    if (state == null || state!.isComplete) return;

    if (state!.currentIndex >= state!.queue.length - 1) {
      state = state!.copyWith(isComplete: true, isPlaying: false);
    } else {
      state = state!.copyWith(currentIndex: state!.currentIndex + 1);
    }
  }

  void pause() => state = state?.copyWith(isPlaying: false);
  void resume() => state = state?.copyWith(isPlaying: true);
  void reset() => state = null;
}

final sessionProvider = StateNotifierProvider<SessionNotifier, SessionState?>(
  (ref) => SessionNotifier(),
);
