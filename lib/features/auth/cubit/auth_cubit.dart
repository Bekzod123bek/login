import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  Future<void> signUp({required String email, required String password}) async {
    emit(AuthLoading());

    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      if (userCredential.user != null) {
        emit(AuthSuccess());
      } else {
        emit(AuthError("User creation failed"));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_mapFirebaseError(e.code)));
    } catch (e) {
      emit(AuthError("Unexpected error occurred"));
    }
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'email-already-in-use':
        return "Bu email allaqachon ro‘yxatdan o‘tgan";
      case 'invalid-email':
        return "Email noto‘g‘ri";
      case 'weak-password':
        return "Parol juda zaif";
      default:
        return "Ro‘yxatdan o‘tishda xato";
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());

    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      if (userCredential.user != null) {
        emit(AuthSuccess());
      } else {
        emit(AuthError("Login amalga oshmadi"));
      }
    } on FirebaseAuthException catch (e) {
      emit(AuthError(_mapFirebaseLoginError(e.code)));
    } catch (e) {
      emit(AuthError("Kutilmagan xato yuz berdi"));
    }
  }

  String _mapFirebaseLoginError(String code) {
    switch (code) {
      case 'user-not-found':
        return "Bu email bilan foydalanuvchi topilmadi";
      case 'wrong-password':
        return "Parol noto‘g‘ri";
      case 'invalid-email':
        return "Email noto‘g‘ri";
      case 'user-disabled':
        return "Foydalanuvchi bloklangan";
      default:
        return "Kirishda xato yuz berdi";
    }
  }
}
