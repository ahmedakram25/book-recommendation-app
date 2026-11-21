import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/book_details/data/repos/similar_books_repo.dart';
import 'package:flutter_application_1/features/book_details/logic/cubit/similar_books_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// استدعاء الكلاس الذي أنشأته سابقاً


class similarBooksCubit extends Cubit<similarBooksState> {
  final SimilarBooksRepo repository = SimilarBooksRepo();

  similarBooksCubit() : super(similarBooksInitial());

  Future<void> fetchSimilarBooks(BookModel book) async {
    emit(similarBooksLoading());

    try {

      final genres = book.category;
      final author = book.author;

      final rawBooks = await repository.getRecommendedBooks(
        genres: [genres],
        author: author,
      );
      final List<BookModel> bookModels = rawBooks.map((json) => BookModel.fromJson(json)).toList();

      // 4. عرض النتيجة في حالة النجاح
      emit(similarBooksSuccess(bookModels));

    } catch (e) {
      emit(similarBooksError('حدث خطأ: $e'));
    }
  }
}