import 'dart:io';

import 'package:hive/hive.dart';
import 'package:microgems/data/datasources/local/hive_init.dart';
import 'package:microgems/data/models/bit_hive_model.dart';

/// Opens the same typed boxes and adapters as [HiveInit], using an isolated
/// temporary directory instead of the platform-specific Hive.initFlutter().
class HiveTestDatabase {
  Directory? _directory;

  Future<void> open() async {
    _directory = await Directory.systemTemp.createTemp('microgems-hive-test-');
    Hive.init(_directory!.path);
    _registerAdapters();

    await Hive.openBox<BitHiveModel>(HiveInit.bitsBox);
    await Hive.openBox<ChildBitProgressHive>(HiveInit.progressBox);
    await Hive.openBox<SessionRecord>(HiveInit.sessionsBox);
    await Hive.openBox<ChildProfileHive>(HiveInit.profilesBox);
    await Hive.openBox<ReviewCardHive>(HiveInit.reviewsBox);
    await Hive.openBox<dynamic>(HiveInit.metaBox);
    await Hive.openBox<String>(HiveInit.poConfirmationsBox);
  }

  Future<void> close() async {
    await Hive.close();
    final directory = _directory;
    _directory = null;
    if (directory != null && await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }

  void _registerAdapters() {
    if (!Hive.isAdapterRegistered(10)) Hive.registerAdapter(QAStatusAdapter());
    if (!Hive.isAdapterRegistered(11)) Hive.registerAdapter(BitTypeAdapter());
    if (!Hive.isAdapterRegistered(12)) Hive.registerAdapter(PitakaAdapter());
    if (!Hive.isAdapterRegistered(13)) {
      Hive.registerAdapter(BitLifecycleAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(IntelligenceUnitHiveAdapter());
    }
    if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(BitHiveModelAdapter());
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(ChildBitProgressHiveAdapter());
    }
    if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(SessionRecordAdapter());
    if (!Hive.isAdapterRegistered(4)) {
      Hive.registerAdapter(ChildProfileHiveAdapter());
    }
    if (!Hive.isAdapterRegistered(5)) {
      Hive.registerAdapter(ReviewCardHiveAdapter());
    }
  }
}

BitHiveModel makeBitHiveModel({
  required String id,
  String categoryId = 'test_category',
  QAStatus bitStatus = QAStatus.approved,
  Map<int, QAStatus> levelStatuses = const {},
  int levelCount = 3,

  /// APP-002-CHU-GIAI-TOGGLE — chú giải (D36 §3); rỗng = không có.
  String chuGiaiVi = '',
  String chuGiaiNguon = '',
}) {
  return BitHiveModel(
    id: id,
    bitType: BitType.sutta,
    pitaka: Pitaka.sutta,
    nikaya: 'khuddaka',
    collection: 'sutta_nipata',
    ref: 'Sn 2.4',
    nameVi: 'Tên $id',
    namePali: 'Nāma $id',
    imagePath: '',
    audioViPath: '',
    audioPaliPath: '',
    intelligencePrograms: [
      for (var level = 1; level <= levelCount; level++)
        IntelligenceUnitHive(
          level: level,
          factVi: 'Sự thật $level của $id',
          factPali: 'Pāḷi $level',
          citation: 'Sn 2.4',
          citationFull: 'Sutta Nipāta 2.4',
          qaStatus: levelStatuses[level] ?? bitStatus,
          chuGiaiVi: chuGiaiVi,
          chuGiaiNguon: chuGiaiNguon,
        ),
    ],
    qaStatus: bitStatus,
    categoryId: categoryId,
  );
}
