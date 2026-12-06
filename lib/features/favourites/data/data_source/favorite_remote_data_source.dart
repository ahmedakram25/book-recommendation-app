import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/core/models/book_model.dart';

class FavoriteRemoteDataSource {
  final FirebaseFirestore _firestore;

  FavoriteRemoteDataSource(this._firestore);

  CollectionReference<Map<String, dynamic>> _favoritesRef(String uid) {
    return _firestore.collection('users').doc(uid).collection('favorites');
  }

  Future<List<BookModel>> getFavorites(String uid) async {
    final snapshot = await _favoritesRef(uid)
        .orderBy('addedAt', descending: true)
        .get();
        
    return snapshot.docs
        .map((doc) => BookModel.fromJson(doc.data()))
        .toList();
  }

  Future<void> addFavorite({
    required String uid,
    required String bookId,
    required BookModel book,
  }) async {
    await _favoritesRef(uid).doc(bookId).set({
      ...book.toJson(),
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeFavorite({
    required String uid,
    required String bookId,
  }) async {
    await _favoritesRef(uid).doc(bookId).delete();
  }
}