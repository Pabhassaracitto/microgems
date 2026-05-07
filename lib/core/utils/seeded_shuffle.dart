import 'dart:math';

class SeededShuffle {
  // Fisher-Yates với seed — AC-10 đảm bảo thứ tự khác 100%
  static List<T> shuffle<T>({
    required List<T> items,
    required int seed,
  }) {
    final list = List<T>.from(items);
    final random = Random(seed);

    for (int i = list.length - 1; i > 0; i--) {
      final j = random.nextInt(i + 1);
      final temp = list[i];
      list[i] = list[j];
      list[j] = temp;
    }

    return list;
  }
}
