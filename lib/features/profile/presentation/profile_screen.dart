import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_cubit.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_application_1/features/profile/presentation/payment_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userEmail = "";
  String userName = "";

  @override
  void initState() {
    super.initState();
    _loadUserModel();
  }

  Future<void> _loadUserModel() async {
    final UserModel? savedUser = await SharedPrefsHelper.getUser();
    
    // منع حدوث خطأ إذا غادر المستخدم الشاشة أثناء التحميل
    if (!mounted) return;

    setState(() {
      userEmail = savedUser?.email ?? 'لا يوجد بريد';
      userName = savedUser?.name ?? 'لا يوجد اسم';
    });
  }
  void _showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('تسجيل الخروج'),
      content: const Text('هل أنت متأكد أنك تريد تسجيل الخروج؟'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext), // إغلاق الرسالة فقط
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: () async {
            Navigator.pop(dialogContext); // 1. اقفل الـ Dialog الأول
            await _handleLogout();
            },
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          child: const Text('تسجيل الخروج'),
        ),
      ],
    ),
  );
}
  Future<void> _handleLogout() async {
    // 1. مسح بيانات المستخدم أو التوكن (عدّل الدالة حسب ما هو موجود لديك في Helper)

    await context.read<AuthCubit>().signOut();
    await context.read<FavoritesCubit>().clearOnLogout();
    if (!mounted) return;
    // 2. الانتقال ومسح كل الشاشات السابقة من الـ Stack
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.onboarding,
      (route) => false,
    );
  }
  

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // الشريط العلوي (زر الرجوع)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Container(
                    //   decoration: BoxDecoration(
                    //     color: Colors.white,
                    //     shape: BoxShape.circle,
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.black.withOpacity(0.08),
                    //         blurRadius: 10,
                    //         offset: const Offset(0, 4),
                    //       ),
                    //     ],
                    //   ),
                    //   child: IconButton(
                    //     // Icons.arrow_forward لتناسب اتجاه اليمين في RTL أو استخدام Icons.adaptive
                    //     icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
                    //     onPressed: () {

                    //       Navigator.pushNamed(context, AppRoutes.mainWrapper);
                          
                    //     },
                    //   ),
                    // ),
                  ],
                ),

                const SizedBox(height: 15),

                // صورة المستخدم
                Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage('assets/images/profile.png'), 
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // اسم المستخدم
                Text(
                  userName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 4),

                // البريد الإلكتروني
                Text(
                  userEmail,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8E8E93),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 25),

                // عناصر القائمة
                _buildMenuItem(
                  title: 'حسابي',
                  icon: Icons.person_outline,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.account),
                ),
                _buildMenuItem(
                  title: 'طلباتى',
                  icon: Icons.receipt_long_outlined,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.orders),
                ),
                _buildMenuItem(
                  title: 'طريقة الدفع',
                  icon: Icons.credit_card_outlined,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.payment,arguments: PaymentMode.manageProfile),
                ),
                _buildMenuItem(
                  title: 'العنوان',
                  icon: Icons.location_on_outlined,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.address),
                ),
                

                const SizedBox(height: 5),

                // زر تسجيل الخروج
                InkWell(
                  onTap: () => _showLogoutDialog(context),
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F9E5),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'تسجيل خروج',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F7A2D),
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.logout_rounded,
                          color: AppColors.lightGreen,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: BoxDecoration(
            color: const Color(0xFFDCDCDC),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Icon(
                icon,
                color: Colors.black87,
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}