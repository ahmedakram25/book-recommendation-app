part of 'favorites_cubit.dart';

@immutable
abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesUpdated extends FavoritesState {
  final Set<BookModel> favoriteBooks;
  FavoritesUpdated(this.favoriteBooks);
}