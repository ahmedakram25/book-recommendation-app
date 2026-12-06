import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';


abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  List<BookModel> cartBooks;
  Set<String> cartBooksIds;

  CartLoaded({required this.cartBooks, required this.cartBooksIds});
}

class CartFailed extends CartState {

  String message;
  List<BookModel> oldCartBooks;
  Set<String> oldCartBooksId;
  
  CartFailed({required this.message, required this.oldCartBooks, required this.oldCartBooksId});
}
