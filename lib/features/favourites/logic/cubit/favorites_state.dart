import 'package:flutter_application_1/core/models/book_model.dart';

abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<BookModel> favorites;
  final Set<String> favoriteIds;

  FavoritesLoaded({
    required this.favorites,
    required this.favoriteIds,
  });
}

class FavoritesActionError extends FavoritesLoaded {
  final String message;

  FavoritesActionError({
    required super.favorites,
    required super.favoriteIds,
    required this.message,
  });
}