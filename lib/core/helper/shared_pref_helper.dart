import 'dart:convert';

import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {

// static key for the user
  static const String _userKey = 'CACHED_USER';
  
// to save userJson
  static Future<void> saveNewUser({required UserModel user}) async {
    final String userJson = jsonEncode(user.toJson());

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, userJson);
  }

  // to get user model
  // static Future<UserModel?> getUser() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final userString = prefs.getString(_userKey);
  //   if (userString == null) return null;

  //   final Map<String, dynamic> userJson = jsonDecode(userString);

  //   return UserModel.fromJson(userJson);
  // }
  static Future<UserModel?> getUser() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString(_userKey);
    print("قيمة النص المخزن: $userString");

    if (userString == null) {
      print("تنبيه: لا يوجد مستخدم مخزن أصلاً في SharedPreferences!");
      return null;
    }

    final Map<String, dynamic> userJson = jsonDecode(userString);
    print("الـ JSON المفكوك: $userJson");

    final user = UserModel.fromJson(userJson);
    print("تم تحويل المودل بنجاح: ${user.name} - ${user.email}");
    return user;
  } catch (e, stackTrace) {
    print("خطأ أثناء تحويل UserModel: $e");
    print(stackTrace);
    return null;
  }
}

// to clear userModel form myDevice
  static Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

}

