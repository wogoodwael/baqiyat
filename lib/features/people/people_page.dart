import 'package:athar/core/helper/show_thanks.dart';
import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/features/home/widgets/person_card.dart';
import 'package:flutter/material.dart';

class PeoplePage extends StatelessWidget {
  final List<Person> people;
  final void Function(Person) onPray;
  final VoidCallback onAdd;
  final void Function(Person) onOpen;
  const PeoplePage(
      {super.key,
      required this.people,
      required this.onPray,
      required this.onAdd,
      required this.onOpen});
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(20), children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('أحبتي',
              style: TextStyle(
                  fontSize: 27, fontWeight: FontWeight.bold, color: forest)),
          IconButton(
              onPressed: onAdd,
              icon: const Icon(Icons.add_circle, color: forest, size: 30))
        ]),
        const SizedBox(height: 8),
        const Text('كل دعاء يصل إليهم كهدية منك.',
            style: TextStyle(color: Color(0xFF718078))),
        const SizedBox(height: 20),
        ...people.map((p) => PersonCard(
            person: p,
            onTap: () => onOpen(p),
            onPray: () {
              onPray(p);
              showThanks(context);
            }))
      ]);
}
