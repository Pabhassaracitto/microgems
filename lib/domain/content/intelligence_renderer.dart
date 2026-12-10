// Intelligence Program Renderer — Spec v2.0 §1.2 (chế độ trẻ em / Doman).
//
// Thuần Dart (không phụ thuộc Flutter) → test được bằng unit test.
//
// Vòng đời một thẻ, tính từ tổng số lượt xem (viewCount) — 30 lượt mỗi giai đoạn:
//
//   lượt 0–29   → giai đoạn 0: "thẻ tên" (Bit) — ảnh toàn màn hình + audio tên,
//                 lật nhanh theo tốc độ hồ sơ (mặc định 800ms, 500–2000ms)
//   lượt 30–59  → Level 1 — ảnh + audio sự thật Level 1 (giữ lâu hơn để nghe hết)
//   lượt 60–89  → Level 2 …
//   đủ 30 × (số level + 1) lượt → thẻ HOÀN THÀNH → hỏi cha mẹ có cất thẻ không.
//
// Chỉ tính những level đã qua QA gate (danh sách intelligencePrograms của
// BitEntity đã được lọc ở repository) và phải liên tục từ Level 1: nếu Level 2
// chưa duyệt thì bé dừng ở Level 1 dù Level 3 đã duyệt.
import 'dart:math' as math;

import '../../core/constants/app_constants.dart';
import '../entities/bit_entity.dart';

/// Một thẻ trong buổi học của bé.
class ChildCard {
  final BitEntity bit;

  /// 0 = thẻ tên (Bit); ≥ 1 = Level của Intelligence Program.
  final int level;

  /// Sự thật của [level] (null khi [level] = 0).
  final IntelligenceUnit? unit;

  const ChildCard({required this.bit, required this.level, this.unit});

  bool get isProgram => unit != null;
}

class IntelligenceRenderer {
  IntelligenceRenderer._();

  /// Số lượt xem để qua một giai đoạn (AC-14).
  static const int viewsPerStage = AppConstants.minViewsForIPUnlock;

  /// Tối đa số thẻ sự thật (Level ≥ 1) trong một buổi — giữ buổi học ≤ 5 phút.
  static const int maxProgramCardsPerSession =
      AppConstants.maxProgramCardsPerSession;

  /// Thời gian đọc ước tính khi chưa có audio (cha mẹ đọc to), ms/ký tự.
  static const int readAloudMsPerChar = 75;
  static const int minProgramMs = 3000;
  static const int maxProgramMs = 25000;

  /// Khoảng nghỉ sau khi audio sự thật kết thúc.
  static const int audioTailMs = 400;

  /// Số level dùng được: liên tục từ 1, đã qua QA gate.
  static int availableLevels(BitEntity bit) {
    final levels = bit.intelligencePrograms.map((u) => u.level).toSet();
    var n = 0;
    while (levels.contains(n + 1)) {
      n++;
    }
    return math.min(n, AppConstants.maxIntelligenceLevel);
  }

  /// Level đang mở cho bé (0 = còn ở giai đoạn thẻ tên).
  static int unlockedLevel(BitEntity bit, int viewCount) =>
      math.min(math.max(viewCount, 0) ~/ viewsPerStage, availableLevels(bit));

  static int viewsToComplete(BitEntity bit) =>
      viewsPerStage * (availableLevels(bit) + 1);

  static bool isComplete(BitEntity bit, int viewCount) =>
      viewCount >= viewsToComplete(bit);

  /// Lượt xem từ [before] → [after] có vừa mở level mới không.
  static bool unlockedNewLevel(BitEntity bit, int before, int after) =>
      unlockedLevel(bit, after) > unlockedLevel(bit, before);

  /// Lượt xem còn lại tới mốc kế tiếp (level mới hoặc hoàn thành).
  static int viewsToNextStage(BitEntity bit, int viewCount) {
    if (isComplete(bit, viewCount)) return 0;
    return viewsPerStage - (math.max(viewCount, 0) % viewsPerStage);
  }

  static ChildCard cardFor(BitEntity bit, int viewCount) {
    final level = unlockedLevel(bit, viewCount);
    return ChildCard(
      bit: bit,
      level: level,
      unit: level == 0 ? null : bit.getLevel(level),
    );
  }

  /// Quy ước đường dẫn audio (D25 · D34) — thư mục phẳng, vì Flutter không
  /// đóng gói thư mục con của `assets/audio/`:
  /// - tên Bit: `assets/audio/<bitId>_name_vi.mp3` (Pali: `_name_pi`);
  /// - sự thật: `assets/audio/<bitId>_l<level>_vi.mp3` (Pali: `_l<level>_pi`).
  /// Danh sách clip và trạng thái: `python3 tool/audio_kit.py status`.
  static String nameAudioPath(String bitId, {bool pali = false}) =>
      'assets/audio/${bitId}_name_${pali ? 'pi' : 'vi'}.mp3';

  static String levelAudioPath(String bitId, int level, {bool pali = false}) =>
      'assets/audio/${bitId}_l${level}_${pali ? 'pi' : 'vi'}.mp3';

  /// Quy ước đường dẫn ảnh (IMG-001-BIT-49) — thư mục phẳng, vì Flutter không
  /// đóng gói thư mục con của `assets/bits/`:
  /// `assets/bits/<bitId>.webp`. Danh sách ảnh: `python3 tool/image_kit.py status`.
  static String bitImagePath(String bitId) => 'assets/bits/$bitId.webp';

  /// Ảnh của Bit: trường `image` trong JSON (file của HUB) nếu đã điền, nếu
  /// không thì theo quy ước [bitImagePath].
  static String imagePathFor(BitEntity bit) => bit.imagePath.isNotEmpty
      ? bit.imagePath
      : bitImagePath(bit.id);

  /// Ảnh của thẻ trong buổi học: dùng chung cho thẻ tên và mọi thẻ sự thật
  /// của cùng một Bit (Spec §1.2).
  static String cardImagePathFor(ChildCard card) => imagePathFor(card.bit);

  /// Thẻ tên: `audio_vi` trong JSON nếu có, nếu không theo quy ước.
  static String audioPathFor(ChildCard card) => card.level == 0
      ? (card.bit.audioViPath.isNotEmpty
          ? card.bit.audioViPath
          : nameAudioPath(card.bit.id))
      : levelAudioPath(card.bit.id, card.level);

  /// Số clip nạp sẵn (AC-37).
  static const int prefetchWindow = 5;

  /// Các clip cần nạp sẵn khi đang ở thẻ [index]: clip của thẻ hiện tại và
  /// các thẻ kế tiếp, chỉ lấy clip có thật ([has]), không trùng, tối đa [size].
  static List<String> prefetchPaths(
    List<ChildCard> cards,
    int index,
    bool Function(String path) has, {
    int size = prefetchWindow,
  }) {
    final out = <String>[];
    for (var i = index; i < cards.length && out.length < size; i++) {
      if (i < 0) continue;
      final path = audioPathFor(cards[i]);
      if (has(path) && !out.contains(path)) out.add(path);
    }
    return out;
  }

  /// Thời gian hiển thị thẻ (ms).
  /// - Thẻ tên: đúng tốc độ hồ sơ [baseMs] (Doman, 500–2000ms).
  /// - Thẻ sự thật: theo độ dài audio nếu có, nếu không thì theo thời gian
  ///   đọc to ước tính; luôn trong khoảng [minProgramMs]–[maxProgramMs].
  static int displayMs(ChildCard card, int baseMs, {Duration? audio}) {
    if (!card.isProgram) return baseMs;
    final lower = math.max(baseMs, minProgramMs);
    final raw = audio != null
        ? audio.inMilliseconds + audioTailMs
        : card.unit!.factVi.characters * readAloudMsPerChar;
    return raw.clamp(lower, maxProgramMs);
  }

  /// Chọn thẻ cho một buổi học từ danh sách đã xáo trộn.
  /// Bỏ thẻ đã cất; tối đa [maxCards] thẻ, trong đó tối đa
  /// [maxProgramCardsPerSession] thẻ sự thật.
  static List<ChildCard> buildSession(
    List<(BitEntity, int viewCount, bool isRetired)> shuffled, {
    int maxCards = AppConstants.maxSessionCards,
  }) {
    final cards = <ChildCard>[];
    var programs = 0;
    for (final (bit, views, retired) in shuffled) {
      if (cards.length >= maxCards) break;
      if (retired) continue;
      final card = cardFor(bit, views);
      if (card.isProgram) {
        if (programs >= maxProgramCardsPerSession) continue;
        programs++;
      }
      cards.add(card);
    }
    return cards;
  }
}

extension on String {
  /// Số ký tự hiển thị (rune) — chữ Việt/Pali đã NFC nên rune ≈ ký tự.
  int get characters => runes.length;
}
