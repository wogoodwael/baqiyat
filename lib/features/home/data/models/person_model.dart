import 'package:cloud_firestore/cloud_firestore.dart';
class Person {
  final String id; String name, relation, initial; int prayers; bool reminder;
  Person({this.id = '', required this.name, required this.relation, required this.initial, this.prayers = 0, this.reminder = true});
  Map<String, dynamic> toJson() => {'name': name, 'relation': relation, 'initial': initial, 'prayers': prayers, 'reminder': reminder};
  Person copyWith({String? id, String? name, String? relation, String? initial, int? prayers, bool? reminder}) => Person(id: id ?? this.id, name: name ?? this.name, relation: relation ?? this.relation, initial: initial ?? this.initial, prayers: prayers ?? this.prayers, reminder: reminder ?? this.reminder);
  factory Person.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) { final j = doc.data() ?? {}; return Person(id: doc.id, name: j['name'] ?? '', relation: j['relation'] ?? 'رحمه الله', initial: j['initial'] ?? 'أ', prayers: (j['prayers'] as num?)?.toInt() ?? 0, reminder: j['reminder'] as bool? ?? true); }
}
