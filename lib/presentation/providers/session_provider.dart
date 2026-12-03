import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/bit_entity.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/usecases/start_session_usecase.dart';
import '../../services/audio_service.dart';
import '../../core/constants/app_constants.dart';
import 'bit_provider.dart';

enum SessionStatus { idle, loading, active, paused, completed, error }

class SessionState {
  final String childId;
  final String categoryId;
  final SessionStatus status;
  final List<BitEntity> queue;
  final int currentIndex;
  final int sessionIndex;
  final String? errorMessage;
  final bool isAudioPlaying;
  final String? showRetirementPromptId; // ID của bit cần hỏi cất thẻ
  final int displaySpeedMs; // Tốc độ hiển thị theo hồ sơ bé (500-2000ms)
  final DateTime? sessionStartTime; // Thời điểm bắt đầu buổi học thật

  SessionState({
    this.childId = '',
    this.categoryId = '',
    this.status = SessionStatus.idle,
    this.queue = const [],
    this.currentIndex = 0,
    this.sessionIndex = 0,
    this.errorMessage,
    this.isAudioPlaying = false,
    this.showRetirementPromptId,
    this.displaySpeedMs = AppConstants.defaultDisplayMs,
    this.sessionStartTime,
  });

  BitEntity? get currentBit =>
      currentIndex < queue.length ? queue[currentIndex] : null;

  SessionState copyWith({
    String? childId,
    String? categoryId,
    SessionStatus? status,
    List<BitEntity>? queue,
    int? currentIndex,
    int? sessionIndex,
    String? errorMessage,
    bool? isAudioPlaying,
    String? showRetirementPromptId,
    bool clearRetirementPrompt = false,
    int? displaySpeedMs,
    DateTime? sessionStartTime,
  }) {
    return SessionState(
      childId: childId ?? this.childId,
      categoryId: categoryId ?? this.categoryId,
      status: status ?? this.status,
      queue: queue ?? this.queue,
      currentIndex: currentIndex ?? this.currentIndex,
      sessionIndex: sessionIndex ?? this.sessionIndex,
      errorMessage: errorMessage ?? this.errorMessage,
      isAudioPlaying: isAudioPlaying ?? this.isAudioPlaying,
      showRetirementPromptId: clearRetirementPrompt
          ? null
          : (showRetirementPromptId ?? this.showRetirementPromptId),
      displaySpeedMs: displaySpeedMs ?? this.displaySpeedMs,
      sessionStartTime: sessionStartTime ?? this.sessionStartTime,
    );
  }
}

class SessionNotifier extends StateNotifier<SessionState> {
  final Ref _ref;
  final AudioService _audio = AudioService();
  Timer? _timer;

  SessionNotifier(this._ref) : super(SessionState());

  Future<void> startSession({
    required String childId,
    required String categoryId,
    int displaySpeedMs = AppConstants.defaultDisplayMs,
  }) async {
    // Reset hoàn toàn state của buổi trước (tránh hiện lại overlay "hoàn thành")
    _timer?.cancel();
    state = SessionState(
      status: SessionStatus.loading,
      childId: childId,
      categoryId: categoryId,
      displaySpeedMs: displaySpeedMs.clamp(
        AppConstants.minDisplayMs,
        AppConstants.maxDisplayMs,
      ),
      sessionStartTime: DateTime.now(),
    );

    final useCase = StartSessionUseCase(
      _ref.read(bitRepositoryProvider),
      _ref.read(sessionRepositoryProvider),
    );

    final result = await useCase.execute(
      childId: childId,
      categoryId: categoryId,
    );

    if (result.success) {
      state = state.copyWith(
        status: SessionStatus.active,
        queue: result.queue,
        currentIndex: 0,
        sessionIndex: result.sessionIndex,
      );
      _startPlaybackLoop();
    } else {
      state = state.copyWith(
        status: SessionStatus.error,
        errorMessage: result.failureReason,
      );
    }
  }

  void _startPlaybackLoop() {
    _timer?.cancel();
    _playCurrentBit();

    _timer = Timer.periodic(
      Duration(milliseconds: state.displaySpeedMs),
      (timer) {
        if (state.status != SessionStatus.active) {
          timer.cancel();
          return;
        }
        _nextBit();
      },
    );
  }

  void _nextBit() async {
    final bit = state.currentBit!;

    // Record view in DB — AC-14
    await _ref.read(bitRepositoryProvider).recordView(
          childId: state.childId,
          bitId: bit.id,
        );

    // Kiểm tra xem có cần hỏi cất thẻ không (AC-14: sau 30 lần xem)
    final progress = await _ref.read(bitRepositoryProvider).getProgress(
          childId: state.childId,
          bitId: bit.id,
        );

    if (progress != null && progress.needsRetirementPrompt) {
      pause();
      state = state.copyWith(showRetirementPromptId: bit.id);
      return; // Dừng lại chờ phụ huynh trả lời
    }

    _proceedToNext();
  }

  void _proceedToNext() {
    if (state.currentIndex < state.queue.length - 1) {
      state = state.copyWith(
        currentIndex: state.currentIndex + 1,
        clearRetirementPrompt: true,
      );
      _playCurrentBit();
    } else {
      _completeSession();
    }
  }

  void confirmRetirement() async {
    if (state.showRetirementPromptId == null) return;

    await _ref.read(bitRepositoryProvider).retireBit(
          childId: state.childId,
          bitId: state.showRetirementPromptId!,
        );

    _proceedToNext();
    resume();
  }

  void skipRetirement() {
    _proceedToNext();
    resume();
  }

  Future<void> _playCurrentBit() async {
    final bit = state.currentBit;
    if (bit == null) return;

    state = state.copyWith(isAudioPlaying: true);
    await _audio.playAsset(bit.audioViPath);
    if (mounted) state = state.copyWith(isAudioPlaying: false);
  }

  void _completeSession() async {
    _timer?.cancel();
    state = state.copyWith(status: SessionStatus.completed);

    await _ref.read(sessionRepositoryProvider).saveSession(
          SessionEntityFactory.create(
            childId: state.childId,
            categoryId: state.categoryId,
            bitsViewed: state.currentIndex + 1,
            sessionIndex: state.sessionIndex,
            startTime: state.sessionStartTime,
            endTime: DateTime.now(),
          ),
        );
  }

  void pause() {
    _timer?.cancel();
    state = state.copyWith(status: SessionStatus.paused);
  }

  void resume() {
    // Không chạy lại nếu buổi học đã kết thúc (vd. cất thẻ ở thẻ cuối cùng)
    if (state.status == SessionStatus.completed) return;
    state = state.copyWith(status: SessionStatus.active);
    _startPlaybackLoop();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audio.dispose();
    super.dispose();
  }
}

final sessionProvider =
    StateNotifierProvider<SessionNotifier, SessionState>((ref) {
  return SessionNotifier(ref);
});
