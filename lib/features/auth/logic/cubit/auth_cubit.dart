import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/auth/data/repos/auth_repo.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo _authRepo;

  AuthCubit(this._authRepo) : super(AuthInitial());

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      final UserModel user = await _authRepo.login(email: email, password: password);
      await SharedPrefsHelper.saveNewUser(user: user);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required List<String> preferredGenres,
    String? favoriteAuthor,
  }) async {
    emit(AuthLoading());
    try {
      final user = await _authRepo.signUp(
        name: name,
        email: email,
        password: password,
        preferredGenres: preferredGenres,
        favoriteAuthor: favoriteAuthor,
      );
      emit(AuthSuccess(user));
    } catch (e) {
      emit(AuthFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }
  Future<void> signOut() async {
  emit(AuthLoading());
  try {
    await _authRepo.signOut();
    emit(AuthInitial());
  } catch (e) {
    emit(AuthFailure(e.toString()));
  }
}
}