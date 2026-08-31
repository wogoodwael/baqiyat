import 'package:athar/features/home/data/models/person_model.dart';
import 'package:equatable/equatable.dart';
abstract class PeopleState extends Equatable { const PeopleState(); @override List<Object?> get props => []; }
class PeopleInitial extends PeopleState {}
class PeopleLoading extends PeopleState {}
class PeopleLoaded extends PeopleState { final List<Person> people; const PeopleLoaded(this.people); @override List<Object?> get props => [people]; }
class PeopleFailure extends PeopleState { final String message; const PeopleFailure(this.message); @override List<Object?> get props => [message]; }
