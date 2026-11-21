import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum PaymentMode {
  fromCart,       // شراء كل محتويات السلة
  buyNow,         // شراء كتاب فردي مباشر
  manageProfile,  // ضبط أو حفظ وسيلة الدفع فقط من الملف الشخصي
}

class PaymentMethodScreen extends StatefulWidget {
  final PaymentMode mode;
  const PaymentMethodScreen({super.key, required this.mode});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  // القيمة المحددة افتراضياً (مثل ما في الصورة: الماستركارد)
  int selectedMethod = 0;
  void _onConfirmPressed() {
    switch (widget.mode) {
      // الحالة الأولى: شراء السلة كاملة
      case PaymentMode.fromCart:
        _handleCartCheckout();
        break;

      // الحالة الثانية: شراء كتاب منفرد
      case PaymentMode.buyNow:
        _handleSingleItemCheckout();
        break;

      // الحالة الثالثة: حفظ وسيلة الدفع في البروفايل
      case PaymentMode.manageProfile:
        _handleSavePaymentMethod();
        break;
    }
  }
  Future <void> _handleCartCheckout() async{
    // 1. إرسال الطلب للـ Backend أو حفظه في قاعدة البيانات
    // 2. تفريغ السلة من الـ State Management
    context.read<CartCubit>().makeOrder();
    await Future.delayed(const Duration(seconds: 1));

    showDialog(
        context: context,
        builder: (context) => const SuccessMessage(),
    );
   // 3. التوجيه لصفحة نجاح الطلب
   if(context.mounted){
    await Future.delayed(const Duration(seconds: 1));
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.mainWrapper, (route) => false);
   }
  }

  Future<void> _handleSingleItemCheckout() async{
    // 1. إرسال طلب شراء لهذا الكتاب فقط
    // 2. السلة تظل كما هي دون استدعاء clearCart()
    context.read<CartCubit>().makeSingleOrder();
    await Future.delayed(const Duration(seconds: 1));
    showDialog(
        context: context,
        builder: (context) => const SuccessMessage(),
    );
    await Future.delayed(const Duration(seconds: 1));
    // 3. التوجيه لصفحة نجاح الطلب
    Navigator.pushNamed(context, AppRoutes.mainWrapper);

  }

  Future<void> _handleSavePaymentMethod() async{
    // 1. حفظ وسيلة الدفع المفضلة في بروفايل المستخدم
    // 2. الرجوع لصفحة البروفايل مع رسالة تأكيد
    ScaffoldMessenger.of(context).showSnackBar(  
      SnackBar(
        content: const Text('تم حفظ طريقة الدفع بنجاح'),
        backgroundColor: AppColors.lightGreen,
        duration:  Duration(seconds: 1)
      )
    );
    
    
  }
  
  final Color primaryGreen = const Color(0xFF006B15);

  @override
  Widget build(BuildContext context) {
    final buttonText = widget.mode == PaymentMode.manageProfile 
        ? 'حفظ' 
        : 'تأكيد الدفع';
    return Directionality(
      textDirection: TextDirection.rtl, // لضبط الواجهة من اليمين لليسار
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Column(
              children: [
                // الشريط العلوي (زر الرجوع + العنوان في المنتصف)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F0F2),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.black),
                          onPressed: () => Navigator.maybePop(context),
                        ),
                      ),
                    ),
                    Text(
                      widget.mode == PaymentMode.manageProfile ? 'طريقة الدفع'
                      :
                      'اتمام الطلب'
                      ,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // خيارات طرق الدفع
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      // 1. الدفع عند الاستلام
                      _buildPaymentOption(
                        index: 0,
                        title: 'Cash On Delivery',
                        iconWidget: const Icon(
                          Icons.payments_outlined,
                          color: Colors.black87,
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 2. Mastercard
                      _buildPaymentOption(
                        index: 1,
                        title: '**** **** **** 9258',
                        iconWidget: _buildMastercardLogo(),
                      ),
                      const SizedBox(height: 14),

                      // 3. Visa
                      _buildPaymentOption(
                        index: 2,
                        title: '**** **** **** 2065',
                        iconWidget: const Text(
                          'VISA',
                          style: TextStyle(
                            color: Color(0xFF1A1F71),
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.italic,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // 4. Paypal
                      _buildPaymentOption(
                        index: 3,
                        title: 'Paypal',
                        iconWidget: const Icon(
                          Icons.paypal,
                          color: Color(0xFF003087),
                          size: 26,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // زر إضافة بطاقة جديدة (Dotted Border)
                      CustomPaint(
                        painter: DottedBorderPainter(
                          color: primaryGreen,
                          strokeWidth: 2,
                          gap: 5,
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2F9E5),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Text(
                              'إضافة بطاقة جديدة',
                              style: TextStyle(
                                color: primaryGreen,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // زر إرسال السفلي
                BlocBuilder<CartCubit, CartState>(
                  builder: (context, State) {
                    return SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed:() {
                           _onConfirmPressed();
                        },
                          
                  
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          buttonText,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                
                      ),
                    );
          
                  }
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ويدجت بناء كارت خيار الدفع
  Widget _buildPaymentOption({
    required int index,
    required String title,
    required Widget iconWidget,
  }) {
    final bool isSelected = selectedMethod == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedMethod = index;
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F1F3),
          borderRadius: BorderRadius.circular(16),
        ),
        // ضبط اتجاه المحتوى الداخلي LTR لتبقى الأيقونة يسار والراديو يمين
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Row(
            children: [
              // أيقونة البطاقة أو طريقة الدفع
              SizedBox(
                width: 44,
                child: Center(child: iconWidget),
              ),
              const SizedBox(width: 12),

              // اسم البطاقة / الرقم
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),

              // شكل زر الاختيار (Radio)
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? primaryGreen : Colors.black87,
                    width: 2,
                  ),
                ),
                child: isSelected
                    ? Center(
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: BoxDecoration(
                            color: primaryGreen,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // رسم أيقونة ماستركارد المتقاطعة بدون حزم خارجية
  Widget _buildMastercardLogo() {
    return SizedBox(
      width: 32,
      height: 20,
      child: Stack(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
          Positioned(
            left: 12,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.amber.shade700.withOpacity(0.9),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// CustomPainter لرسم الإطار المنقط لزر "إضافة بطاقة جديدة" بدقة
class DottedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;

  DottedBorderPainter({
    required this.color,
    this.strokeWidth = 2,
    this.gap = 5,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(30),
    );

    final Path path = Path()..addRRect(rrect);
    final Path dashPath = Path();

    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < metric.length) {
        final double length = draw ? 6.0 : gap;
        if (draw) {
          dashPath.addPath(
            metric.extractPath(distance, distance + length),
            Offset.zero,
          );
        }
        distance += length;
        draw = !draw;
      }
    }

    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SuccessMessage extends StatelessWidget {
  const SuccessMessage({super.key}); // تم تصحيح الاسم هنا

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: Color(0xFF006B15), 
              size: 80,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF006B15),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Done',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}