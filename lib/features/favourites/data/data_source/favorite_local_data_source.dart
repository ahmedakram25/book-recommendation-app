import 'dart:convert';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteLocalDataSource {
  static const String _cacheKey = 'cached_favorite_books';

  Future<void> cacheFavorites(List<BookModel> books) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = books.map((book) => jsonEncode(book.toJson())).toList();
    await prefs.setStringList(_cacheKey, jsonList);
  }

  Future<List<BookModel>> getCachedFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_cacheKey);
    if (jsonList == null) return [];

    return jsonList
        .map((item) => BookModel.fromJson(jsonDecode(item)))
        .toList();
  }

  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cacheKey);
  }
}