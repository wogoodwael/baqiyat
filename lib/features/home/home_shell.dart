import 'package:athar/core/helper/open_person.dart';
import 'package:athar/core/helper/show_add_person.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/features/home/data/repositories/people_repository.dart';
import 'package:athar/features/home/presentation/cubit/people_cubit.dart';
import 'package:athar/features/home/presentation/cubit/people_state.dart';
import 'package:athar/features/home/home_page.dart';
import 'package:athar/features/impact/data/repositories/impact_repository.dart';
import 'package:athar/features/impact/presentation/cubit/impact_cubit.dart';
import 'package:athar/features/impact/impact_page.dart';
import 'package:athar/features/people/people_page.dart';
import 'package:athar/features/settings/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeShell extends StatefulWidget {
  final String uid;
  const HomeShell({super.key, required this.uid});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0, prayersToday = 0;
  @override
  Widget build(BuildContext context) => MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (_) => PeopleCubit(PeopleRepository(), widget.uid)),
            BlocProvider(
                create: (_) => ImpactCubit(ImpactRepository(), widget.uid))
          ],
          child:
              BlocBuilder<PeopleCubit, PeopleState>(builder: (context, state) {
            final people = state is PeopleLoaded ? state.people : <Person>[];
            if (state is PeopleLoading || state is PeopleInitial)
              return const Scaffold(
                  body: Center(child: CircularProgressIndicator()));
            if (state is PeopleFailure)
              return Scaffold(body: Center(child: Text(state.message)));
            void pray(Person p) {
              context.read<PeopleCubit>().pray(p);
              setState(() => prayersToday++);
            }

            void add() => showAddPerson(
                context, (p) => context.read<PeopleCubit>().addPerson(p));
            final pages = [
              HomePage(
                  people: people,
                  dailyDuas: context
                      .read<ImpactCubit>()
                      .state
                      .duas
                      .map((d) => d.text)
                      .toList(),
                  prayersToday: prayersToday,
                  onPray: pray,
                  onAdd: add,
                  onNavigate: (i) => setState(() => index = i),
                  onOpen: (p) => openPerson(context, p,
                      onPray: (_) => pray(p), onSave: (updated) => context.read<PeopleCubit>().savePerson(updated))),
              PeoplePage(
                  people: people,
                  onPray: pray,
                  onAdd: add,
                  onOpen: (p) => openPerson(context, p,
                      onPray: (_) => pray(p), onSave: (updated) => context.read<PeopleCubit>().savePerson(updated))),
              ImpactPage(prayersToday: prayersToday, people: people, onPray: pray, onQuranRead: (p) => context.read<PeopleCubit>().quranRead(p)),
              SettingsPage(
                  people: people,
                  onToggle: (p, v) =>
                      context.read<PeopleCubit>().toggleReminder(p, v))
            ];
            return Directionality(
                textDirection: TextDirection.rtl,
                child: Scaffold(
                  
                    body: SafeArea(child: pages[index]),
                    bottomNavigationBar: NavigationBar(
                        selectedIndex: index,
                        onDestinationSelected: (v) => setState(() => index = v),
                        destinations: const [
                          NavigationDestination(
                              icon: Icon(Icons.home_outlined),
                              selectedIcon: Icon(Icons.home),
                              label: 'الرئيسية'),
                          NavigationDestination(
                              icon: Icon(Icons.favorite_outline),
                              selectedIcon: Icon(Icons.favorite),
                              label: 'أحبتي'),
                          NavigationDestination(
                              icon: Icon(Icons.spa_outlined),
                              selectedIcon: Icon(Icons.spa),
                              label: 'أثري'),
                          NavigationDestination(
                              icon: Icon(Icons.tune),
                              selectedIcon: Icon(Icons.tune),
                              label: 'الإعدادات')
                        ])));
          }));
}
