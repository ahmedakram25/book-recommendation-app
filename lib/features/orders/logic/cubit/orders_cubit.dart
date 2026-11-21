import 'package:flutter_application_1/features/orders/data/models/order_model.dart';
import 'package:flutter_application_1/features/orders/logic/cubit/orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersInitial());

  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => List.unmodifiable(_orders);

  /// تحميل الطلبات (حالياً بيانات تجريبية - استبدلها بنداء الـ API)
  Future<void> loadOrders() async {
    emit(OrdersLoading());
    try {
      await Future.delayed(const Duration(milliseconds: 600));

      _orders
        ..clear()
        ..addAll(const [
          OrderModel(
              id: '1024',
              date: '2026-11-01',
              booksCount: 3,
              books: {},
              total: 450,
              status: 'قيد التجهيز'),
          OrderModel(
              id: '1019',
              date: '2026-10-25',
              booksCount: 1,
              books: {},
              total: 120,
              status: 'تم الشحن'),
          OrderModel(
              id: '1003',
              date: '2026-10-10',
              booksCount: 2,
              books: {},
              total: 260,
              status: 'تم التسليم'),
          OrderModel(
              id: '0987',
              date: '2026-09-28',
              booksCount: 1,
              books: {},
              total: 90,
              status: 'ملغي'),
        ]);

      emit(OrdersLoaded(List.of(_orders)));
    } catch (e) {
      emit(OrdersError('حدث خطأ أثناء تحميل الطلبات'));
    }
  }

  /// إضافة طلب جديد (استدعيها بعد إتمام الدفع من صفحة الدفع)
  void addOrder(OrderModel order) {
    _orders.insert(0, order);
    emit(OrdersLoaded(List.of(_orders)));
  }

  /// إلغاء طلب (مسموح فقط لو الحالة "قيد التجهيز")
  void cancelOrder(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;

    if (_orders[index].status != 'قيد التجهيز') return;

    _orders[index] = _orders[index].copyWith(status: 'ملغي');
    emit(OrdersLoaded(List.of(_orders)));
  }
}