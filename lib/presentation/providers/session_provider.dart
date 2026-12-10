import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/content/intelligence_renderer.dart';
import '../../domain/entities/bit_entity.dart';
import '../../domain/entities/session_entity.dart';
import '../../domain/usecases/start_session_usecase.dart';
import '../../services/asset_catalog.dart';
import '../../services/audio_service.dart';
import '../../core/constants/app_constants.dart';
import 'bit_provider.dart';

enum SessionStatus { idle, loading, active, paused, completed, error }

class SessionState {
  final String childId;
  final String categoryId;
  final SessionStatus status;

  /// Thẻ của buổi học (thẻ tên hoặc thẻ sự thật — Spec §1.2).
  final List<ChildCard> cards;
  final int currentIndex;
  final int sessionIndex;
  final String? errorMessage;
  final bool isAudioPlaying;

  /// Thẻ hiện tại có ảnh / audio trong gói app không (để chọn cách hiển thị).
  final bool currentHasImage;
  final bool currentHasAudio;
  final String? showRetirementPromptId; // ID của bit cần hỏi cất thẻ
  final int displaySpeedMs; // Tốc độ hiển thị theo hồ sơ bé (500-2000ms)
  final DateTime? sessionStartTime; // Thời điểm bắt đầu buổi học thật

  SessionState({
    this.childId = '',
    this.categoryId = '',
    this.status = SessionStatus.idle,
    this.cards = const [],
    this.currentIndex = 0,
    this.sessionIndex = 0,
    this.errorMessage,
    this.isAudioPlaying = false,
    this.currentHasImage = false,
    this.currentHasAudio = false,
    this.showRetirementPromptId,
    this.displaySpeedMs = AppConstants.defaultDisplayMs,
    this.sessionStartTime,
  });

  List<BitEntity> get queue => cards.map((c) => c.bit).toList();

  ChildCard? get currentCard =>
      currentIndex < cards.length ? cards[currentIndex] : null;

  BitEntity? get currentBit => currentCard?.bit;

  SessionState copyWith({
    String? childId,
    String? categoryId,
    SessionStatus? status,
    List<ChildCard>? cards,
    int? currentIndex,
    int? sessionIndex,
    String? errorMessage,
    bool? isAudioPlaying,
    bool? currentHasImage,
    bool? currentHasAudio,
    String? showRetirementPromptId,
    bool clearRetirementPrompt = false,
    int? displaySpeedMs,
    DateTime? sessionStartTime,
  }) {
    return SessionState(
      childId: childId ?? this.childId,
      categoryId: categoryId ?? this.categoryId,
      status: status ?? this.status,
      cards: cards ?? this.cards,
      currentIndex: currentIndex ?? this.currentIndex,
      sessionIndex: sessionIndex ?? this.sessionIndex,
      errorMessage: errorMessage ?? this.errorMessage,
      isAudioPlaying: isAudioPlaying ?? this.isAudioPlaying,
      currentHasImage: currentHasImage ?? this.currentHasImage,
      currentHasAudio: currentHasAudio ?? this.currentHasAudio,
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

  /// Tăng mỗi lần đổi thẻ / tạm dừng — bỏ qua callback của thẻ cũ.
  int _generation = 0;

  SessionNotifier(this._ref) : super(SessionState());

  Future<void> startSession({
    required String childId,
    required String categoryId,
    int displaySpeedMs = AppConstants.defaultDisplayMs,
  }) async {
    // Reset hoàn toàn state của buổi trước (tránh hiện lại overlay "hoàn thành")
    _cancelCurrent();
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
    if (!mounted) return;

    if (result.success) {
      state = state.copyWith(
        status: SessionStatus.active,
        cards: result.cards,
        currentIndex: 0,
        sessionIndex: result.sessionIndex,
      );
      _showCurrent();
    } else {
      state = state.copyWith(
        status: SessionStatus.error,
        errorMessage: result.failureReason,
      );
    }
  }

  void _cancelCurrent() {
    _generation++;
    _timer?.cancel();
    _timer = null;
  }

  /// Hiển thị thẻ hiện tại: ảnh + audio cùng lúc, rồi hẹn giờ sang thẻ kế.
  Future<void> _showCurrent() async {
    final card = state.currentCard;
    if (card == null || state.status != SessionStatus.active) return;

    _cancelCurrent();
    final gen = _generation;

    final audioPath = IntelligenceRenderer.audioPathFor(card);
    final hasAudio = AssetCatalog.has(audioPath);
    // AC-37: luôn giữ sẵn clip của thẻ này + các thẻ kế tiếp.
    _audio.prefetchAll(IntelligenceRenderer.prefetchPaths(
      state.cards,
      state.currentIndex,
      AssetCatalog.has,
    ));
    state = state.copyWith(
      currentHasImage:
          AssetCatalog.has(IntelligenceRenderer.cardImagePathFor(card)),
      currentHasAudio: hasAudio,
      isAudioPlaying: hasAudio,
    );

    if (!card.isProgram) {
      // Thẻ tên: nhịp Doman cố định, không chờ audio.
      if (hasAudio) _audio.playAsset(audioPath);
      _schedule(gen, IntelligenceRenderer.displayMs(card, state.displaySpeedMs));
      return;
    }

    // Thẻ sự thật: giữ thẻ theo độ dài audio (hoặc thời gian đọc to).
    final started = DateTime.now();
    final duration = hasAudio ? await _audio.playAsset(audioPath) : null;
    if (gen != _generation || !mounted) return;
    final total = IntelligenceRenderer.displayMs(
      card,
      state.displaySpeedMs,
      audio: duration,
    );
    final elapsed = DateTime.now().difference(started).inMilliseconds;
    _schedule(gen, (total - elapsed).clamp(0, total));
  }

  void _schedule(int gen, int ms) {
    _timer = Timer(Duration(milliseconds: ms), () {
      if (gen != _generation || state.status != SessionStatus.active) return;
      _nextBit();
    });
  }

  Future<void> _nextBit() async {
    final card = state.currentCard;
    if (card == null) return;
    final gen = _generation;
    final repo = _ref.read(bitRepositoryProvider);

    final before =
        (await repo.getProgress(childId: state.childId, bitId: card.bit.id))
                ?.viewCount ??
            0;

    // Record view in DB — AC-14
    await repo.recordView(childId: state.childId, bitId: card.bit.id);
    if (gen != _generation || !mounted) return;
    if (state.isAudioPlaying) state = state.copyWith(isAudioPlaying: false);

    // Thẻ đã đi hết các level đã duyệt → hỏi cha mẹ có cất thẻ không
    // (hỏi ở đúng mốc mỗi 30 lượt, không hỏi lại ở mọi lượt xem).
    final after = before + 1;
    if (IntelligenceRenderer.isComplete(card.bit, after) &&
        after % IntelligenceRenderer.viewsPerStage == 0) {
      pause();
      state = state.copyWith(showRetirementPromptId: card.bit.id);
      return; // Dừng lại chờ phụ huynh trả lời
    }

    _advance();
  }

  void _advance() {
    if (state.currentIndex < state.cards.length - 1) {
      state = state.copyWith(
        currentIndex: state.currentIndex + 1,
        clearRetirementPrompt: true,
      );
      _showCurrent();
    } else {
      _completeSession();
    }
  }

  Future<void> confirmRetirement() async {
    final bitId = state.showRetirementPromptId;
    if (bitId == null) return;

    await _ref.read(bitRepositoryProvider).retireBit(
          childId: state.childId,
          bitId: bitId,
        );
    if (!mounted) return;
    state = state.copyWith(
      status: SessionStatus.active,
      clearRetirementPrompt: true,
    );
    _advance();
  }

  void skipRetirement() {
    if (state.showRetirementPromptId == null) return;
    state = state.copyWith(
      status: SessionStatus.active,
      clearRetirementPrompt: true,
    );
    _advance();
  }

  Future<void> _completeSession() async {
    _cancelCurrent();
    _audio.stop();
    state = state.copyWith(
      status: SessionStatus.completed,
      isAudioPlaying: false,
      clearRetirementPrompt: true,
    );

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
    _cancelCurrent();
    _audio.stop();
    state = state.copyWith(status: SessionStatus.paused, isAudioPlaying: false);
  }

  void resume() {
    // Không chạy lại nếu buổi học đã kết thúc (vd. cất thẻ ở thẻ cuối cùng)
    if (state.status == SessionStatus.completed) return;
    state = state.copyWith(status: SessionStatus.active);
    _showCurrent();
  }

  @override
  void dispose() {
    _cancelCurrent();
    _audio.dispose();
    super.dispose();
  }
}

final sessionProvider =
    StateNotifierProvider<SessionNotifier, SessionState>((ref) {
  return SessionNotifier(ref);
});
