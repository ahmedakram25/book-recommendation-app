import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';


abstract class PaymentState {}

class PaymentInitial extends PaymentState {}
 class PaymentLoading extends PaymentState {}