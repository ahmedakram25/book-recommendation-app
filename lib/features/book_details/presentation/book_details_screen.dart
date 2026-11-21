import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/routes/app_routes.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/book_details/logic/cubit/similar_books_cubit.dart';
import 'package:flutter_application_1/features/book_details/logic/cubit/similar_books_state.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_application_1/features/profile/presentation/payment_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class BookDetailsScreenProvider extends StatelessWidget {
  final BookModel book;
  const BookDetailsScreenProvider({super.key, required this.book});
 
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => similarBooksCubit()..fetchSimilarBooks(book),
      child: BookDetailsScreen(book: book),
    );
  }
}

class BookDetailsScreen extends StatelessWidget {
  final BookModel book;
  List<BookModel> similarBooklist = [];
  BookDetailsScreen({super.key, required this.book});
  final BookModel similarBook1 = BookModel(title: "", author: "", imagePath: "", rating: 1, category: "");
  final BookModel similarBook2 = BookModel(title: "", author: "", imagePath: "", rating: 1, category: "");
  final BookModel similarBook3 = BookModel(title: "", author: "", imagePath: "", rating: 1, category: "");
  final BookModel similarBook4 = BookModel(title: "", author: "", imagePath: "", rating: 1, category: "");


  @override
  Widget build(BuildContext context) {
    // الألوان المستخرجة من التصميم
    
    const shareGreen = Color(0xFF006B15); // لون زر المشاركة الدائري
    const recommendBg = Color(0xFFE8F9EE); // خلفية صندوق "لماذا هذا الكتاب لك"
    

    return BlocBuilder<similarBooksCubit, similarBooksState>(
      builder: (context, state) {
        if (state is similarBooksSuccess) {
          if (state.recommendedBooks.isNotEmpty) {
            similarBooklist = state.recommendedBooks;
          }
        }

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. شريط التحكم العلوي (زر الرجوع وزر المشاركة)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // زر السهم
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.black),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                        // زر المشاركة
                        // Container(
                        //   decoration: const BoxDecoration(
                        //     color: Color(0xFF007500),
                        //     shape: BoxShape.circle,
                        //   ),
                        //   child: IconButton(
                        //     icon: const Icon(Icons.ios_share, color: Colors.white),
                        //     onPressed: () {},
                        //   ),
                        // ),
                      ],
                    ),
        
                    const SizedBox(height: 20),
        
                    // 2. كارت صورة غلاف الكتاب
                    Center(
                      child: Container(
                        width: double.infinity,
                        height: 200,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceGrey,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              book.imagePath,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) => const Icon(
                                Icons.menu_book_rounded,
                                size: 80,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
        
                    const SizedBox(height: 18),
        
                    // 3. عنوان الكتاب
                    Text(
                      book.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
        
                    const SizedBox(height: 8),
        
                    // 4. المؤلف والتقييم والتصنيف
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            book.author,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('•', style: TextStyle(color: Color(0xFF6B7280))),
                        const SizedBox(width: 8),
                        Text(
                          "${book.rating}",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF4B5563),
                          ),
                        ),
                        const SizedBox(width: 3),
                        const Icon(Icons.star, color: Color(0xFF9CA3AF), size: 16),
                        const SizedBox(width: 4),
                        const Text(
                          '( 98,604 )',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('•', style: TextStyle(color: Color(0xFF6B7280))),
                        const SizedBox(width: 8),
                        Text(
                          book.category,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
        
                    const SizedBox(height: 16),
        
                    // 5. وسوم نوع المحتوى (إلكتروني / صوتي)
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: [
                    //     _buildPillTag('إلكتروني', AppColors.primaryDark),
                    //     const SizedBox(width: 12),
                    //     _buildPillTag('صوتي', AppColors.primaryDark),
                    //   ],
                    // ),
        
                   
        
                    // 6. بطاقة "لماذا هذا الكتاب لك ؟"
                    // Container(
                    //   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    //   decoration: BoxDecoration(
                    //     color: recommendBg,
                    //     borderRadius: BorderRadius.circular(16),
                    //   ),
                    //   child: Column(
                    //     children: const [
                    //       Text(
                    //         'لماذا هذا الكتاب لك ؟',
                    //         textAlign: TextAlign.center,
                    //         style: TextStyle(
                    //           fontSize: 15,
                    //           fontWeight: FontWeight.bold,
                    //           color: Color(0xFF0F3B1E),
                    //         ),
                    //       ),
                    //       SizedBox(height: 6),
                    //       Text(
                    //         'أعجبك "تاريخ الرسل والملوك" للطبري • تفضل العلوم الشرعية •',
                    //         textAlign: TextAlign.center,
                    //         style: TextStyle(
                    //           fontSize: 13,
                    //           color: Color(0xFF1E562F),
                    //           fontWeight: FontWeight.w500,
                    //         ),
                    //       ),
                    //       SizedBox(height: 4),
                    //       Text(
                    //         '92% من القراء المشابهين أحبّوه',
                    //         textAlign: TextAlign.center,
                    //         style: TextStyle(
                    //           fontSize: 13,
                    //           color: Color(0xFF1E562F),
                    //           fontWeight: FontWeight.w500,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    const SizedBox(height: 2),
                    // 7. زر "أقرأ مقتطفًا"
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, AppRoutes.quoteScreen),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryDark,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'أقرأ مقتطفًا',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
        
                    const SizedBox(height: 10),
        
                    // 8. صفا أزرار (اشترِ / أضف للمكتبة)
                    Row(
                      children: [
                        // زر اشترِ
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: OutlinedButton(
                              onPressed: (){
                                  context.read<CartCubit>().buySingleBook(book);
                                  Navigator.pushNamed(context, AppRoutes.payment,arguments: PaymentMode.buyNow);
                              }
                              ,
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppColors.primaryDark, width: 1.8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'اشترٍ الاَن',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        // زر أضف للمفضل
                        Expanded(
                          child: BlocConsumer<FavoritesCubit, FavoritesState>(
                            listener: (context, state) => {},
                            builder: (context,state) {
                              final isFav = context.read<FavoritesCubit>().isFavorite(book);
                              return SizedBox(
                                height: 50,
                                child: OutlinedButton(
                                  
                                  onPressed: () =>  context.read<FavoritesCubit>().toggleFavorite(book),
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: isFav ? AppColors.activeColor : Colors.white,
                                    side: const BorderSide(color: AppColors.primaryDark, width: 1.8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isFav ? Icons.favorite : Icons.favorite_border,
                                      size: 20,
                                      color: isFav ? Colors.white : AppColors.primaryDark,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      isFav ? 'تمت الإضافة' : 'أضف للمفضلة',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        color: isFav ? Colors.white : AppColors.primaryDark,
                                      ),
                                    ),
                                  ],
                                ),
                                ),
                              );
                            }
                          ),
                        ),
                      ],
                    ),
        
                    // قائمة الكتب الأفقية (10 كتب مؤقتًا)
                    const SizedBox(height: 20),
                    const Text(
                      'كتب مشابهة',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                    height: 250,
                    child: state is similarBooksLoading ? Center(
                      child: SizedBox(
                        height: 30,
                        width: 30,
                        child: CircularProgressIndicator(
                          color: AppColors.primaryGreen,
                          strokeWidth: 3, // يمكنك أيضاً تصغير سمك الدائرة نفسها لتكون أنحف وأجمل
                        ),),
                    )
                      :
                    ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: similarBooklist.length - 1, // الأفضل نستخدم length بددل الرقم الثابت 10 عشان ما يضربش لو القائمة أقل
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        return SizedBox(
                          width: 150,
                          child: GestureDetector(
                            onTap: () => Navigator.pushNamed(context, AppRoutes.bookDetails, arguments: similarBooklist[index]),
                            child: _buildSuggestedBookCard(
                              book: similarBooklist[index],
                              author: similarBooklist[index].author,
                              imageUrl: similarBooklist[index].imagePath,
                              title: similarBooklist[index].title,
                              rating: similarBooklist[index].rating.toString(),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  // ودجت وسوم الصيغ (إلكتروني / صوتي)
 Widget _buildPillTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 7),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  Widget _buildSuggestedBookCard({
    required BookModel book,
    required String imageUrl,
    required String title,
    required String author,
    required String rating,
  }) {
    return BlocConsumer<FavoritesCubit, FavoritesState>(
      listener: (context, state) {},
      builder: (context, state) {
        final isFav = context.read<FavoritesCubit>().isFavorite(book);

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.lightGrey,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // غلاف الكتاب
              Container(
                height: 105,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.menu_book_rounded,
                      size: 30,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),

              // عنوان الكتاب
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 5),

              // التقييم + اسم المؤلف
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    rating,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(Icons.star, size: 14, color: Colors.grey.shade600),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      author,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3250),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // الأزرار
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _circleActionButton(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    () {
                      context.read<FavoritesCubit>().toggleFavorite(book);
                    },
                  ),
                  const SizedBox(width: 16),
                  BlocConsumer<CartCubit, CartState>(
                    listener: (context, state) => {},
                    builder: (context, State) {
                      final isInCart = context.read<CartCubit>().isInCart(book);
                      return _circleActionButton(
                        isInCart ? Icons.shopping_cart : Icons.add_shopping_cart,
                        () {
                           context.read<CartCubit>().toggleCart(book);
                        },
                      );
                    }
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
  Widget _circleActionButton(IconData icon, VoidCallback onTap, ) {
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