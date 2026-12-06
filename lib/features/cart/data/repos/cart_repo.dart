import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/cart/data/data_source/cart_local_data_source.dart';
import 'package:flutter_application_1/features/cart/data/data_source/cart_remote_data_source.dart';


class CartRepo {
  final CartRemoteDataSource _remoteDataSource;
  final CartLocalDataSource _localDataSource;

  CartRepo(this._remoteDataSource, this._localDataSource);

  Future<List<BookModel>> getLocalCart() async {
    return await _localDataSource.getCachedCart();
  }

  Future<List<BookModel>> syncRemoteCarts(String uid) async {
    try {
      // print('نجح تحميل المفضلة من السيرفر');
      final remoteBooks = await _remoteDataSource.getCart(uid);

      await _localDataSource.cacheCart(remoteBooks);
      return remoteBooks;
    } catch (e) {
      // print('فشل تحميل المفضلة من السيرفر');
      throw Exception('فشل تحميل المفضلة من السيرفر');
    }
  }

  Future<void> addCart({
    required String uid,
    required String bookId,
    required BookModel book,
    required List<BookModel> updatedList,
  }) async {
    try {
      // print("نجح إضافة الكتاب للمفضلة");
      await _localDataSource.cacheCart(updatedList);
      await _remoteDataSource.addCart(
        uid: uid,
        bookId: bookId,
        book: book,
      );
      
    } catch (e) {
      // print("فشل إضافة الكتاب للمفضلة");
      throw Exception('فشل إضافة الكتاب للمفضلة');
    }
  }

  Future<void> removeCart({
    required String uid,
    required String bookId,
    required List<BookModel> updatedList,
  }) async {
    try {
      // print('نجح حذف الكتاب من المفضلة');
      await _localDataSource.cacheCart(updatedList);
      await _remoteDataSource.removeCart(uid: uid, bookId: bookId);
    } catch (e) {
      // print('فشل حذف الكتاب من المفضلة');
      throw Exception('فشل حذف الكتاب من المفضلة');
    }
  }
  Future<void> clearCart({
    required String uid,
  }) async {
    try {
      // print('نجح حذف الكتاب من المفضلة');
      await _localDataSource.clearCache();
      await _remoteDataSource.clearCart(uid: uid);
    } catch (e) {
      // print('فشل حذف الكتاب من المفضلة');
      throw Exception('فشل اتمام الطلب');
    }
  }

  Future<void> clearCache() async {
    await _localDataSource.clearCache();

  }
}