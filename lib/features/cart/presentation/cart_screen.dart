import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_application_1/features/profile/presentation/payment_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: const Text("السلة"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          // جلب القائمة الحالية من الـ Cubit
          final cubit = context.read<CartCubit>();
          final books = cubit.CartBooks;

          // إذا كانت القائمة فارغة
          if (books.isEmpty) {
            return const Center(
              child: Text(
                "لا توجد كتب في السلة حالياً",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          // إذا كانت تحتوي على كتب، يتم عرضها تحت بعضها
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: books.length,
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (context, index) {
                    final book = books.elementAt(index);
                    // تصميم عنصر الكتاب (يمكنك تعديله ليطابق شكل كارت الكتاب لديك)
                    return GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.bookDetails, arguments: book),
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(8),
                          // صورة الكتاب (افتراضي أو من كائن الكتاب)
                          leading: Container(
                            width: 50,
                            height: 70,
                            color: Colors.grey.shade300,
                            child: Image.network(book.imagePath),
                          ),
                          title: Text(
                            book.title ,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            book.author ,
                            style: const TextStyle(color: Colors.grey),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              // حذف الكتاب من السلة عند الضغط على زر الحذف
                              cubit.toggleCart(book);
                            },
                          ),
                        ),
                      ),
                    );
                
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF006B15),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      
                      Navigator.pushNamed(context, AppRoutes.payment, arguments: PaymentMode.fromCart);
                      
                    },
                    child: Text(
                      ' تابع عملية الشراء (${books.length} سلعة)',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

            ],
          );
          
        },
      ),
    );
    
  }
}