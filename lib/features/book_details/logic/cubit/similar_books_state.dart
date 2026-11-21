import 'package:flutter_application_1/core/models/book_model.dart';

abstract class similarBooksState {}

// الحالة الافتراضية عند فتح الشاشة
class similarBooksInitial extends similarBooksState {}

// حالة التحميل (أثناء إرسال البيانات للموديل وانتظار الرد)
class similarBooksLoading extends similarBooksState {}

// حالة النجاح (عندما يعود الموديل بقائمة الكتب المرشحة)
class similarBooksSuccess extends similarBooksState {
  // يمكنك تغيير List<dynamic> إلى List<BookModel> إذا قمت بإنشاء موديل للكتب
  final List<BookModel> recommendedBooks;
  similarBooksSuccess(this.recommendedBooks);
}
// حالة الفشل (في حال حدوث مشكلة في الإنترنت أو في سيرفر الموديل)
class similarBooksError extends similarBooksState {
  final String errorMessage;

  similarBooksError(this.errorMessage);
}