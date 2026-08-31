import 'package:equatable/equatable.dart';
import '../../data/models/impact_project.dart';
import '../../data/models/impact_stats.dart';
import '../../data/models/dua_model.dart';

class ImpactState extends Equatable {
  final List<ImpactProject> projects;
  final List<DuaModel> duas;
  final ImpactStats stats;
  final bool loading;
  final String? error;
  const ImpactState(
      {this.projects = const [],
      this.duas = const [],
      this.stats = const ImpactStats(),
      this.loading = false,
      this.error});
  ImpactState copyWith(
          {List<ImpactProject>? projects,
          List<DuaModel>? duas,
          ImpactStats? stats,
          bool? loading,
          String? error}) =>
      ImpactState(
          projects: projects ?? this.projects,
          duas: duas ?? this.duas,
          stats: stats ?? this.stats,
          loading: loading ?? this.loading,
          error: error);
  @override
  List<Object?> get props => [projects, duas, stats, loading, error];
}
