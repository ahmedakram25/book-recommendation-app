import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        title: const Text("الكتب المفضلة"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          // جلب القائمة الحالية من الـ Cubit
          final cubit = context.read<FavoritesCubit>();
          final books = cubit.favoriteBooks;

          // إذا كانت القائمة فارغة
          if (books.isEmpty) {
            return const Center(
              child: Text(
                "لا توجد كتب في المفضلة حالياً",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          // إذا كانت تحتوي على كتب، يتم عرضها تحت بعضها
          return ListView.builder(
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
                        // حذف الكتاب من المفضلة عند الضغط على زر الحذف
                        cubit.toggleFavorite(book);
                      },
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}