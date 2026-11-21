import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/auth/data/models/user_model.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_application_1/features/home/logic/cubit/home_cubit.dart';
import 'package:flutter_application_1/features/home/logic/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserModel? currentUser;

  final book1 = BookModel(
    title: 'البداية والنهاية',
    author: 'ابن كثير',
    imagePath: 'assets/images/البداية والنهاية.png',
    rating: 5,
    category: 'علوم شرعية',
  );
  final book2 = BookModel(
    title: 'سير أعلام النبلاء',
    author: 'الذهبي',
    imagePath: 'assets/images/سير أعلام النبلاء.png',
    rating: 5,
    category: 'علوم شرعية',
  );
  final book3 = BookModel(
    title: 'البداية والنهاية',
    author: 'ابن كثير',
    imagePath: 'assets/images/البداية والنهاية.png',
    rating: 5,
    category: 'علوم شرعية',
  );
  final book4 = BookModel(
    title: 'سير أعلام النبلاء',
    author: 'الذهبي',
    imagePath: 'assets/images/سير أعلام النبلاء.png',
    rating: 5,
    category: 'علوم شرعية',
  );
  final book5 = BookModel(
    title: 'سير أعلام النبلاء',
    author: 'الذهبي',
    imagePath: 'assets/images/سير أعلام النبلاء.png',
    rating: 5,
    category: 'علوم شرعية',
  );
  final book6 = BookModel(
    title: 'سير أعلام النبلاء',
    author: 'الذهبي',
    imagePath: 'assets/images/سير أعلام النبلاء.png',
    rating: 5,
    category: 'علوم شرعية',
  );
  final book7 = BookModel(
    title: 'سير أعلام النبلاء',
    author: 'الذهبي',
    imagePath: 'assets/images/سير أعلام النبلاء.png',
    rating: 5,
    category: 'علوم شرعية',
  );


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Scaffold(
            backgroundColor: AppColors.backgroundColor,
            body: Center(child: CircularProgressIndicator(color: AppColors.primaryGreen)),
          );
        }
        if (state is HomeError) {
          return Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.redAccent),
                const SizedBox(height: 16),
                const Text(
                  'فشل في تحميل الكتب',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'تأكد من اتصالك بالإنترنت وحاول مرة أخرى.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<HomeCubit>().fetchRecommendations();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('إعادة المحاولة'),
                ),
              ],
            ),
          ),
        );
        }

        BookModel displayBook1 = book1; // القيمة الافتراضية
        BookModel displayBook2 = book2;
        BookModel displayBook3 = book3; // القيمة الافتراضية
        BookModel displayBook4 = book4;
        BookModel displayBook5 = book5;
        BookModel displayBook6 = book6;
        BookModel randomBook = book7;

        if (state is HomeSuccess) {
          currentUser = state.user;
          if (state.recommendedBooks.isNotEmpty) {
            displayBook1 = state.recommendedBooks[0];
          }
          if (state.recommendedBooks.length > 1) {
            displayBook2 = state.recommendedBooks[1];
          }
          if (state.recommendedBooks.length > 2) {
            displayBook3 = state.recommendedBooks[2];
          }
          if (state.recommendedBooks.length > 3) {
            displayBook4 = state.recommendedBooks[3];
          }
          if (state.recommendedBooks.length > 4) {
            displayBook5 = state.recommendedBooks[4];
          }
          if (state.recommendedBooks.length > 5) {
            displayBook6 = state.recommendedBooks[5];
          }
          if (state.recommendedBooks.length > 5) {
            randomBook = state.recommendedBooks[6];
          }
        }

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. ترحيب المستخدم
                  Text(
                    'مرحبًا ${state is HomeSuccess ? state.user.name : "زائر"}',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  // const SizedBox(height: 16),
                  // 2. شريط البحث
                  // Container(
                  //   decoration: BoxDecoration(
                  //     color: Colors.white,
                  //     borderRadius: BorderRadius.circular(20),
                  //     border: Border.all(
                  //       color: Colors.grey.shade400,
                  //       width: 1.2,
                  //     ),
                  //   ),
                  //   child: TextField(
                  //     onChanged: (value) {
                  //       setState(() {
                  //         searchQuery = value.toLowerCase();
                  //       });

                  //     },
                  //     decoration: InputDecoration(
                  //       hintText: 'ابحث عن كتاب',
                  //       hintStyle: TextStyle(
                  //         color: Colors.black.withOpacity(0.7),
                  //         fontSize: 14,
                  //         fontWeight: FontWeight.w600,
                  //       ),
                  //       suffixIcon: const Icon(
                  //         Icons.search,
                  //         color: Colors.black,
                  //         size: 26,
                  //       ),
                  //       border: InputBorder.none,
                  //       contentPadding: const EdgeInsets.symmetric(
                  //         horizontal: 16,
                  //         vertical: 14,
                  //       ),
                  //     ),
                  //   ),

                  // ),
                  const SizedBox(height: 24),

                  // 3. قسم "مقترح لك"
                  Row(
                    children: const [
                      Icon(
                        Icons.lightbulb_outline,
                        color: Colors.black,
                        size: 22,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'مقترح لك',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // كروت مقترح لك (البداية والنهاية + سير أعلام النبلاء)
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.bookDetails,
                            arguments: displayBook1,
                          ),
                          child: _buildSuggestedBookCard(
                            book: displayBook1,
                            imageUrl: displayBook1.imagePath, // استبدلها بمسار الصورة المحلية أو الرابط
                            title: displayBook1.title,
                            author: displayBook1.author,
                            rating: displayBook1.rating.toString(),
                            // subReason: 'لأنك قرأت:\nتاريخ الرسل والملوك للطبري',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.bookDetails,
                            arguments: displayBook2,
                          ),
                          child: _buildSuggestedBookCard(
                            book: displayBook2,
                            imageUrl: displayBook2.imagePath,
                            title: displayBook2.title,
                            author: displayBook2.author,
                            rating: displayBook2.rating.toString(),
                            // subReason: 'لأنك قرأت:\nصفة الصفوة لابن الجوزي',
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.bookDetails,
                            arguments: displayBook3,
                          ),
                          child: _buildSuggestedBookCard(
                            book: displayBook3,
                            imageUrl: displayBook3.imagePath, // استبدلها بمسار الصورة المحلية أو الرابط
                            title: displayBook3.title,
                            author: displayBook3.author,
                            rating: displayBook3.rating.toString(),
                            // subReason: 'لأنك قرأت:\nتاريخ الرسل والملوك للطبري',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.bookDetails,
                            arguments: displayBook4,
                          ),
                          child: _buildSuggestedBookCard(
                            book: displayBook4,
                            imageUrl: displayBook4.imagePath,
                            title: displayBook4.title,
                            author: displayBook4.author,
                            rating: displayBook4.rating.toString(),
                            // subReason: 'لأنك قرأت:\nصفة الصفوة لابن الجوزي',
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.bookDetails,
                            arguments: displayBook5,
                          ),
                          child: _buildSuggestedBookCard(
                            book: displayBook5,
                            imageUrl: displayBook5.imagePath, // استبدلها بمسار الصورة المحلية أو الرابط
                            title: displayBook5.title,
                            author: displayBook5.author,
                            rating: displayBook5.rating.toString(),
                            // subReason: 'لأنك قرأت:\nتاريخ الرسل والملوك للطبري',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.bookDetails,
                            arguments: displayBook6,
                          ),
                          child: _buildSuggestedBookCard(
                            book: displayBook6,
                            imageUrl: displayBook6.imagePath,
                            title: displayBook6.title,
                            author: displayBook6.author,
                            rating: displayBook6.rating.toString(),
                            // subReason: 'لأنك قرأت:\nصفة الصفوة لابن الجوزي',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 4. قسم "شائع اليوم"
                  // const Text(
                  //   'شائع اليوم',
                  //   style: TextStyle(
                  //     fontSize: 18,
                  //     fontWeight: FontWeight.bold,
                  //     color: Colors.black,
                  //   ),
                  // ),
                  // const SizedBox(height: 12),

                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Container(
                  //         padding: const EdgeInsets.symmetric(vertical: 14),
                  //         decoration: BoxDecoration(
                  //           color: darkBlue,
                  //           borderRadius: BorderRadius.circular(14),
                  //         ),
                  //         alignment: Alignment.center,
                  //         child: const Text(
                  //           'الداء والدواء',
                  //           style: TextStyle(
                  //             color: Colors.white,
                  //             fontSize: 15,
                  //             fontWeight: FontWeight.bold,
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //     const SizedBox(width: 12),
                  //     Expanded(
                  //       child: Container(
                  //         padding: const EdgeInsets.symmetric(vertical: 14),
                  //         decoration: BoxDecoration(
                  //           color: darkBlue,
                  //           borderRadius: BorderRadius.circular(14),
                  //         ),
                  //         alignment: Alignment.center,
                  //         child: const Text(
                  //           'علو الهمة',
                  //           style: TextStyle(
                  //             color: Colors.white,
                  //             fontSize: 15,
                  //             fontWeight: FontWeight.bold,
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  const SizedBox(height: 10),

                  // 5. قسم "جرب شيئًا مختلفًا"
                  const Text(
                    'جرب شيئًا مختلفًا',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // كارد كتاب العادات الذرية
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.bookDetails,
                      arguments: randomBook,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          // تفاصيل الكتاب
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  randomBook.title,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  randomBook.author,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.darkBlue,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.blueGrey,
                                      size: 16,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      randomBook.rating.toString(),
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      '•',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      randomBook.category,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          // صورة الغلاف
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 75,
                              height: 90,
                              color: Colors.white,
                              child: Image.network(
                                randomBook.imagePath,
                              ), // استبدلها بصورة الغلاف
                            ),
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

          // 6. شريط التنقل السفلي (Bottom Navigation Bar)
        );
      },
    );
  }

  // ودجت كارد الكتاب المقترح
  Widget _buildSuggestedBookCard({
    required BookModel book,
    required String imageUrl,
    required String title,
    required String author,
    required String rating,
    // required String subReason,
  }) {
    return BlocConsumer<FavoritesCubit, FavoritesState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        final isFav = context.read<FavoritesCubit>().isFavorite(book);
        return Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // غلاف الكتاب
              Container(
                height: 110,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.network(imageUrl),
              ),
              const SizedBox(height: 8),

              // عنوان الكتاب
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 4),

              // المؤلف والتقييم
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      author,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBlue,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.star, color: Colors.grey, size: 14),
                  const SizedBox(width: 2),
                  Text(
                    rating,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              // سبب الاقتراح
              // Text(
              //   subReason,
              //   textAlign: TextAlign.center,
              //   maxLines: 2,
              //   overflow: TextOverflow.ellipsis,
              //   style: const TextStyle(
              //     fontSize: 10,
              //     color: Colors.black54,
              //     height: 1.2,
              //   ),
              // ),
              const SizedBox(height: 10),

              // الأزرار السفلية (عربة التسوق + القراءة)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildCircleActionButton(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    () => context.read<FavoritesCubit>().toggleFavorite(book),
                  ),
                  const SizedBox(width: 14),
                  BlocConsumer<CartCubit, CartState>(
                    listener: (context, state) {
                      // TODO: implement listener
                    },
                    builder: (context, state) {
                      final isInCart = context.read<CartCubit>().isInCart(book);
                      return _buildCircleActionButton(
                        isInCart ? 
                        Icons.shopping_cart :
                        Icons.add_shopping_cart
                        ,
                        () {context.read<CartCubit>().toggleCart(book);},
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // زر دائري أخضر
  Widget _buildCircleActionButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: const BoxDecoration(
          color: AppColors.primaryGreen,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}
