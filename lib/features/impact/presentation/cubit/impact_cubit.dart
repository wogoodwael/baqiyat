import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/impact_project.dart';
import '../../data/repositories/impact_repository.dart';
import 'impact_state.dart';

class ImpactCubit extends Cubit<ImpactState> {
  final ImpactRepository repository;
  final String uid;
  StreamSubscription? _projects, _stats, _duas;

  ImpactCubit(this.repository, this.uid) : super(const ImpactState(loading: true)) {
    _projects = repository.watchProjects(uid).listen(
      (projects) => emit(state.copyWith(projects: projects, loading: false)),
      onError: (_) => emit(state.copyWith(
        loading: false,
        error: 'تعذر تحميل المشاريع',
      )),
    );
    _stats = repository.watchStats(uid).listen(
      (stats) => emit(state.copyWith(stats: stats)),
      onError: (_) {},
    );
    _duas = repository.watchDuas().listen(
      (duas) => emit(state.copyWith(duas: duas)),
      onError: (_) {},
    );
  }

  Future<void> contribute(ImpactProject project) async {
    try {
      // ننتظر نجاح Firestore أولًا حتى لا يظهر تقدم غير محفوظ.
      await repository.contribute(uid, project);

      // بعد النجاح نحدّث الـ state فورًا، فيتحدث الـ progress bar مباشرة.
      final updatedProjects = state.projects.map((item) {
        if (item.id != project.id) return item;
        return item.copyWith(progress: item.progress + 1);
      }).toList();

      emit(state.copyWith(
        projects: updatedProjects,
        stats: state.stats.copyWith(
          charitableActions: state.stats.charitableActions + 1,
        ),
        error: null,
      ));
    } catch (_) {
      emit(state.copyWith(error: 'تعذر تسجيل المساهمة'));
    }
  }

  @override
  Future<void> close() {
    _projects?.cancel();
    _stats?.cancel();
    _duas?.cancel();
    return super.close();
  }
}
