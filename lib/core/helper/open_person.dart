  import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/features/people/person_details.dart';
import 'package:flutter/material.dart';

void openPerson(
  BuildContext context,
  Person p, {
  required void Function(Person) onPray,
  required void Function(Person) onSave,
}) =>
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Directionality(
          textDirection: TextDirection.rtl,
          child: PersonDetails(
              person: p, onPray: () => onPray(p), onSave: () => onSave(p)),
        ),
      ),
    );

             
