// lib/data/models/bit_model.dart

import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import 'intelligence_unit.dart';

part 'bit_model.g.dart';

enum BitType { sutta, dhamma, vinaya, abhidhamma }
enum Pitaka { sutta, vinaya, abhidhamma }
enum QAStatus { draft, selfChecked, peerReviewed, disputed, approved }
enum BitLifecycle { newBit, learning, retiring, archived }

@HiveType(typeId: 0)
class BitModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final BitType bitType;

  @HiveField(2)
  final Pitaka pitaka;

  @HiveField(3)
  final String nikaya;

  @HiveField(4)
  final String collection;

  @HiveField(5)
  final String ref; // "Sn 2.4"

  @HiveField(6)
  final String nameVi;

  @HiveField(7)
  final String namePali;

  @HiveField(8)
  final String imagePath;

  @HiveField(9)
  final String audioViPath;

  @HiveField(10)
  final String audioPaliPath;

  @HiveField(11)
  final List<IntelligenceUnit> intelligencePrograms;

  @HiveField(12)
  final QAStatus qaStatus;

  @HiveField(13)
  final String? reviewedBy;

  @HiveField(14)
  final DateTime? reviewDate;

  @HiveField(15)
  final String source; // "official" | "custom"

  BitModel({
    String? id,
    required this.bitType,
    required this.pitaka,
    required this.nikaya,
    required this.collection,
    required this.ref,
    required this.nameVi,
    required this.namePali,
    required this.imagePath,
    required this.audioViPath,
    required this.audioPaliPath,
    required this.intelligencePrograms,
    this.qaStatus = QAStatus.draft,
    this.reviewedBy,
    this.reviewDate,
    this.source = 'official',
  }) : id = id ?? const Uuid().v4();

  bool get isProductionReady => qaStatus == QAStatus.approved;

  factory BitModel.fromJson(Map<String, dynamic> json) {
    return BitModel(
      id: json['id'],
      bitType: BitType.values.byName(json['bit_type']),
      pitaka: Pitaka.values.byName(json['pitaka']),
      nikaya: json['nikaya'],
      collection: json['collection'],
      ref: json['ref'],
      nameVi: json['name_vi'],
      namePali: json['name_pali'],
      imagePath: json['image'],
      audioViPath: json['audio_vi'],
      audioPaliPath: json['audio_pali'],
      intelligencePrograms: (json['intelligence_programs'] as List)
          .map((e) => IntelligenceUnit.fromJson(e))
          .toList(),
      qaStatus: QAStatus.values.byName(
        json['qa_status'] ?? 'draft',
      ),
      reviewedBy: json['reviewed_by'],
      reviewDate: json['review_date'] != null
          ? DateTime.parse(json['review_date'])
          : null,
      source: json['source'] ?? 'official',
    );
  }
}
