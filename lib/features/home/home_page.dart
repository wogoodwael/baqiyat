import 'package:athar/core/helper/show_thanks.dart';
import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/core/widgets/islamic_pattern.dart';
import 'package:athar/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:athar/features/auth/presentation/cubit/auth_state.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/features/home/widgets/person_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  final List<Person> people;
  final List<String> dailyDuas;
  final int prayersToday;
  final void Function(Person) onPray;
  final VoidCallback onAdd;
  final void Function(Person) onOpen;
  const HomePage(
      {super.key,
      required this.people,
      this.dailyDuas = const [],
      required this.prayersToday,
      required this.onPray,
      required this.onAdd,
      required this.onOpen});
  String? getTodayDua() {
    if (dailyDuas.isEmpty) return null;
    final start = DateTime(DateTime.now().year);
    final day = DateTime.now().difference(start).inDays;
    return dailyDuas[day % dailyDuas.length];
  }

  @override
  Widget build(BuildContext context) {
    final dua = getTodayDua();
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        // Show user name if authenticated, otherwise fallback to generic greeting
        String userName = '';
        if (state is AuthAuthenticated) {
          userName = '${state.user.email?.split("@gmail.com").first} ';
        }
        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.nightlight_round, color: gold, size: 28),
              SizedBox(width: 8),
              Text('باقِيات',
                  style: TextStyle(
                      color: forest,
                      fontSize: 34,
                      fontWeight: FontWeight.bold)),
            ]),
            const Center(
                child: Text('تذكير يومي بالدعاء لمن تحب',
                    style: TextStyle(color: Color(0xFF6D7B73), fontSize: 15))),
            const SizedBox(height: 8),
            Center(
                child: Text('أهلاً $userName، ما الأثر الذي ستتركينه اليوم؟',
                    style: const TextStyle(
                        color: forest,
                        fontSize: 17,
                        fontWeight: FontWeight.w600))),
            const SizedBox(height: 20),
            Container(
                decoration: BoxDecoration(
                    color: forest,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: gold, width: 1.5)),
                child: Stack(children: [
                  const Positioned.fill(
                      child: ClipRRect(
                          borderRadius: BorderRadius.all(Radius.circular(24)),
                          child: IslamicPattern(opacity: 0.18))),
                  Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('دعاء اليوم',
                          style: TextStyle(color: Color(0xFFC8DCC8))),
                      const SizedBox(height: 12),
                      Text(
                          dua ??
                              'اللهم اجعل هذا اليوم خيرًا وبركة، واغفر لمن نحب وارحمهم.',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              height: 1.7,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 18),
                      FilledButton.icon(
                          onPressed: people.isEmpty
                              ? null
                              : () {
                                  onPray(people.first);
                                  showThanks(context);
                                },
                          icon: const Icon(Icons.favorite_border),
                          label: const Text('دعوت له'))
                      ])),
                ])),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('أحبتي الذين أذكرهم اليوم',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: forest)),
              Text('$prayersToday دعاءً اليوم',
                  style: const TextStyle(
                      color: gold, fontWeight: FontWeight.bold))
            ]),
            const SizedBox(height: 12),
            ...people.take(3).map((p) => PersonCard(
                person: p, onTap: () => onOpen(p), onPray: () => onPray(p))),
            const SizedBox(height: 6),
            OutlinedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add),
                label: const Text('إضافة شخص جديد'))
          ],
        );
      },
    );
  }
}
