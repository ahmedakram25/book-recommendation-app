import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_cubit.dart';
import 'package:flutter_application_1/features/favourites/logic/cubit/favorites_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteButton extends StatelessWidget {
  final BookModel book;

  const FavoriteButton({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FavoritesCubit>();
    final bookId = cubit.getBookId(book);

    return BlocSelector<FavoritesCubit, FavoritesState, bool>(
      selector: (state) {
        if (state is FavoritesLoaded) {
          return state.favoriteIds.contains(bookId);
        }
        return cubit.isFavorite(book);
      },
      builder: (context, isFav) {
        return InkWell(
          onTap: () => cubit.toggleFavorite(book),
          borderRadius: BorderRadius.circular(20),
          child: Container(
          padding: const EdgeInsets.all(5),
          decoration: const BoxDecoration(
          color: AppColors.primaryGreen,
          shape: BoxShape.circle,
        ),
        child: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? Colors.red : const Color.fromARGB(255, 255, 255, 255),
          ),
         ),
        );
      },
    );
  }
}