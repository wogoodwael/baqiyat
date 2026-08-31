import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;
  late final StreamSubscription<User?> _subscription;
  bool isGuest = false;

AuthCubit(this.repository) : super(AuthInitial()) {
    _subscription = repository.authStateChanges.listen((user) {
      if (user == null) {
        isGuest = false;
        emit(AuthUnauthenticated());
      } else if (user.isAnonymous) {
        isGuest = true;
        emit(AuthGuest());
      } else {
        isGuest = false;
        emit(AuthAuthenticated(user));
      }
    });
  }

  String _message(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return 'البريد الإلكتروني أو كلمة المرور غير صحيحة';
      case 'email-already-in-use':
        return 'هذا البريد مستخدم بالفعل';
      case 'weak-password':
        return 'كلمة المرور يجب ألا تقل عن 6 أحرف';
      case 'invalid-email':
        return 'أدخل بريدًا إلكترونيًا صحيحًا';
      default:
        return e.message ?? 'حدث خطأ أثناء تنفيذ العملية';
    }
  }

  Future<void> signIn(String email, String password) async {
    emit(AuthLoading());
    isGuest = false;
    try {
      await repository.signIn(email.trim(), password);
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_message(e)));
    }
  }

  Future<void> signUp(String email, String password) async {
    emit(AuthLoading());
    isGuest = false;
    try {
      await repository.signUp(email.trim(), password);
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_message(e)));
    }
  }

  Future<void> resetPassword(String email) async {
    try {
      await repository.sendPasswordResetEmail(email.trim());
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_message(e)));
    }
  }

  Future<void> signOut() async {
    isGuest = false;
    await repository.signOut();
  }

Future<void> continueAsGuest() async {
    if (state is AuthGuestLoading) return;

    emit(AuthGuestLoading());

    try {
      final credential = await repository.continueAsGuest();
      final user = credential.user;

      if (user == null) {
        emit(AuthFailure('تعذر إنشاء حساب زائر'));
        return;
      }

      isGuest = user.isAnonymous;
      emit(AuthGuest());
    } on FirebaseAuthException catch (e) {
      isGuest = false;

      final message = switch (e.code) {
        'operation-not-allowed' =>
          'الدخول كزائر غير مفعّل. فعّل Anonymous من Firebase Console.',
        'network-request-failed' => 'تحقق من اتصال الإنترنت وحاول مرة أخرى',
        _ => _message(e),
      };

      emit(AuthFailure(message));
    } catch (_) {
      isGuest = false;
      emit(AuthFailure('تعذر الدخول كزائر، حاول مرة أخرى'));
    }
  }
  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }

  Future<void> deleteAccount() async {
    emit(AuthLoading());
    try {
      await repository.deleteAccount();
      isGuest = false;
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(_message(e)));
    }
  }
}
