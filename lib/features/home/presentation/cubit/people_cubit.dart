import 'dart:async';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/features/home/data/repositories/people_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'people_state.dart';
class PeopleCubit extends Cubit<PeopleState> {
  final PeopleRepository repository; final String uid; StreamSubscription? _subscription;
  PeopleCubit(this.repository, this.uid) : super(PeopleInitial()) { load(); }
  void load() { emit(PeopleLoading()); _subscription = repository.watchPeople(uid).listen((items) => emit(PeopleLoaded(items)), onError: (_) => emit(const PeopleFailure('تعذر تحميل البيانات من Firebase'))); }
  Future<void> addPerson(Person person) => repository.addPerson(uid, person);
  Future<void> quranRead(Person person) => repository.incrementQuranRead(uid, person);
  Future<void> pray(Person person) => repository.incrementPrayer(uid, person);
  Future<void> savePerson(Person person) => repository.updatePerson(uid, person);
  Future<void> toggleReminder(Person person, bool value) => repository.updatePerson(uid, person.copyWith(reminder: value));
  @override Future<void> close() { _subscription?.cancel(); return super.close(); }
}
