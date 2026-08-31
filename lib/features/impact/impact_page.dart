import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/impact/presentation/cubit/impact_cubit.dart';
import 'package:athar/features/impact/presentation/cubit/impact_state.dart';
import 'package:athar/features/project/project_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImpactPage extends StatelessWidget {
  final int prayersToday;
  const ImpactPage({super.key, required this.prayersToday});
  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ImpactCubit, ImpactState>(builder: (context, state) {
        if (state.loading && state.projects.isEmpty)
          return const Center(child: CircularProgressIndicator());
        if (state.error != null && state.projects.isEmpty)
          return Center(child: Text(state.error!));
        return ListView(padding: const EdgeInsets.all(20), children: [
          const Text('أثري',
              style: TextStyle(
                  fontSize: 27, fontWeight: FontWeight.bold, color: forest)),
          const SizedBox(height: 6),
          const Text('أعمال بسيطة… وأجر مستمر',
              style: TextStyle(color: Color(0xFF718078))),
          const SizedBox(height: 22),
          Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                  color: forest, borderRadius: BorderRadius.circular(24)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('حصيلة أثرك هذا الشهر',
                        style: TextStyle(color: Color(0xFFC8DCC8))),
                    const SizedBox(height: 10),
                    Text('${state.stats.prayers + prayersToday}',
                        style: const TextStyle(
                            fontSize: 42,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                    Text('دعاءً و ${state.stats.charitableActions} أعمال خيرية',
                        style: const TextStyle(color: Colors.white))
                  ])),
          const SizedBox(height: 24),
          const Text('مشاريع أستطيع إكمالها',
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: forest)),
          const SizedBox(height: 12),
          if (state.projects.isEmpty)
            const Text('لا توجد مشاريع مضافة حاليًا')
          else
            ...state.projects.map((p) => ProjectCard(
                project: p,
                onContribute: () => context.read<ImpactCubit>().contribute(p)))
        ]);
      });
}
