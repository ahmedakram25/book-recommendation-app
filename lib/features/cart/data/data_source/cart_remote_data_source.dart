import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/core/models/book_model.dart';

class CartRemoteDataSource {
  final FirebaseFirestore _firestore;

  CartRemoteDataSource(this._firestore);

  CollectionReference<Map<String, dynamic>> _cartRef(String uid) {
    return _firestore.collection('users').doc(uid).collection('cart'); //to access the current user's cart
  }

  Future<List<BookModel>> getCart(String uid) async {
    final snapshot = await _cartRef(uid)
        .orderBy('addedAt', descending: true)
        .get();
        
    return snapshot.docs
        .map((doc) => BookModel.fromJson(doc.data()))
        .toList();
  }

  Future<void> addCart({
    required String uid,
    required String bookId,
    required BookModel book,
  }) async {
    await _cartRef(uid).doc(bookId).set({
      ...book.toJson(),
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeCart({
    required String uid,
    required String bookId,
  }) async {
    await _cartRef(uid).doc(bookId).delete();
  }

  Future<void> clearCart({required String uid}) async {
    final snapshot = await _cartRef(uid).get();
    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}