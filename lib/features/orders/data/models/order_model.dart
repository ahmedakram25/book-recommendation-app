import 'package:flutter_application_1/core/models/book_model.dart';

class OrderModel {
  final String id;
  final String date;
  final int booksCount;
  final Set<BookModel> books;
  final double total;
  final String status; // قيد التجهيز / تم الشحن / تم التسليم / ملغي

  const OrderModel({
    required this.id,
    required this.date,
    required this.booksCount,
    required this.books,
    required this.total,
    required this.status,
  });

  OrderModel copyWith({String? status}) {
    return OrderModel(
      id: id,
      date: date,
      booksCount: booksCount,
      books: books,
      total: total,
      status: status ?? this.status,
    );
  }
}