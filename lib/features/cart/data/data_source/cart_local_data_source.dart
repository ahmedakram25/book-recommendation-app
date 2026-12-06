import 'dart:convert';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartLocalDataSource {
  static const String _cacheKey = 'cached_Cart_books';

  Future<void> cacheCart(List<BookModel> books) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = books.map((book) => jsonEncode(book.toJson())).toList();
    await prefs.setStringList(_cacheKey, jsonList);
  }

  Future<List<BookModel>> getCachedCart() async {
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