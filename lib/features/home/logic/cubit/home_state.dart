import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';

abstract class HomeState {}

// الحالة الافتراضية عند فتح الشاشة
class HomeInitial extends HomeState {}

// حالة التحميل (أثناء إرسال البيانات للموديل وانتظار الرد)
class HomeLoading extends HomeState {}

// حالة النجاح (عندما يعود الموديل بقائمة الكتب المرشحة)
class HomeSuccess extends HomeState {
  // يمكنك تغيير List<dynamic> إلى List<BookModel> إذا قمت بإنشاء موديل للكتب
  final List<BookModel> recommendedBooks;
  final UserModel user; 

  HomeSuccess(this.recommendedBooks, this.user);
}
// حالة الفشل (في حال حدوث مشكلة في الإنترنت أو في سيرفر الموديل)
class HomeError extends HomeState {
  final String errorMessage;

  HomeError(this.errorMessage);
}