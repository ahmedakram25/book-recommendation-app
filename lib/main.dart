import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/shared_pref_helper.dart';
import 'package:flutter_application_1/core/routes/app_router.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_application_1/features/auth/data/repos/auth_repo.dart';
import 'package:flutter_application_1/features/auth/logic/cubit/auth_cubit.dart';
import 'package:flutter_application_1/features/cart/data/data_source/cart_local_data_source.dart';
import 'package:flutter_application_1/features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:flutter_application_1/features/cart/data/repos/cart_repo.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_application_1/features/favourites/data/data_source/favorite_local_data_source.dart';
import 'package:flutter_application_1/features/favourites/data/data_source/favorite_remote_data_source.dart';
import 'package:flutter_application_1/features/favourites/data/repos/favorite_repo.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final localUser = await SharedPrefsHelper.getUser();
  final firebaseUser = FirebaseAuth.instance.currentUser;
  final bool isRegistered = localUser != null && firebaseUser != null;

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CartCubit(CartRepo(CartRemoteDataSource(FirebaseFirestore.instance),CartLocalDataSource()))
        ),
        BlocProvider(
          create: (context) => FavoritesCubit(FavoriteRepo(FavoriteRemoteDataSource(FirebaseFirestore.instance), FavoriteLocalDataSource())),
        ),
        BlocProvider(
          create: (context) => AuthCubit(AuthRepo(AuthRemoteDataSource()))..loadCurrentUser(),
        ),
      ],
      child: MyApp(isRegistered: isRegistered),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isRegistered});

  final bool isRegistered;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // ضبط اتجاه التطبيق ليكون من اليمين لليسار للغة العربية
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
      initialRoute: isRegistered ? AppRoutes.mainWrapper : AppRoutes.onboarding,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
