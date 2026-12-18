import 'dart:convert';
import 'dart:typed_data';

import 'package:athar/core/helper/show_thanks.dart';
import 'package:athar/core/notification/daily_duas.dart';
import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/core/widgets/islamic_pattern.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/features/people/widgets/state_box.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

class PersonDetails extends StatefulWidget {
  final Person person;
  final VoidCallback onPray;
  final void Function(Person) onSave;
  const PersonDetails(
      {super.key,
      required this.person,
      required this.onPray,
      required this.onSave});

  @override
  State<PersonDetails> createState() => _PersonDetailsState();
}

class _PersonDetailsState extends State<PersonDetails> {
  late Person person = widget.person;
  int duaOffset = 0;

  Uint8List? get photoBytes {
    final data = person.photoBase64;
    if (data == null || data.isEmpty) return null;
    try {
      return base64Decode(data);
    } catch (_) {
      return null;
    }
  }

  Future<void> pickPhoto() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 600,
      maxHeight: 600,
      imageQuality: 70,
    );
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    final updated = person.copyWith(photoBase64: base64Encode(bytes));
    setState(() => person = updated);
    widget.onSave(updated);
  }

  void shareDua() {
    final dua = duaForDay(
      personName: person.name,
      date: DateTime.now().add(Duration(days: duaOffset)),
    );
    Share.share(
      'ادعوا معايا لـ${person.name} 🤲\n$dua\n\n'
      'تطبيق باقِيات بيفكرك تدعي كل يوم لحد غالي عليك:\n'
      'https://play.google.com/store/apps/details?id=com.baqiyat.app\n'
      'https://apps.apple.com/eg/app/id6803129025',
    );
  }

  @override
  Widget build(BuildContext context) {
    final dua = duaForDay(
      personName: person.name,
      date: DateTime.now().add(Duration(days: duaOffset)),
    );
    final photo = photoBytes;
    return Scaffold(
      appBar: AppBar(title: const Text('صفحة الأثر')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Center(
          child: Stack(children: [
            CircleAvatar(
              radius: 52,
              backgroundColor: const Color(0xFFD9EBDD),
              backgroundImage: photo == null ? null : MemoryImage(photo),
              child: photo == null
                  ? Text(person.initial,
                      style: const TextStyle(
                          fontSize: 34,
                          color: forest,
                          fontWeight: FontWeight.bold))
                  : null,
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: IconButton.filled(
                onPressed: pickPhoto,
                icon: const Icon(Icons.photo_camera, size: 18),
                tooltip: 'إضافة صورة',
              ),
            ),
          ]),
        ),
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
            decoration: BoxDecoration(
                color: forest, borderRadius: BorderRadius.circular(24)),
            child: Stack(children: [
              const Positioned.fill(
                  child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(24)),
                      child: IslamicPattern(opacity: 0.18))),
              Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(children: [
              const Text('دعاء اليوم',
                  style: TextStyle(color: Color(0xFFC8DCC8))),
              const SizedBox(height: 12),
              Text(dua,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 18, height: 1.7)),
              const SizedBox(height: 18),
              Wrap(spacing: 10, alignment: WrapAlignment.center, children: [
                FilledButton.icon(
                    onPressed: () {
                      widget.onPray();
                      showThanks(context);
                    },
                    icon: const Icon(Icons.favorite),
                    label: const Text('دعيت')),
                OutlinedButton.icon(
                    onPressed: () => setState(() => duaOffset++),
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    label: const Text('دعاء تاني',
                        style: TextStyle(color: Colors.white))),
                OutlinedButton.icon(
                    onPressed: shareDua,
                    icon: const Icon(Icons.share, color: Colors.white),
                    label: const Text('شارك الدعوة',
                        style: TextStyle(color: Colors.white))),
              ]),
                  ])),
            ])),
        const SizedBox(height: 24),
        Row(children: [
          Expanded(
              child:
                  StatBox(label: 'إجمالي الدعاء', value: '${person.prayers}')),
          Expanded(
              child: StatBox(
                  label: 'التذكير', value: person.reminder ? 'مفعّل' : 'متوقف')),
          Expanded(
              child: StatBox(
                  label: 'قراءة قرآن', value: '${person.quranReads}'))
        ]),
      ]),
    );
  }
}
