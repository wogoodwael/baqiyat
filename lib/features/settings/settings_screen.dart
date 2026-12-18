import 'package:athar/core/helper/show_top_snack_bar.dart';
import 'package:athar/core/notification/notification_services.dart';
import 'package:athar/core/theme/app_colors.dart';
import 'package:athar/features/auth/login/login_screen.dart';
import 'package:athar/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:athar/features/auth/presentation/cubit/auth_state.dart';
import 'package:athar/features/home/data/models/person_model.dart';
import 'package:athar/splash.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsPage extends StatefulWidget {
  final List<Person> people;
  final void Function(Person, bool) onToggle;

  const SettingsPage({super.key, required this.people, required this.onToggle});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TimeOfDay? _reminderTime;

  @override
  void initState() {
    super.initState();
    _loadReminderTime();
  }

  // Get current user's UID safely, null if not logged in.
  String? get currentUserId {
    final user = FirebaseAuth.instance.currentUser;
    return user?.uid;
  }

  Future<void> _loadReminderTime() async {
    final uid = currentUserId;
    if (uid != null) {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('settings')
          .doc('notifications')
          .get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        final hour = data['hour'];
        final minute = data['minute'];
        if (hour != null && minute != null) {
          setState(() {
            _reminderTime = TimeOfDay(hour: hour, minute: minute);
          });
        }
      }
    }
  }

  Future<void> _pickTimeAndSchedule(BuildContext context) async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _reminderTime ?? const TimeOfDay(hour: 19, minute: 30),
    );
    if (selected != null) {
      await NotificationService.scheduleDaily(
        hour: selected.hour,
        minute: selected.minute,
        personNames: widget.people
            .where((p) => p.reminder)
            .map((p) => p.name)
            .toList(),
      );

      final uid = currentUserId;
      if (uid != null) {
        final settingsRef = FirebaseFirestore.instance
            .collection('users')
            .doc(uid)
            .collection('settings')
            .doc('notifications');

        await settingsRef.set({
          'enabled': true,
          'hour': selected.hour,
          'minute': selected.minute,
        }, SetOptions(merge: true));
        setState(() {
          _reminderTime = selected;
        });
      } else {
        showTopSnackBar('لم يتم العثور على حساب المستخدم!', context);
      }
    }
  }

  Future<void> _cancelDaily(BuildContext context) async {
    await NotificationService.cancelDaily();

    final uid = currentUserId;
    if (uid != null) {
      final settingsRef = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('settings')
          .doc('notifications');

      await settingsRef.set({
        'enabled': false,
      }, SetOptions(merge: true));
      setState(() {
        _reminderTime = null;
      });
    } else {
      showTopSnackBar('لم يتم العثور على حساب المستخدم!', context);
    }
  }

  String _reminderSubtitle() {
    if (_reminderTime == null) {
      return 'لم يتم ضبط التذكير اليومي بعد';
    }
    // Format hour/minute in Arabic-friendly format (24-hour)
    final hour = _reminderTime!.hour.toString().padLeft(2, '0');
    final minute = _reminderTime!.minute.toString().padLeft(2, '0');
    return 'تذكير يومي في $hour:$minute';
  }

  Future<void> _showDeleteAccountDialog(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('حذف الحساب'),
        content: const Text(
            'هل أنت متأكد أنك تريد حذف حسابك نهائيًا؟ هذا الإجراء لا يمكن التراجع عنه.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      try {
        await context.read<AuthCubit>().deleteAccount();
        Navigator.pushAndRemoveUntil(context,
            MaterialPageRoute(builder: (_) => SplashScreen()), (_) => false);
      } catch (e) {
        showTopSnackBar('تعذر حذف الحساب. حاول مرة أخرى.', context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isGuest = state is AuthGuest;

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('الإعدادات',
                style: TextStyle(
                    fontSize: 27, fontWeight: FontWeight.bold, color: forest)),
            const SizedBox(height: 20),
            Card(
              elevation: 0,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.notifications_none),
                    title: const Text('تذكير الدعاء'),
                    subtitle: Text(_reminderSubtitle()),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.access_time, color: forest),
                          tooltip: 'تحديد وقت التذكير',
                          onPressed: () => _pickTimeAndSchedule(context),
                        ),
                        IconButton(
                          icon: const Icon(Icons.cancel, color: forest),
                          tooltip: 'إلغاء التذكير اليومي',
                          onPressed: () => _cancelDaily(context),
                        ),
                      ],
                    ),
                  ),
                  ...widget.people.map(
                    (p) => SwitchListTile(
                      value: p.reminder,
                      onChanged: (v) async {
                        widget.onToggle(p, v);
                        // إعادة جدولة فورية عشان التفعيل/الإيقاف يسري من النهاردة.
                        final time = _reminderTime;
                        if (time != null) {
                          final names = widget.people
                              .where((x) =>
                                  identical(x, p) ? v : x.reminder)
                              .map((x) => x.name)
                              .toList();
                          await NotificationService.scheduleDaily(
                            hour: time.hour,
                            minute: time.minute,
                            personNames: names,
                          );
                        }
                      },
                      secondary:
                          const Icon(Icons.favorite_border, color: forest),
                      title: Text(p.name),
                      subtitle: const Text('تذكير الدعاء لهذا الشخص'),
                    ),
                  ),
                  const Divider(),
                  if (isGuest)
                    ListTile(
                        leading: const Icon(Icons.login, color: forest),
                        title: const Text('تسجيل الدخول'),
                        onTap: () => Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (_) => LoginScreen()),
                            (_) => false))
                  else ...[
                    // Logout button (calls signOut from AuthCubit)
                    ListTile(
                        leading: const Icon(Icons.logout, color: forest),
                        title: const Text('تسجيل الخروج'),
                        onTap: () {
                          context.read<AuthCubit>().signOut();
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => LoginScreen()),
                              (_) => false);
                        }),
                    // Delete account button
                    ListTile(
                      leading:
                          const Icon(Icons.delete_forever, color: Colors.red),
                      title: const Text(
                        'حذف الحساب نهائيًا',
                        style: TextStyle(color: Colors.red),
                      ),
                      onTap: () => _showDeleteAccountDialog(context),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
