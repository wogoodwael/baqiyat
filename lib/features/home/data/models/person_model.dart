import 'package:cloud_firestore/cloud_firestore.dart';
class Person {
  final String id; String name, relation, initial; int prayers; int quranReads; bool reminder; String? photoBase64;
  Person({this.id = '', required this.name, required this.relation, required this.initial, this.prayers = 0, this.quranReads = 0, this.reminder = true, this.photoBase64});
  Map<String, dynamic> toJson() => {'name': name, 'relation': relation, 'initial': initial, 'prayers': prayers, 'quranReads': quranReads, 'reminder': reminder, 'photoBase64': photoBase64};
  Person copyWith({String? id, String? name, String? relation, String? initial, int? prayers, int? quranReads, bool? reminder, String? photoBase64}) => Person(id: id ?? this.id, name: name ?? this.name, relation: relation ?? this.relation, initial: initial ?? this.initial, prayers: prayers ?? this.prayers, quranReads: quranReads ?? this.quranReads, reminder: reminder ?? this.reminder, photoBase64: photoBase64 ?? this.photoBase64);
  factory Person.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) { final j = doc.data() ?? {}; return Person(id: doc.id, name: j['name'] ?? '', relation: j['relation'] ?? 'رحمه الله', initial: j['initial'] ?? 'أ', prayers: (j['prayers'] as num?)?.toInt() ?? 0, quranReads: (j['quranReads'] as num?)?.toInt() ?? 0, reminder: j['reminder'] as bool? ?? true, photoBase64: j['photoBase64'] as String?); }
}
