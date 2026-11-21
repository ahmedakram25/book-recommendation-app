import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:meta/meta.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());

  final Set<BookModel> favoriteBooks = {};

  bool isFavorite(BookModel book) {
    return favoriteBooks.contains(book);
  }

  void toggleFavorite(BookModel book) {
    if (favoriteBooks.contains(book)) {
      favoriteBooks.remove(book);
    } else {
      favoriteBooks.add(book);
    }
    // إصدار نسخة جديدة من الـ Set لضمان عمل الـ Emit وتحديث الـ UI
    emit(FavoritesUpdated(Set.from(favoriteBooks)));
  }
}