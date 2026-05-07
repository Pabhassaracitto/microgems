// lib/data/models/intelligence_unit.dart

import 'package:hive/hive.dart';
import 'bit_model.dart';

part 'intelligence_unit.g.dart';

@HiveType(typeId: 1)
class IntelligenceUnit {
  @HiveField(0)
  final int level; // 1-10

  @HiveField(1)
  final String factVi;

  @HiveField(2)
  final String? factPali;

  @HiveField(3)
  final String citation; // "Sn 2.4"

  @HiveField(4)
  final String citationFull; // "Andersen & Smith, PTS 1913"

  @HiveField(5)
  final QAStatus qaStatus;

  @HiveField(6)
  final String? reviewedBy;

  const IntelligenceUnit({
    required this.level,
    required this.factVi,
    this.factPali,
    required this.citation,
    required this.citationFull,
    this.qaStatus = QAStatus.draft,
    this.reviewedBy,
  });

  bool get isPublishable => qaStatus == QAStatus.approved;

  factory IntelligenceUnit.fromJson(Map<String, dynamic> json) {
    return IntelligenceUnit(
      level: json['level'],
      factVi: json['fact_vi'],
      factPali: json['fact_pali'],
      citation: json['citation'],
      citationFull: json['citation_full'],
      qaStatus: QAStatus.values.byName(json['qa_status'] ?? 'draft'),
      reviewedBy: json['reviewed_by'],
    );
  }
}
