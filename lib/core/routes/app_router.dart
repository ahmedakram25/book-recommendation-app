import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/auth/presentation/login_screen.dart';
import 'package:flutter_application_1/features/book_details/presentation/book_details_screen.dart';
import 'package:flutter_application_1/features/cart/presentation/cart_screen.dart';
import 'package:flutter_application_1/features/orders/presentation/my_orders_screen.dart';
import 'package:flutter_application_1/features/orders/presentation/order_info.dart';
import 'package:flutter_application_1/features/profile/presentation/account_info_screen.dart';
import 'package:flutter_application_1/features/profile/presentation/address_screen.dart';
import 'package:flutter_application_1/features/profile/presentation/edit_profile_screen.dart';
import 'package:flutter_application_1/features/profile/presentation/profile_screen.dart';
import 'package:flutter_application_1/features/book_details/presentation/quote_screen.dart';
import 'package:flutter_application_1/features/auth/presentation/register_screen.dart';
import 'app_routes.dart';

// استيراد الشاشات الخاصة بك
import 'package:flutter_application_1/features/auth/presentation/onboarding_screen.dart';
import 'package:flutter_application_1/features/main_navigation/presentation/main_wrapper_screen.dart';
import 'package:flutter_application_1/features/home/presentation/home_screen.dart';
import 'package:flutter_application_1/features/favourites/presentation/favorites_screen.dart';
import 'package:flutter_application_1/features/profile/presentation/payment_screen.dart';


class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreenProvider());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreenProvider());
      case AppRoutes.mainWrapper:
        return MaterialPageRoute(builder: (_) => const MainWrapperScreenProvider());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case AppRoutes.favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());

      case AppRoutes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case AppRoutes.profileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case AppRoutes.editAccountScreen:
        final user = settings.arguments as UserModel;
        return MaterialPageRoute(builder: (_) =>  EditAccountScreen(user: user,));
        
      case AppRoutes.account:
        return MaterialPageRoute(builder: (_) => const AccountScreen());
      case AppRoutes.orders:
        return MaterialPageRoute(builder: (_) => const OrdersScreen());
      case AppRoutes.orderInfo:
        final books = settings.arguments is Set<BookModel>
            ? settings.arguments as Set<BookModel>
            : (settings.arguments as List<BookModel>? ?? const <BookModel>[])
                .toSet();
        return MaterialPageRoute(builder: (_) => OrderInfoScreen(books: books));
      case AppRoutes.payment:
       final mode = settings.arguments as PaymentMode;
        return MaterialPageRoute(builder: (_) =>  PaymentMethodScreen(mode: mode));
      case AppRoutes.address:
        return MaterialPageRoute(builder: (_) => const AddressScreen());

      case AppRoutes.bookDetails:
        // إذا كنت تمرر كتاب أو باراميترات كـ Arguments:
        final book = settings.arguments as BookModel?;
        return MaterialPageRoute(builder: (_) =>  BookDetailsScreenProvider(book: book!));

      case AppRoutes.quoteScreen:

        return MaterialPageRoute(builder: (_) => const QuoteScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('لا يوجد مسار معرف لـ: ${settings.name}'),
            ),
          ),
        );
    }
  }
}

