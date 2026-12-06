import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/models/book_model.dart';
import 'package:flutter_application_1/core/theme/app_colors.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_cubit.dart';
import 'package:flutter_application_1/features/cart/logic/cubit/cart_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartButton extends StatelessWidget {
  final BookModel book;

  const CartButton({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CartCubit>();
    final bookId = cubit.getBookId(book);

    return BlocSelector<CartCubit, CartState, bool>(
      selector: (state) {
        if (state is CartLoaded) {
          return state.cartBooksIds.contains(bookId);
        }
        return cubit.isInCart(book);
      },
      builder: (context, isInCart) {
        return InkWell(
          onTap: () => cubit.toggleCart(book),
          customBorder: const CircleBorder(),
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: const BoxDecoration(
              color: AppColors.primaryGreen,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isInCart
                  ? Icons.shopping_cart
                  : Icons.shopping_cart_outlined,
              color: isInCart ? Colors.amber : Colors.white,
            ),
          ),
        );
      },
    );
  }
}