import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/cart/data/repos/cart_repo.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_application_1/features/orders/data/models/order_model.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepo _repo;
  BookModel? singleBook;

  CartCubit(this._repo) : super(CartInitial());

  List<BookModel> _cartBooks = [];
  Set<String> _cartBooksIds = {};

  final List<OrderModel> orders = [];

  String getBookId(BookModel book) => book.id.toString();

  bool isInCart(BookModel book) => _cartBooksIds.contains(getBookId(book));

  Future<void> loadCart() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final cachedCart = await _repo.getLocalCart();

    if (cachedCart.isNotEmpty) {
      _emitLoaded(cachedCart);
    } else {
      emit(CartLoading());
    }

    try {
      final remote = await _repo.syncRemoteCarts(uid);
      _emitLoaded(remote);
    } catch (e) {
      if (_cartBooks.isEmpty) {
        _emitLoaded([]);
      }
    }
  }

  void _emitLoaded(List<BookModel> books) {
    _cartBooks = List.from(books);
    _cartBooksIds = _cartBooks.map(getBookId).toSet();
    emit(
      CartLoaded(
        cartBooks: List.from(_cartBooks),
        cartBooksIds: Set.from(_cartBooksIds),
      ),
    );
  }

  Future<void> toggleCart(BookModel book) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final bookId = getBookId(book);
    final wasInCart = isInCart(book);

    final List<BookModel> oldCartBooks = List.from(_cartBooks);
    final Set<String> oldCartBooksIds = Set.from(_cartBooksIds);

    if (wasInCart) {
      _cartBooks.removeWhere((b) => getBookId(b) == bookId);
      _cartBooksIds.remove(bookId);
    } else {
      _cartBooks.add(book);
      _cartBooksIds.add(bookId);
    }

    _emitLoaded(_cartBooks);

    try {
      if (wasInCart) {
        await _repo.removeCart(
          uid: uid,
          bookId: bookId,
          updatedList: _cartBooks,
        );
      } else {
        await _repo.addCart(
          uid: uid,
          bookId: bookId,
          book: book,
          updatedList: _cartBooks,
        );
      }
    } catch (e) {
      _cartBooks = oldCartBooks;
      _cartBooksIds = oldCartBooksIds;
      emit(
        CartFailed(
          message: e.toString(),
          oldCartBooks: oldCartBooks,
          oldCartBooksId: oldCartBooksIds,
        ),
      );
    }
  }

  OrderModel makeOrder() {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    final OrderModel order = OrderModel(
      id: "${orders.length + 1}",
      date: DateTime.now().toString(),
      booksCount: _cartBooks.length,
      books: Set.from(_cartBooks),
      total: 200,
      status: 'قيد التنفيذ',
    );
    orders.add(order);
    _emitLoaded([]);
    if (uid != null) {
      _repo.clearCart(uid: uid);
    }
    return order;
  }

  void buySingleBook(BookModel book) {
    singleBook = book;
  }

  OrderModel makeSingleOrder() {
    final OrderModel order = OrderModel(
      id: "${orders.length + 1}",
      date: DateTime.now().toString(),
      booksCount: 1,
      books: {singleBook!},
      total: 200,
      status: 'قيد التنفيذ',
    );
    orders.add(order);
    return order;
  }
}