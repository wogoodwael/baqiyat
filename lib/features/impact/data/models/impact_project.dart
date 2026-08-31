import 'package:cloud_firestore/cloud_firestore.dart';
class ImpactProject {
  final String id, title, description, icon;
  final int target, progress;
  final String colorHex;
  const ImpactProject({required this.id, required this.title, this.description='', required this.target, required this.progress, this.colorHex='6DA486', this.icon='water_drop'});
  double get percentage => target <= 0 ? 0 : (progress / target).clamp(0, 1).toDouble();
  ImpactProject copyWith({int? progress}) => ImpactProject(id:id,title:title,description:description,target:target,progress:progress??this.progress,colorHex:colorHex,icon:icon);
  factory ImpactProject.fromFirestore(DocumentSnapshot<Map<String,dynamic>> doc, {int progress=0}) { final d=doc.data()??{}; return ImpactProject(id:doc.id,title:d['title']??'',description:d['description']??'',target:(d['target'] as num?)?.toInt()??100,progress:progress,colorHex:d['colorHex']??'6DA486',icon:d['icon']??'water_drop'); }
}
