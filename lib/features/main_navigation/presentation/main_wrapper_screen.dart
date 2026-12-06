import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/features/cart/presentation/cart_screen.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_application_1/features/home/logic/cubit/home_cubit.dart';
import '../../home/presentation/home_screen.dart';
import '../../favourites/presentation/favorites_screen.dart';
import '../../profile/presentation/profile_screen.dart';

class MainWrapperScreenProvider extends StatelessWidget {
  const MainWrapperScreenProvider({super.key});

  

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..fetchRecommendations(),
      child: const MainWrapperScreen(),
    );  
  }
}

class MainWrapperScreen extends StatefulWidget {
  const MainWrapperScreen({super.key});
  

  @override
  State<MainWrapperScreen> createState() => _MainWrapperScreenState();
}

class _MainWrapperScreenState extends State<MainWrapperScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FavoritesCubit>().loadFavorites();
      context.read<CartCubit>().loadCart();
    });
}
  int _currentIndex = 0;

  static const Color primaryGreen = Color(0xFF006B15);

  final List<Widget> _pages = const [
  HomeScreen(),
  FavoritesScreen(),
  CartScreen(),
  ProfileScreen(),
];

  void _onNavTap(int index) {
    if (_currentIndex == 0 && index == 0) {
      // ضغط على الهوم وهو مفتوح: حدّث البيانات
      context.read<HomeCubit>().fetchRecommendations();
    } else {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: IndexedStack(index: _currentIndex, children: _pages),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 18, right: 18, bottom: 20),
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: Colors.grey.shade300, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(icon: Icons.home_filled, index: 0),
                _buildNavItem(icon: Icons.favorite_border_rounded, index: 1),
                _buildNavItem(icon: Icons.shopping_cart_outlined, index: 2),
                _buildNavItem(icon: Icons.person_outline_rounded, index: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required int index}) {
    final bool isSelected = _currentIndex == index;

    return GestureDetector(
      onTap: () => _onNavTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? primaryGreen : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.black87,
          size: 26,
        ),
      ),
    );
  }
}