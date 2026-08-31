import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/impact_project.dart';
import '../models/impact_stats.dart';
import '../models/dua_model.dart';
class ImpactRepository {
 final FirebaseFirestore _db;
 ImpactRepository({FirebaseFirestore? firestore}):_db=firestore??FirebaseFirestore.instance;
 CollectionReference<Map<String,dynamic>> get _projects=>_db.collection('projects');
 CollectionReference<Map<String,dynamic>> get _duas=>_db.collection('duas');
 CollectionReference<Map<String,dynamic>> _progress(String uid)=>_db.collection('users').doc(uid).collection('projectProgress');
 String _monthKey(){final n=DateTime.now();return '${n.year}-${n.month.toString().padLeft(2,'0')}';}
 Stream<List<ImpactProject>> watchProjects(String uid)=>_projects.where('isActive',isEqualTo:true).snapshots().asyncMap((snapshot)async{final p=await _progress(uid).get();final values={for(final d in p.docs)d.id:(d.data()['progress'] as num?)?.toInt()??0};return snapshot.docs.map((d)=>ImpactProject.fromFirestore(d,progress:values[d.id]??0)).toList();});
 Stream<List<DuaModel>> watchDuas()=>_duas.where('isActive',isEqualTo:true).orderBy('order').snapshots().map((s)=>s.docs.map(DuaModel.fromFirestore).where((d)=>d.text.trim().isNotEmpty).toList());
 Stream<ImpactStats> watchStats(String uid)=>_db.collection('users').doc(uid).collection('stats').doc(_monthKey()).snapshots().map(ImpactStats.fromFirestore);
 Future<void> contribute(String uid,ImpactProject project)async{final batch=_db.batch();final ref=_progress(uid).doc(project.id);batch.set(ref,{'progress':FieldValue.increment(1),'projectId':project.id,'updatedAt':FieldValue.serverTimestamp()},SetOptions(merge:true));final stats=_db.collection('users').doc(uid).collection('stats').doc(_monthKey());batch.set(stats,{'charitableActions':FieldValue.increment(1),'updatedAt':FieldValue.serverTimestamp()},SetOptions(merge:true));await batch.commit();}
}
