import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/impact/data/models/impact_project.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:athar/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:athar/features/auth/presentation/cubit/auth_state.dart';

class ProjectCard extends StatelessWidget {
  final ImpactProject project;
  final VoidCallback onContribute;
  const ProjectCard(
      {super.key, required this.project, required this.onContribute});

  Color get color {
    final value = int.tryParse(project.colorHex, radix: 16) ?? 0xFF6DA486;
    return Color(value | 0xFF000000);
  }

  IconData get icon => project.icon == 'menu_book'
      ? Icons.menu_book_outlined
      : Icons.water_drop_outlined;

  @override
  Widget build(BuildContext context) => Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  CircleAvatar(
                      backgroundColor: color.withOpacity(0.15),
                      child: Icon(icon, color: color)),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Text(project.title,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, color: forest))),
                  Text('${(project.percentage * 100).round()}%',
                      style: TextStyle(
                          color: color, fontWeight: FontWeight.bold))
                ]),
                if (project.description.isNotEmpty)
                  Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(project.description,
                          style: const TextStyle(
                              color: Color(0xFF718078), fontSize: 12))),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                    value: project.percentage,
                    color: color,
                    backgroundColor: color.withOpacity(0.12),
                    minHeight: 5),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton(
                    onPressed: project.percentage >= 1
                        ? null
                        : () {
                            final authState =
                                context.read<AuthCubit>().state;
                            if (authState is AuthGuest) {
                              showDialog(
                                context: context,
                                builder: (sheetContext) => AlertDialog(
                                  title: const Text('تسجيل الدخول مطلوب'),
                                  content: const Text(
                                      'يرجى تسجيل الدخول للمساهمة في هذا المشروع.'),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(sheetContext).pop();
                                      },
                                      child: const Text('حسنًا'),
                                    ),
                                  ],
                                ),
                              );
                              return;
                            }
                            onContribute();
                          },
                    child: Text(project.percentage >= 1 ? 'اكتمل' : 'ساهم الآن'),
                  ),
                )
              ])));
}
