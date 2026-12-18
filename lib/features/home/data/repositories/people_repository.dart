import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/person_model.dart';

class PeopleRepository {
  final FirebaseFirestore _firestore;
  PeopleRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;
  CollectionReference<Map<String, dynamic>> _collection(String uid) =>
      _firestore.collection('users').doc(uid).collection('people');

  Stream<List<Person>> watchPeople(String uid) => _collection(uid)
      .orderBy('createdAt', descending: false).snapshots()
      .map((snapshot) => snapshot.docs.map((d) => Person.fromFirestore(d)).toList());
  Future<void> addPerson(String uid, Person person) => _collection(uid).add({
    ...person.toJson(), 'createdAt': FieldValue.serverTimestamp(),
  });
  Future<void> updatePerson(String uid, Person person) =>
      _collection(uid).doc(person.id).update(person.toJson());
  Future<void> incrementQuranRead(String uid, Person person) => _collection(uid).doc(person.id).update({'quranReads': FieldValue.increment(1)});
  Future<void> incrementPrayer(String uid, Person person) async {
    final batch = _firestore.batch();
    batch.update(_collection(uid).doc(person.id), {
      'prayers': FieldValue.increment(1),
    });
    final now = DateTime.now();
    final month = '${now.year}-${now.month.toString().padLeft(2, '0')}';
    final stats = _firestore.collection('users').doc(uid).collection('stats').doc(month);
    batch.set(stats, {
      'prayers': FieldValue.increment(1),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
    await batch.commit();
  }
}
