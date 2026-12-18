import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:flutter/material.dart';

/// صفحة قراءة سورة كاملة، وإهداؤها للمتوفى.
class SurahPage extends StatelessWidget {
  final String title;
  final String text;
  final Person? person;
  final void Function(Person)? onRead;
  const SurahPage(
      {super.key,
      required this.title,
      required this.text,
      this.person,
      this.onRead});

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(title: Text('سورة $title')),
          body: ListView(padding: const EdgeInsets.all(24), children: [
            if (person != null)
              Text('قراءة وإهداء إلى ${person!.name}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF718078))),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                  color: const Color(0xFFF7F3E8),
                  borderRadius: BorderRadius.circular(24)),
              child: Text(text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 22, height: 2.1, color: forest)),
            ),
            const SizedBox(height: 24),
            if (person != null && onRead != null)
              FilledButton.icon(
                onPressed: () {
                  onRead!(person!);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content:
                          Text('تقبّل الله، أهديتها إلى ${person!.name}')));
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.favorite),
                label: Text('خلصت قراءة وأهديتها لـ${person!.name}'),
              ),
          ]),
        ),
      );
}
