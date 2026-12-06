import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/favourites/data/data_source/favorite_local_data_source.dart';
import 'package:flutter_application_1/features/favourites/data/data_source/favorite_remote_data_source.dart';


class FavoriteRepo {
  final FavoriteRemoteDataSource _remoteDataSource;
  final FavoriteLocalDataSource _localDataSource;

  FavoriteRepo(this._remoteDataSource, this._localDataSource);

  Future<List<BookModel>> getLocalFavorites() async {
    return await _localDataSource.getCachedFavorites();
  }

  Future<List<BookModel>> syncRemoteFavorites(String uid) async {
    try {
      // print('نجح تحميل المفضلة من السيرفر');
      final remoteBooks = await _remoteDataSource.getFavorites(uid);

      await _localDataSource.cacheFavorites(remoteBooks);
      return remoteBooks;
    } catch (e) {
      // print('فشل تحميل المفضلة من السيرفر');
      throw Exception('فشل تحميل المفضلة من السيرفر');
    }
  }

  Future<void> addFavorite({
    required String uid,
    required String bookId,
    required BookModel book,
    required List<BookModel> updatedList,
  }) async {
    try {
      // print("نجح إضافة الكتاب للمفضلة");
      await _localDataSource.cacheFavorites(updatedList);
      await _remoteDataSource.addFavorite(
        uid: uid,
        bookId: bookId,
        book: book,
      );
    } catch (e) {
      // print("فشل إضافة الكتاب للمفضلة");
      throw Exception('فشل إضافة الكتاب للمفضلة');
    }
  }

  Future<void> removeFavorite({
    required String uid,
    required String bookId,
    required List<BookModel> updatedList,
  }) async {
    try {
      // print('نجح حذف الكتاب من المفضلة');
      await _localDataSource.cacheFavorites(updatedList);
      await _remoteDataSource.removeFavorite(uid: uid, bookId: bookId);
    } catch (e) {
      // print('فشل حذف الكتاب من المفضلة');
      throw Exception('فشل حذف الكتاب من المفضلة');
    }
  }

  Future<void> clearCache() async {
    await _localDataSource.clearCache();
  }
}