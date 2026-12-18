import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qcf_quran/qcf_quran.dart';
import 'package:quran/quran.dart' as q;

/// صفحة قراءة سورة كاملة بشكل المصحف (QCF)، وإهداؤها للمتوفى.
class SurahPage extends StatelessWidget {
  final int surahNumber;
  final Person? person;
  final void Function(Person)? onRead;
  const SurahPage(
      {super.key, required this.surahNumber, this.person, this.onRead});

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
              title: Text('سورة ${q.getSurahNameArabic(surahNumber)}')),
          body: ListView(padding: const EdgeInsets.all(20), children: [
            if (person != null)
              Text('قراءة وإهداء إلى ${person!.name}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF718078))),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: const Color(0xFFFFFBF0),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFE3D5B8))),
              child: QcfVerses(
                surahNumber: surahNumber,
                firstVerse: 1,
                lastVerse: q.getVerseCount(surahNumber),
                sp: 1.sp,
                h: 1.h,
              ),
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
