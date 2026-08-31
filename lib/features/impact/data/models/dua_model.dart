import 'package:cloud_firestore/cloud_firestore.dart';
class DuaModel {
  final String id, text, category;
  final int order;
  const DuaModel({required this.id, required this.text, this.category='', this.order=0});
  factory DuaModel.fromFirestore(DocumentSnapshot<Map<String,dynamic>> doc) {
    final d=doc.data()??{};
    return DuaModel(id:doc.id,text:(d['text']??'').toString(),category:(d['category']??'').toString(),order:(d['order'] as num?)?.toInt()??0);
  }
}
