import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_state.dart';
import 'package:flutter_application_1/features/favourites/presentation/widgets/favorite_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<BookModel> books = [];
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
      body: BlocConsumer<FavoritesCubit, FavoritesState>(
        listener: (context, state) => {
          if (state is FavoritesActionError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            )
          }
        },
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const Center(
              child: SizedBox(
                height: 50,
                width: 50,
                child: CircularProgressIndicator(
                  color: Color.fromARGB(255, 174, 32, 32),
                  strokeWidth: 2
                ),
              ),
            );
          }
          final List<BookModel> books = switch (state) {
            FavoritesLoaded() => state.favorites,
            FavoritesActionError() => state.favorites,
            _ => context.read<FavoritesCubit>().favorites,
          };
          if (books.isEmpty) {
             return Center(
              child: Text(
                "لا توجد كتب في المفضلة حالياً",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              )
             );
            
          }
        
  
          // إذا كانت القائمة فارغة
          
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
                        context.read<FavoritesCubit>().toggleFavorite(book);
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