import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_application_1/features/orders/data/models/order_model.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final Set<BookModel> CartBooks = {};
  late BookModel singleBook;

  final List<OrderModel> orders = [];

  bool isInCart(BookModel book) {
    return CartBooks.contains(book);
  }

  void toggleCart(BookModel book) {
    if (CartBooks.contains(book)) {
      CartBooks.remove(book);
    } else {
      CartBooks.add(book);
    }
    // إصدار نسخة جديدة من الـ Set لضمان عمل الـ Emit وتحديث الـ UI
    emit(CartUpdated(Set.from(CartBooks)));
  }

  OrderModel makeOrder() {
    OrderModel order = OrderModel(
      id: "${orders.length + 1}",
      date: DateTime.now().toString(),
      booksCount: CartBooks.length,
      books: Set.from(CartBooks),
      total: 200,
      status: 'قيد التنفيذ'
      );
    orders.add(order);
    CartBooks.clear();
    emit(CartUpdated(Set.from(CartBooks)));
    return order;
  }
  void buySingleBook(BookModel book) {
      singleBook = book;
  }
  OrderModel makeSingleOrder() {
    OrderModel order = OrderModel(
      id: "${orders.length + 1}",
      date: DateTime.now().toString(),
      booksCount: 1,
      books: {singleBook},
      total: 200,
      status: 'قيد التنفيذ'
      );
    orders.add(order);
    return order;
  }
}