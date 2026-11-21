import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/home/data/repositories/recommendation_repo.dart';
import 'package:flutter_application_1/features/home/logic/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// استدعاء الكلاس الذي أنشأته سابقاً


class HomeCubit extends Cubit<HomeState> {
  final RecommendationRepository repository = RecommendationRepository();

  HomeCubit() : super(HomeInitial());

  Future<void> fetchRecommendations() async {
    emit(HomeLoading());

    try {
      // 1. استرجاع بيانات المستخدم من الـ SharedPreferences
      final user = await SharedPrefsHelper.getUser();

      if (user == null) {
        emit(HomeError('بيانات المستخدم غير موجودة'));
        return;
      }
      // 2. استخراج الأنواع والمؤلف المفضل
      final genres = user.preferredGenres;
      final author = user.favoriteAuthor;

      // 3. إرسال البيانات للموديل
      final rawBooks = await repository.getRecommendedBooks(
        genres: genres ?? [],
        author: author,
      );
      final List<BookModel> bookModels = rawBooks.map((json) => BookModel.fromJson(json)).toList();

      // 4. عرض النتيجة في حالة النجاح
      emit(HomeSuccess(bookModels, user));

    } catch (e) {
      emit(HomeError('حدث خطأ: $e'));
    }
  }
}