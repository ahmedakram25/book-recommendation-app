import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_application_1/features/orders/data/models/order_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  static const Color _green = Color(0xFF006B15);

  // بيانات تجريبية - استبدلها ببيانات حقيقية من الـ Cubit / الـ API
  

  Color _statusColor(String status) {
    switch (status) {
      case 'قيد التجهيز':
        return Colors.orange;
      case 'تم الشحن':
        return Colors.blue;
      case 'تم التسليم':
        return _green;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
      final List<OrderModel> _orders = context.read<CartCubit>().orders;
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          title: const Text('طلباتى'),
          centerTitle: true
           ),
          body: _orders.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد طلبات حتى الآن',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _orders.length,
                  itemBuilder: (context, index) {
                    final order = _orders[index];
                    final color = _statusColor(order.status);
                    return GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.orderInfo, arguments: _orders[index].books),
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'طلب رقم #${order.id}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: color.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      order.status,
                                      style: TextStyle(
                                        color: color,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    order.date,
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                  const SizedBox(width: 20),
                                  const Icon(
                                    Icons.menu_book,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${order.booksCount} كتب',
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                ],
                              ),
                              const Divider(height: 24),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('الإجمالي'),
                                  Text(
                                    '${order.total.toStringAsFixed(0)} ج.م',
                                    style: const TextStyle(
                                      color: _green,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
