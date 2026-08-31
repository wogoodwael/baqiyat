# athar

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Firebase + Cubit Architecture

تم نقل المصادقة إلى `AuthRepository` و`AuthCubit`، ونقل بيانات الأشخاص إلى `PeopleRepository` و`PeopleCubit`. كل مستخدم يملك بياناته داخل المسار `users/{uid}/people` في Cloud Firestore.

### إعداد Firebase

1. من Firebase Console افتح **Authentication → Sign-in method** ثم فعّل **Email/Password**.
2. أنشئ Cloud Firestore Database.
3. انسخ محتوى `firestore.rules` إلى تبويب **Firestore Database → Rules** ثم انشر القواعد.
4. من مجلد المشروع شغّل:

```bash
flutter pub get
flutter run
```

ملفات `android/app/google-services.json` و`ios/Runner/GoogleService-Info.plist` و`lib/firebase_options.dart` موجودة بالفعل في المشروع المرفق. يجب عدم رفع هذه الملفات إلى مستودع عام إذا كانت إعدادات Firebase الخاصة بالمشروع غير مخصصة للنشر العام.

### البنية

```text
lib/features/auth/data/repositories/auth_repository.dart
lib/features/auth/presentation/cubit/auth_cubit.dart
lib/features/auth/presentation/cubit/auth_state.dart
lib/features/home/data/repositories/people_repository.dart
lib/features/home/presentation/cubit/people_cubit.dart
lib/features/home/presentation/cubit/people_state.dart
```

تسجيل الدخول والتسجيل وإعادة تعيين كلمة المرور أصبحت عمليات Firebase حقيقية. إضافة الشخص، زيادة عدد الدعوات، وتغيير حالة التذكير أصبحت عمليات Firestore مرتبطة بحساب المستخدم الحالي.

## Impact Projects, Duas, and Progress

تم ربط شاشة «أثري» ببيانات Firestore بدل القيم الثابتة. المشاريع العامة موجودة في collection باسم `projects`. تقدم كل مستخدم منفصل داخل `users/{uid}/projectProgress/{projectId}`، وإحصائية الشهر داخل `users/{uid}/stats/{YYYY-MM}`.

عند الضغط على «ساهمي الآن»، ينفذ التطبيق Batch Write واحدة تزيد تقدم المشروع بمقدار واحد وتزيد `charitableActions` للشهر الحالي بمقدار واحد. أما Collection `duas` فهي مخصصة للأدعية العامة ويمكن استخدامها لاحقًا في شاشة مكتبة الأدعية.

ملف `firestore_seed.json` يحتوي على بيانات تجريبية جاهزة. من Firebase Console أنشئي مستندين داخل `projects` بالمعرّفات `water_for_father` و`quran_mosque`، وانسخي الحقول الموجودة في الملف. ويمكنك إنشاء Collection `duas` وإضافة المستند التجريبي الموجود في نفس الملف.

> مهم: لا تضعي `progress` داخل مستند المشروع العام، لأن التقدم يجب أن يكون منفصلًا لكل مستخدم. التطبيق يضعه تلقائيًا داخل `users/{uid}/projectProgress/{projectId}`.
