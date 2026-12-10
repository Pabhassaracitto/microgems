// GENERATED CODE - DO NOT MODIFY BY HAND
//
// This file was hand-written to match the output of `hive_generator`
// (build_runner) because the sandbox has no Dart/Flutter SDK to run
// code generation. It is functionally equivalent to the generated
// adapters and can be safely regenerated with:
//
//   dart run build_runner build --delete-conflicting-outputs
//
// Once regenerated, this file will be overwritten by the generator.

part of 'bit_hive_model.dart';

// **************************************************************************
// TypeAdapter<QAStatus>
// **************************************************************************

class QAStatusAdapter extends TypeAdapter<QAStatus> {
  @override
  final int typeId = 10;

  @override
  QAStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return QAStatus.draft;
      case 1:
        return QAStatus.selfChecked;
      case 2:
        return QAStatus.peerReviewed;
      case 3:
        return QAStatus.disputed;
      case 4:
        return QAStatus.approved;
      default:
        return QAStatus.draft;
    }
  }

  @override
  void write(BinaryWriter writer, QAStatus obj) {
    switch (obj) {
      case QAStatus.draft:
        writer.writeByte(0);
        break;
      case QAStatus.selfChecked:
        writer.writeByte(1);
        break;
      case QAStatus.peerReviewed:
        writer.writeByte(2);
        break;
      case QAStatus.disputed:
        writer.writeByte(3);
        break;
      case QAStatus.approved:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QAStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<BitType>
// **************************************************************************

class BitTypeAdapter extends TypeAdapter<BitType> {
  @override
  final int typeId = 11;

  @override
  BitType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BitType.sutta;
      case 1:
        return BitType.dhamma;
      case 2:
        return BitType.vinaya;
      case 3:
        return BitType.abhidhamma;
      default:
        return BitType.sutta;
    }
  }

  @override
  void write(BinaryWriter writer, BitType obj) {
    switch (obj) {
      case BitType.sutta:
        writer.writeByte(0);
        break;
      case BitType.dhamma:
        writer.writeByte(1);
        break;
      case BitType.vinaya:
        writer.writeByte(2);
        break;
      case BitType.abhidhamma:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BitTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<Pitaka>
// **************************************************************************

class PitakaAdapter extends TypeAdapter<Pitaka> {
  @override
  final int typeId = 12;

  @override
  Pitaka read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return Pitaka.sutta;
      case 1:
        return Pitaka.vinaya;
      case 2:
        return Pitaka.abhidhamma;
      default:
        return Pitaka.sutta;
    }
  }

  @override
  void write(BinaryWriter writer, Pitaka obj) {
    switch (obj) {
      case Pitaka.sutta:
        writer.writeByte(0);
        break;
      case Pitaka.vinaya:
        writer.writeByte(1);
        break;
      case Pitaka.abhidhamma:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PitakaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<BitLifecycle>
// **************************************************************************

class BitLifecycleAdapter extends TypeAdapter<BitLifecycle> {
  @override
  final int typeId = 13;

  @override
  BitLifecycle read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BitLifecycle.newBit;
      case 1:
        return BitLifecycle.learning;
      case 2:
        return BitLifecycle.retiring;
      case 3:
        return BitLifecycle.archived;
      default:
        return BitLifecycle.newBit;
    }
  }

  @override
  void write(BinaryWriter writer, BitLifecycle obj) {
    switch (obj) {
      case BitLifecycle.newBit:
        writer.writeByte(0);
        break;
      case BitLifecycle.learning:
        writer.writeByte(1);
        break;
      case BitLifecycle.retiring:
        writer.writeByte(2);
        break;
      case BitLifecycle.archived:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BitLifecycleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<IntelligenceUnitHive>
// **************************************************************************

class IntelligenceUnitHiveAdapter extends TypeAdapter<IntelligenceUnitHive> {
  @override
  final int typeId = 1;

  @override
  IntelligenceUnitHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return IntelligenceUnitHive(
      level: fields[0] as int,
      factVi: fields[1] as String,
      factPali: fields[2] as String?,
      citation: fields[3] as String,
      citationFull: fields[4] as String,
      qaStatus: fields[5] == null ? QAStatus.draft : fields[5] as QAStatus,
      reviewedBy: fields[6] as String?,
      disputeNote: fields[7] as String?,
      // APP-002-CHU-GIAI-TOGGLE: Hive cũ (trước D36) dừng ở field 7 → đọc ''.
      chuGiaiVi: fields[8] == null ? '' : fields[8] as String,
      chuGiaiNguon: fields[9] == null ? '' : fields[9] as String,
    );
  }

  @override
  void write(BinaryWriter writer, IntelligenceUnitHive obj) {
    writer.writeByte(10);
    writer.writeByte(0);
    writer.write(obj.level);
    writer.writeByte(1);
    writer.write(obj.factVi);
    writer.writeByte(2);
    writer.write(obj.factPali);
    writer.writeByte(3);
    writer.write(obj.citation);
    writer.writeByte(4);
    writer.write(obj.citationFull);
    writer.writeByte(5);
    writer.write(obj.qaStatus);
    writer.writeByte(6);
    writer.write(obj.reviewedBy);
    writer.writeByte(7);
    writer.write(obj.disputeNote);
    writer.writeByte(8);
    writer.write(obj.chuGiaiVi);
    writer.writeByte(9);
    writer.write(obj.chuGiaiNguon);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is IntelligenceUnitHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<BitHiveModel>
// **************************************************************************

class BitHiveModelAdapter extends TypeAdapter<BitHiveModel> {
  @override
  final int typeId = 0;

  @override
  BitHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BitHiveModel(
      id: fields[0] as String,
      bitType: fields[1] as BitType,
      pitaka: fields[2] as Pitaka,
      nikaya: fields[3] as String,
      collection: fields[4] as String,
      ref: fields[5] as String,
      nameVi: fields[6] as String,
      namePali: fields[7] as String,
      imagePath: fields[8] as String,
      audioViPath: fields[9] as String,
      audioPaliPath: fields[10] as String,
      intelligencePrograms: (fields[11] as List).cast<IntelligenceUnitHive>(),
      qaStatus: fields[12] == null ? QAStatus.draft : fields[12] as QAStatus,
      reviewedBy: fields[13] as String?,
      reviewDate: fields[14] as DateTime?,
      source: fields[15] == null ? 'official' : fields[15] as String,
      categoryId: fields[16] as String,
    );
  }

  @override
  void write(BinaryWriter writer, BitHiveModel obj) {
    writer.writeByte(17);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.bitType);
    writer.writeByte(2);
    writer.write(obj.pitaka);
    writer.writeByte(3);
    writer.write(obj.nikaya);
    writer.writeByte(4);
    writer.write(obj.collection);
    writer.writeByte(5);
    writer.write(obj.ref);
    writer.writeByte(6);
    writer.write(obj.nameVi);
    writer.writeByte(7);
    writer.write(obj.namePali);
    writer.writeByte(8);
    writer.write(obj.imagePath);
    writer.writeByte(9);
    writer.write(obj.audioViPath);
    writer.writeByte(10);
    writer.write(obj.audioPaliPath);
    writer.writeByte(11);
    writer.write(obj.intelligencePrograms);
    writer.writeByte(12);
    writer.write(obj.qaStatus);
    writer.writeByte(13);
    writer.write(obj.reviewedBy);
    writer.writeByte(14);
    writer.write(obj.reviewDate);
    writer.writeByte(15);
    writer.write(obj.source);
    writer.writeByte(16);
    writer.write(obj.categoryId);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BitHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<ChildBitProgressHive>
// **************************************************************************

class ChildBitProgressHiveAdapter extends TypeAdapter<ChildBitProgressHive> {
  @override
  final int typeId = 2;

  @override
  ChildBitProgressHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ChildBitProgressHive(
      childId: fields[0] as String,
      bitId: fields[1] as String,
      viewCount: fields[2] == null ? 0 : fields[2] as int,
      currentIntelligenceLevel:
          fields[3] == null ? 1 : fields[3] as int,
      lastViewedAt: fields[4] as DateTime?,
      retiredAt: fields[5] as DateTime?,
      reintroductionCount: fields[6] == null ? 0 : fields[6] as int,
      isRetired: fields[7] == null ? false : fields[7] as bool,
      viewHistory: fields[8] == null
          ? []
          : (fields[8] as List).cast<DateTime>(),
    );
  }

  @override
  void write(BinaryWriter writer, ChildBitProgressHive obj) {
    writer.writeByte(9);
    writer.writeByte(0);
    writer.write(obj.childId);
    writer.writeByte(1);
    writer.write(obj.bitId);
    writer.writeByte(2);
    writer.write(obj.viewCount);
    writer.writeByte(3);
    writer.write(obj.currentIntelligenceLevel);
    writer.writeByte(4);
    writer.write(obj.lastViewedAt);
    writer.writeByte(5);
    writer.write(obj.retiredAt);
    writer.writeByte(6);
    writer.write(obj.reintroductionCount);
    writer.writeByte(7);
    writer.write(obj.isRetired);
    writer.writeByte(8);
    writer.write(obj.viewHistory);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChildBitProgressHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<SessionRecord>
// **************************************************************************

class SessionRecordAdapter extends TypeAdapter<SessionRecord> {
  @override
  final int typeId = 3;

  @override
  SessionRecord read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SessionRecord(
      id: fields[0] as String,
      childId: fields[1] as String,
      categoryId: fields[2] as String,
      startTime: fields[3] as DateTime,
      endTime: fields[4] as DateTime?,
      bitsViewed: fields[5] == null ? 0 : fields[5] as int,
      sessionIndexToday: fields[6] as int,
    );
  }

  @override
  void write(BinaryWriter writer, SessionRecord obj) {
    writer.writeByte(7);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.childId);
    writer.writeByte(2);
    writer.write(obj.categoryId);
    writer.writeByte(3);
    writer.write(obj.startTime);
    writer.writeByte(4);
    writer.write(obj.endTime);
    writer.writeByte(5);
    writer.write(obj.bitsViewed);
    writer.writeByte(6);
    writer.write(obj.sessionIndexToday);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SessionRecordAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<ChildProfileHive>
// **************************************************************************

class ChildProfileHiveAdapter extends TypeAdapter<ChildProfileHive> {
  @override
  final int typeId = 4;

  @override
  ChildProfileHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ChildProfileHive(
      id: fields[0] as String,
      name: fields[1] as String,
      birthDate: fields[2] as DateTime?,
      activeCategories: fields[3] == null
          ? []
          : (fields[3] as List).cast<String>(),
      displaySpeedMs: fields[4] == null ? 800 : fields[4] as int,
      fastLearnerMode: fields[5] == null ? false : fields[5] as bool,
      createdAt: fields[6] as DateTime,
      avatarEmoji: fields[7] == null ? '🧒' : fields[7] as String,
      learnerType: fields[8] == null ? 'child' : fields[8] as String,
      paliFirst: fields[9] == null ? false : fields[9] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, ChildProfileHive obj) {
    writer.writeByte(10);
    writer.writeByte(0);
    writer.write(obj.id);
    writer.writeByte(1);
    writer.write(obj.name);
    writer.writeByte(2);
    writer.write(obj.birthDate);
    writer.writeByte(3);
    writer.write(obj.activeCategories);
    writer.writeByte(4);
    writer.write(obj.displaySpeedMs);
    writer.writeByte(5);
    writer.write(obj.fastLearnerMode);
    writer.writeByte(6);
    writer.write(obj.createdAt);
    writer.writeByte(7);
    writer.write(obj.avatarEmoji);
    writer.writeByte(8);
    writer.write(obj.learnerType);
    writer.writeByte(9);
    writer.write(obj.paliFirst);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ChildProfileHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// TypeAdapter<ReviewCardHive>
// **************************************************************************

class ReviewCardHiveAdapter extends TypeAdapter<ReviewCardHive> {
  @override
  final int typeId = 5;

  @override
  ReviewCardHive read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ReviewCardHive(
      learnerId: fields[0] as String,
      bitId: fields[1] as String,
      currentLevel: fields[2] as int,
      repetitions: fields[3] as int,
      ease: fields[4] as double,
      intervalDays: fields[5] as int,
      dueAt: fields[6] as DateTime,
      lastReviewedAt: fields[7] as DateTime?,
      lapses: fields[8] as int,
      totalReviews: fields[9] as int,
      correctReviews: fields[10] as int,
      createdAt: fields[11] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ReviewCardHive obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.learnerId)
      ..writeByte(1)
      ..write(obj.bitId)
      ..writeByte(2)
      ..write(obj.currentLevel)
      ..writeByte(3)
      ..write(obj.repetitions)
      ..writeByte(4)
      ..write(obj.ease)
      ..writeByte(5)
      ..write(obj.intervalDays)
      ..writeByte(6)
      ..write(obj.dueAt)
      ..writeByte(7)
      ..write(obj.lastReviewedAt)
      ..writeByte(8)
      ..write(obj.lapses)
      ..writeByte(9)
      ..write(obj.totalReviews)
      ..writeByte(10)
      ..write(obj.correctReviews)
      ..writeByte(11)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReviewCardHiveAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
