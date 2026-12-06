import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_cubit.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  static const Color _green = Color(0xFF006B15);

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  UserModel? oldUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: const Text('حسابي'),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.editAccountScreen, arguments: oldUser);
            },
            child: const Text(
              'تعديل',
              style: TextStyle(
                color: AccountScreen._green,
                fontSize: 16,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: AccountScreen._green,
              ),
            ),
          ),
  
        ],
      ),
      body: FutureBuilder<UserModel?>(
        future: SharedPrefsHelper.getUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AccountScreen._green),
            );
          }
          
          oldUser = snapshot.data;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<AuthCubit,AuthState>(
              builder: (context, state) {
                final user = state is AuthSuccess ? state.user : oldUser;
                return Column(
                  children: [
                    const CircleAvatar(
                      radius: 50,
                      backgroundColor: Color(0xFFCCE0FF),
                      child: Icon(Icons.person, size: 60, color: Colors.white),
                    ),
                    const SizedBox(height: 24),
                    _buildInfoTile(
                      label: 'الاسم',
                      value: user?.name ?? 'غير مسجل',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 16),
                    _buildInfoTile(
                      label: 'البريد الإلكتروني',
                      value: user?.email ?? 'غير مسجل',
                      icon: Icons.email_outlined,
                    ),
                    const SizedBox(height: 16),
                    _buildInfoTile(
                      label: 'رقم الهاتف',
                      value: user?.phone ?? '01000000000',
                      icon: Icons.phone_outlined,
                    ),
                  ],
                );
              }
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoTile({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: AccountScreen._green),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}