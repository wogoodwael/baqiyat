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
    final first = people.isEmpty ? null : people.first;
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        String userName = '';
        if (state is AuthAuthenticated) {
          userName = state.user.email?.split('@gmail.com').first ?? '';
        }
        return ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          children: [
            Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                    color: forest, shape: BoxShape.circle),
                child: const Icon(Icons.nightlight_round,
                    color: Color(0xFFE3C878), size: 24),
              ),
              const SizedBox(width: 10),
              const Text('باقِيات',
                  style: TextStyle(
                      color: forest,
                      fontSize: 26,
                      fontWeight: FontWeight.bold)),
              const Spacer(),
              GestureDetector(
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('تذكير الدعاء'),
                    content: Text(people.isEmpty
                        ? 'ضيفي شخص عزيز واضبطي وقت التذكير من الإعدادات، وهيوصلك إشعار باسمه كل يوم.'
                        : 'التذكير اليومي شغال لـ${people.where((p) => p.reminder).length} من أحبتي. لتغيير الوقت ادخلي الإعدادات.'),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('تمام')),
                    ],
                  ),
                ),
                child: Stack(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                      color: creamLight,
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: gold.withValues(alpha: 0.35))),
                  child: const Icon(Icons.notifications_none,
                      color: forest, size: 24),
                ),
                Positioned(
                  top: 9,
                  left: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                        color: gold, shape: BoxShape.circle),
                  ),
                ),
                ]),
              ),
            ]),
            const SizedBox(height: 18),
            Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        userName.isEmpty
                            ? 'السلام عليكم،'
                            : 'السلام عليكم يا $userName،',
                        style: const TextStyle(
                            color: Color(0xFF6D7B73), fontSize: 14)),
                    const SizedBox(height: 2),
                    const Text('يومك مليء بالخير',
                        style: TextStyle(
                            color: forest,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                    color: creamLight,
                    shape: BoxShape.circle,
                    border: Border.all(color: gold.withValues(alpha: 0.4))),
                child: const Icon(Icons.nightlight_outlined,
                    color: gold, size: 26),
              ),
            ]),
            const SizedBox(height: 18),
            Container(
              decoration: BoxDecoration(
                  color: forest,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: gold, width: 1.4)),
              child: Stack(children: [
                const Positioned.fill(
                    child: ClipRRect(
                        borderRadius: BorderRadius.all(Radius.circular(26)),
                        child: IslamicPattern(opacity: 0.16))),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                  child: Column(children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: gold.withValues(alpha: 0.7))),
                      child: const Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.nightlight_round,
                            color: Color(0xFFE3C878), size: 15),
                        SizedBox(width: 6),
                        Text('دعاء اليوم',
                            style: TextStyle(
                                color: Color(0xFFE3C878),
                                fontSize: 13,
                                fontWeight: FontWeight.w600)),
                      ]),
                    ),
                    const SizedBox(height: 16),
                    Text(
                        dua ??
                            'اللهم اجعل هذا اليوم خيرًا وبركة، واغفر لمن نحب وارحمهم.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            height: 1.8,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 14),
                    Row(children: [
                      Expanded(
                          child:
                              Divider(color: gold.withValues(alpha: 0.55))),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Icon(Icons.diamond_outlined,
                            color: gold, size: 14),
                      ),
                      Expanded(
                          child:
                              Divider(color: gold.withValues(alpha: 0.55))),
                    ]),
                    const SizedBox(height: 10),
                    Text(
                        first == null
                            ? '— دعاء لمن تحب —'
                            : '— دعاء لـ${first.name} —',
                        style: const TextStyle(
                            color: Color(0xFFC8DCC8), fontSize: 13)),
                    const SizedBox(height: 16),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          FilledButton.icon(
                            onPressed: first == null
                                ? null
                                : () {
                                    onPray(first);
                                    showThanks(context);
                                  },
                            style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFFD9A94A),
                                foregroundColor: forest,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 22, vertical: 10),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(22))),
                            icon: const Icon(Icons.favorite_border, size: 18),
                            label: const Text('آمين',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          Text(
                              prayersToday > 0
                                  ? '$prayersToday مرة اليوم'
                                  : 'ابدئي دعاء اليوم',
                              style: const TextStyle(
                                  color: Color(0xFFC8DCC8), fontSize: 13)),
                        ]),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 22),
            Row(children: [
              const _Feature(
                  icon: Icons.notifications_none,
                  title: 'تذكير يومي',
                  subtitle: 'لا يفوتك الدعاء'),
              const _Feature(
                  icon: Icons.menu_book_outlined,
                  title: 'أدعية متنوعة',
                  subtitle: 'لمن تحب'),
              _Feature(
                  icon: Icons.favorite_border,
                  title: 'متابعة الاستمرارية',
                  subtitle: people.isEmpty
                      ? 'أضيفي أحبتك'
                      : '${people.length} من أحبتك'),
            ]),
            const SizedBox(height: 20),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                  color: creamLight,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: gold.withValues(alpha: 0.35))),
              child: Row(children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('الدعاء القادم',
                          style: TextStyle(
                              color: forest,
                              fontSize: 17,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 3),
                      Text(
                          first == null
                              ? 'أضيفي أول شخص تحبي تفتكريه بالدعاء'
                              : 'لـ${first.name} • ${first.relation}',
                          style: const TextStyle(
                              color: Color(0xFF6D7B73), fontSize: 13)),
                    ],
                  ),
                ),
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: gold, width: 2)),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('$prayersToday',
                            style: const TextStyle(
                                color: forest,
                                fontSize: 17,
                                fontWeight: FontWeight.bold)),
                        const Text('اليوم',
                            style: TextStyle(
                                color: Color(0xFF6D7B73), fontSize: 10)),
                      ]),
                ),
              ]),
            ),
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

class _Feature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _Feature(
      {required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Expanded(
        child: Column(children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
                color: Color(0xFFDDEBDD), shape: BoxShape.circle),
            child: Icon(icon, color: forest, size: 25),
          ),
          const SizedBox(height: 8),
          Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: forest, fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF6D7B73), fontSize: 11)),
        ]),
      );
}
