import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:flutter/material.dart';

class PersonCard extends StatelessWidget {
  final Person person;
  final VoidCallback onTap, onPray;
  const PersonCard(
      {super.key,
      required this.person,
      required this.onTap,
      required this.onPray});
  @override
  Widget build(BuildContext context) => Card(
      elevation: 0,
      color:creamLight,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
          onTap: onTap,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          leading: CircleAvatar(
              backgroundColor: const Color(0xFFD9EBDD),
              child: Text(person.initial,
                  style: const TextStyle(
                      color: forest, fontWeight: FontWeight.bold))),
          title: Text(person.name,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, color: forest)),
          subtitle: Text('${person.relation} • ${person.prayers} دعاء',
              style: const TextStyle(fontSize: 12)),
          trailing: IconButton(
              onPressed: onPray,
              icon: const Icon(Icons.favorite_border, color: forest))));
}
