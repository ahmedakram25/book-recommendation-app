import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';

@immutable
abstract class CartState {}

class CartInitial extends CartState {}

class CartUpdated extends CartState {
  final Set<BookModel> CartBooks;
  CartUpdated(this.CartBooks);
}
