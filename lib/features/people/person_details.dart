import 'package:athar/core/helper/show_thanks.dart';
import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/features/people/widgets/state_box.dart';
import 'package:flutter/material.dart';

class PersonDetails extends StatelessWidget {
  final Person person;
  final VoidCallback onPray, onSave;
  const PersonDetails(
      {super.key,
      required this.person,
      required this.onPray,
      required this.onSave});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('صفحة الأثر')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        CircleAvatar(
            radius: 42,
            backgroundColor: const Color(0xFFD9EBDD),
            child: Text(person.initial,
                style: const TextStyle(
                    fontSize: 30, color: forest, fontWeight: FontWeight.bold))),
        const SizedBox(height: 14),
        Center(
            child: Text(person.name,
                style: const TextStyle(
                    fontSize: 23, fontWeight: FontWeight.bold, color: forest))),
        Center(
            child: Text(person.relation,
                style: const TextStyle(color: Color(0xFF718078)))),
        const SizedBox(height: 24),
        Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
                color: forest, borderRadius: BorderRadius.circular(24)),
            child: Column(children: [
              const Text(
                  'اللهم آنس وحشته، وارحم غربته، واجعل قبره روضة من رياض الجنة.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white, fontSize: 18, height: 1.7)),
              const SizedBox(height: 18),
              FilledButton.icon(
                  onPressed: () {
                    onPray();
                    showThanks(context);
                  },
                  icon: const Icon(Icons.favorite),
                  label: const Text('دعاء الآن'))
            ])),
        const SizedBox(height: 24),
        Row(children: [
          Expanded(
              child:
                  StatBox(label: 'إجمالي الدعاء', value: '${person.prayers}')),
          Expanded(
              child: StatBox(
                  label: 'التذكير', value: person.reminder ? 'مفعّل' : 'متوقف'))
        ]),
        const SizedBox(height: 18),
        const Text('أثر مستمر',
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: forest)),
        const SizedBox(height: 10),
        Card(
            elevation: 0,
            child: ListTile(
                leading: const CircleAvatar(
                    backgroundColor: Color(0xFFFFF4D8),
                    child: Icon(Icons.water_drop_outlined, color: gold)),
                title: const Text('سقيا ماء باسمه'),
                subtitle: const Text('ساهمي في استمرار الأجر'),
                trailing: const Icon(Icons.chevron_left)))
      ]));
}
