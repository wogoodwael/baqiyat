import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:athar/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:athar/features/auth/presentation/cubit/auth_state.dart';

Future<void> showAddPerson(
    BuildContext context, void Function(Person) onAdd) async {
  final authState = context.read<AuthCubit>().state;

  // If the user is a guest, force them to login
  if (authState is AuthGuest) {
    // Show a dialog telling the guest to log in
    await showDialog(
      context: context,
      builder: (sheetContext) => AlertDialog(
        title: const Text('تسجيل الدخول مطلوب'),
        content: const Text('يرجى تسجيل الدخول لإضافة أشخاص جدد وحفظ أثر دعائك.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(sheetContext).pop();
            },
            child: const Text('حسناً'),
          ),
        ],
      ),
    );
    return;
  }

  final name = TextEditingController();
  final relation = TextEditingController(text: 'رحمه الله');
  final result = await showModalBottomSheet<Person>(
    context: context,
    isScrollControlled: true,
    backgroundColor: cream,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.fromLTRB(
          22, 22, 22, MediaQuery.of(sheetContext).viewInsets.bottom + 22),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'إضافة شخص عزيز',
            style: TextStyle(
                fontSize: 21, fontWeight: FontWeight.bold, color: forest),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: name,
            decoration: const InputDecoration(
                labelText: 'الاسم', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: relation,
            decoration: const InputDecoration(
                labelText: 'صلة القرابة', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                final value = name.text.trim();
                if (value.isNotEmpty) {
                  Navigator.pop(
                      sheetContext,
                      Person(
                        name: value,
                        relation: relation.text.trim(),
                        initial: value.substring(0, 1),
                      ));
                }
              },
              child: const Text('حفظ وإضافة'),
            ),
          ),
        ],
      ),
    ),
  );
  if (result != null) {
    onAdd(result);
  }
}
