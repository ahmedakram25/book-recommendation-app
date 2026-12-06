import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/models/address_model.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepo {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepo(this._remoteDataSource);

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _remoteDataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = credential.user;
       if (user == null) {
        throw Exception('فشل تسجيل الدخول، حاول مرة أخرى.');
      }
      final jsonDat = await _remoteDataSource.getUserData(user.uid);
      return UserModel.fromJson(jsonDat);  //Returns UserModel data
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Exception('البريد الإلكتروني غير مسجل.');
      } else if (e.code == 'wrong-password' || e.code == 'invalid-credential') {
        throw Exception('كلمة المرور أو البريد الإلكتروني غير صحيح.');
      } else if (e.code == 'invalid-email') {
        throw Exception('صيغة البريد الإلكتروني غير صحيحة.');
      } else {
        throw Exception(e.message ?? 'حدث خطأ أثناء تسجيل الدخول.');
      }
    } catch (e) {
      throw Exception('حدث خطأ غير متوقع: $e');
    }
  }

  Future<UserModel> signUp({
    required String name,
    required String password,
    required String email,
    String phone = "غير مسجل",
    List<AddressModel> address = const [],
    required List<String> preferredGenres,
    String? favoriteAuthor,
  }) async {
    try {
      final credential = await _remoteDataSource.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final user = credential.user;
      
       if (user == null) {
        throw Exception('فشل إنشاء الحساب، حاول مرة أخرى.');
       }

        // تحديث اسم المستخدم في Firebase Auth
        await user.updateDisplayName(name.trim());

        // حفظ بيانات وتفضيلات المستخدم في Firestore
        await _remoteDataSource.saveUserData(
          uid: user.uid,
          name: name.trim(),
          email: email.trim(),
          phone: phone.trim(),
          address: address,
          preferredGenres: preferredGenres,
          favoriteAuthor: favoriteAuthor?.trim() ?? '',
        );
        final userModel = UserModel(
          uid: user.uid,
          name: name.trim(),
          email: email.trim(),
          phone: phone.trim(),
          address: address,
          preferredGenres: preferredGenres,
          favoriteAuthor: favoriteAuthor?.trim() ?? '',
      );
      
      return userModel;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        throw Exception('البريد الإلكتروني مسجل بالفعل.');
      } else if (e.code == 'weak-password') {
        throw Exception('كلمة المرور ضعيفة جداً.');
      } else if (e.code == 'invalid-email') {
        throw Exception('صيغة البريد الإلكتروني غير صحيحة.');
      } else {
        throw Exception(e.message ?? 'حدث خطأ أثناء إنشاء الحساب.');
      }
    } catch (e) {
      throw Exception('حدث خطأ غير متوقع: $e');
    }
  }
    Future<void> updateUserData(UserModel updatedUser) async {

    await _remoteDataSource.updateUserData(updatedUser);
  
    await SharedPrefsHelper.saveNewUser(user: updatedUser);
  }
  
  Future<void> signOut() async {
    await _remoteDataSource.signOut();
  }
  
}
