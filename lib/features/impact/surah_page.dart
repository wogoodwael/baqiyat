import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart';

/// صفحة قراءة سورة كاملة من باكدج quran، وإهداؤها للمتوفى.
class SurahPage extends StatelessWidget {
  final int surahNumber;
  final Person? person;
  final void Function(Person)? onRead;
  const SurahPage(
      {super.key, required this.surahNumber, this.person, this.onRead});

  @override
  Widget build(BuildContext context) {
    final verseCount = getVerseCount(surahNumber);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text('سورة ${getSurahNameArabic(surahNumber)}')),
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
            child: Column(children: [
              if (surahNumber != 1 && surahNumber != 9)
                const Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Text(basmala,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.amiri(fontSize: 24, color: forest)),
                ),
              Text(
                List.generate(verseCount,
                        (i) => getVerse(surahNumber, i + 1, verseEndSymbol: true))
                    .join(' '),
                textAlign: TextAlign.center,
                style: GoogleFonts.amiri(
                    fontSize: 24, height: 2.2, color: forest),
              ),
            ]),
          ),
          const SizedBox(height: 24),
          if (person != null && onRead != null)
            FilledButton.icon(
              onPressed: () {
                onRead!(person!);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('تقبّل الله، أهديتها إلى ${person!.name}')));
                Navigator.pop(context);
              },
              icon: const Icon(Icons.favorite),
              label: Text('خلصت قراءة وأهديتها لـ${person!.name}'),
            ),
        ]),
      ),
    );
  }
}
