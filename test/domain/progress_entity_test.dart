import 'package:flutter_test/flutter_test.dart';
import 'package:microgems/data/models/bit_hive_model.dart';
import 'package:microgems/domain/entities/progress_entity.dart';

ProgressEntity _progress({
  int views = 0,
  bool retired = false,
  DateTime? retiredAt,
}) =>
    ProgressEntity(
      childId: 'child-a',
      bitId: 'bit-a',
      viewCount: views,
      currentIntelligenceLevel: 1,
      isRetired: retired,
      retiredAt: retiredAt,
    );

void main() {
  group('ProgressEntity.lifecycle (MicroView PRD §4.2, adapted by D32)', () {
    test('uses the PRD phase bands within each 30-view Doman stage', () {
      expect(_progress(views: 0).lifecycle, BitLifecycle.newBit);
      expect(_progress(views: 1).lifecycle, BitLifecycle.newBit);
      expect(_progress(views: 10).lifecycle, BitLifecycle.newBit);
      expect(_progress(views: 11).lifecycle, BitLifecycle.learning);
      expect(_progress(views: 25).lifecycle, BitLifecycle.learning);
      expect(_progress(views: 26).lifecycle, BitLifecycle.retiring);
      expect(_progress(views: 30).lifecycle, BitLifecycle.retiring);
    });

    test('later Intelligence stages are not incorrectly shown as archived', () {
      expect(_progress(views: 31).lifecycle, BitLifecycle.newBit);
      expect(_progress(views: 41).lifecycle, BitLifecycle.learning);
      expect(_progress(views: 56).lifecycle, BitLifecycle.retiring);
      expect(_progress(views: 120).lifecycle, BitLifecycle.retiring);
      expect(_progress(views: 121).lifecycle, BitLifecycle.newBit);
    });

    test('only explicit parent retirement archives a Bit', () {
      expect(
        _progress(views: 120, retired: true).lifecycle,
        BitLifecycle.archived,
      );
    });
  });

  group('ProgressEntity.canReintroduce', () {
    test('a retired Bit is eligible after 30 days, but not before', () {
      final now = DateTime.now();
      expect(
        _progress(
          views: 120,
          retired: true,
          retiredAt: now.subtract(const Duration(days: 29, hours: 23)),
        ).canReintroduce,
        isFalse,
      );
      expect(
        _progress(
          views: 120,
          retired: true,
          retiredAt: now.subtract(const Duration(days: 30)),
        ).canReintroduce,
        isTrue,
      );
    });

    test('an active Bit or missing retirement date is never eligible', () {
      final oldDate = DateTime.now().subtract(const Duration(days: 60));
      expect(_progress(views: 120, retiredAt: oldDate).canReintroduce, isFalse);
      expect(_progress(views: 120, retired: true).canReintroduce, isFalse);
    });
  });
}
