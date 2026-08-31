import 'package:cloud_firestore/cloud_firestore.dart';

class ImpactStats {
  final int prayers;
  final int charitableActions;

  const ImpactStats({
    this.prayers = 0,
    this.charitableActions = 0,
  });

  factory ImpactStats.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};
    return ImpactStats(
      prayers: (data['prayers'] as num?)?.toInt() ?? 0,
      charitableActions: (data['charitableActions'] as num?)?.toInt() ?? 0,
    );
  }

  ImpactStats copyWith({
    int? prayers,
    int? charitableActions,
  }) {
    return ImpactStats(
      prayers: prayers ?? this.prayers,
      charitableActions: charitableActions ?? this.charitableActions,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'prayers': prayers,
      'charitableActions': charitableActions,
    };
  }
}
