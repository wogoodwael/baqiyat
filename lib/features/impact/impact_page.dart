import 'package:athar/core/notification/daily_duas.dart';
import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:athar/features/impact/surah_page.dart';

/// صفحة أثري: أدعية وقراءة قرآن تهديها للمتوفى، من غير مساهمات مالية.
class ImpactPage extends StatefulWidget {
  final int prayersToday;
  final List<Person> people;
  final void Function(Person) onPray;
  final void Function(Person) onQuranRead;
  const ImpactPage(
      {super.key,
      required this.prayersToday,
      this.people = const [],
      required this.onPray, required this.onQuranRead});

  @override
  State<ImpactPage> createState() => _ImpactPageState();
}

class _ImpactPageState extends State<ImpactPage> {
  Person? selected;
  int duaOffset = 0;

  static const surahs = [
    ('الفاتحة', 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ۝ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ۝ الرَّحْمَٰنِ الرَّحِيمِ ۝ مَالِكِ يَوْمِ الدِّينِ ۝ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ ۝ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ ۝ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ'),
    ('يس', 'يس ۝ وَالْقُرْآنِ الْحَكِيمِ ۝ إِنَّكَ لَمِنَ الْمُرْسَلِينَ ۝ عَلَىٰ صِرَاطٍ مُّسْتَقِيمٍ'),
    ('الملك', 'تَبَارَكَ الَّذِي بِيَدِهِ الْمُلْكُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ ۝ الَّذِي خَلَقَ الْمَوْتَ وَالْحَيَاةَ لِيَبْلُوَكُمْ أَيُّكُمْ أَحْسَنُ عَمَلًا'),
    ('الإخلاص', 'قُلْ هُوَ اللَّهُ أَحَدٌ ۝ اللَّهُ الصَّمَدُ ۝ لَمْ يَلِدْ وَلَمْ يُولَدْ ۝ وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ'),
    ('الفلق', 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ۝ مِن شَرِّ مَا خَلَقَ ۝ وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ'),
    ('الناس', 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ ۝ مَلِكِ النَّاسِ ۝ إِلَٰهِ النَّاسِ ۝ مِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ'),
  ];

  @override
  Widget build(BuildContext context) {
    final person = selected ??
        (widget.people.isNotEmpty ? widget.people.first : null);
    final name = person?.name ?? 'من نحب';
    final duas = List.generate(
      5,
      (i) => duaForDay(
        personName: name,
        date: DateTime.now().add(Duration(days: duaOffset + i)),
      ),
    );
    return ListView(padding: const EdgeInsets.all(20), children: [
      const Text('أثري',
          style: TextStyle(
              fontSize: 27, fontWeight: FontWeight.bold, color: forest)),
      const SizedBox(height: 6),
      const Text('دعاء وقرآن يصل إليهم… من غير ما تدفع حاجة',
          style: TextStyle(color: Color(0xFF718078))),
      const SizedBox(height: 22),
      if (widget.people.length > 1)
        Wrap(
          spacing: 8,
          children: widget.people
              .map((p) => ChoiceChip(
                    label: Text(p.name),
                    selected: person?.id == p.id,
                    onSelected: (_) => setState(() => selected = p),
                  ))
              .toList(),
        ),
      const SizedBox(height: 16),
      Text('أدعية لـ$name',
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: forest)),
      const SizedBox(height: 12),
      ...duas.map((dua) => Card(
            elevation: 0,
            child: ListTile(
              leading: const Icon(Icons.favorite_border, color: forest),
              title: Text(dua, style: const TextStyle(height: 1.6)),
              trailing: IconButton(
                icon: const Icon(Icons.share),
                onPressed: () => Share.share('ادعوا معايا لـ$name 🤲\n$dua'),
              ),
            ),
          )),
      OutlinedButton.icon(
        onPressed: () => setState(() => duaOffset += 5),
        icon: const Icon(Icons.refresh),
        label: const Text('أدعية تانية'),
      ),
      const SizedBox(height: 24),
      const Text('اقرأ قرآن وأهديه لهم',
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: forest)),
      const SizedBox(height: 12),
      ...surahs.map((s) => Card(
            elevation: 0,
            child: ListTile(
              leading: const Icon(Icons.menu_book_outlined, color: forest),
              title: Text('سورة ${s.$1}'),
              subtitle: const Text('اضغطي للقراءة كاملة'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SurahPage(
                    title: s.$1,
                    text: s.$2,
                    person: person,
                    onRead: widget.onQuranRead,
                  ),
                ),
              ),
            ),
          )),
                ),
                if (person != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: FilledButton.icon(
                      onPressed: () => widget.onPray(person),
                      icon: const Icon(Icons.favorite),
                      label: Text('أهديتها لـ${person.name}'),
                    ),
                  ),
              ],
            ),
          )),
    ]);
  }
}
