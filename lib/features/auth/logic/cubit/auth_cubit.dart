import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/models/address_model.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/auth/data/repos/auth_repo.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_state.dart';
import 'package:flutter_application_1/features/home/logic/cubit/home_state.dart';
import 'package:flutter_application_1/features/home/presentation/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;
  UserModel? currentUser;
  AuthCubit(this._authRepo) : super(AuthInitial());


  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      final UserModel user = await _authRepo.login(email: email, password: password);
      await SharedPrefsHelper.saveNewUser(user: user);
      currentUser = user;
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> signUp({
    required String name,
    required String email,
    String phone = "غير مسجل",
    List<AddressModel> address = const [],
    required String password,
    required List<String> preferredGenres,
    String? favoriteAuthor,
  }) async {
    emit(AuthLoading());
    try {
      final user = await _authRepo.signUp(
        name: name,
        email: email,
        phone: phone,
        address: address,
        password: password,
        preferredGenres: preferredGenres,
        favoriteAuthor: favoriteAuthor,
      );
      currentUser = user;
      await SharedPrefsHelper.saveNewUser(user: user);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }
  
  Future<UserModel?> getCurrentUser() async {
    
    final cachedUser = await SharedPrefsHelper.getUser();
    if (cachedUser != null) {
      return cachedUser;
    }

    final firebaseUser = FirebaseAuth.instance.currentUser;
    if (firebaseUser == null) return null;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(firebaseUser.uid)
        .get();

    if (doc.exists && doc.data() != null) {
      final user = UserModel.fromJson(doc.data()!);
      await SharedPrefsHelper.saveNewUser(user: user);
      return user;
    }
      return null;
  } 
  Future<void> loadCurrentUser() async {
      emit(AuthLoading());
      try {
        final user = await getCurrentUser();
        if (user != null) {
          currentUser = user;
          emit(AuthSuccess(user));
        } else {
          emit(AuthInitial());
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    }

  Future<void> updateUserData({
    String? newName,
    String? newPhone,
    List<AddressModel>? newAddress,
    String? newFavoriteAuthor,
    List<String>? newPreferredGenres, 
    }) async {
    emit(AuthLoading());
    try {

      final cachedUser = await getCurrentUser();
      if (cachedUser == null) {
        emit(AuthFailure('لم يتم العثور على بيانات المستخدم'));
        return;
      }
      final uid = FirebaseAuth.instance.currentUser?.uid;
  
    // 2. نعمل نسخة معدلة
      final updatedUser = cachedUser.copyWith(
        uid:uid,
        name: newName,
        phone: newPhone,
        address: newAddress,
      );
    
      // 3. نبعتها للـ Repository (Firebase)
      await _authRepo.updateUserData(updatedUser);

      // 4. نحدث النسخة اللي في SharedPreferences
      await SharedPrefsHelper.saveNewUser(user: updatedUser);
      currentUser = updatedUser;
      emit(AuthSuccess(updatedUser));

    } catch (e, s) {
      print('UPDATE ERROR: $e');
      print('STACK: $s');
      emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }
  Future<void> signOut() async {
    currentUser = null;
    await _authRepo.signOut();
    emit(AuthInitial());
    }

}