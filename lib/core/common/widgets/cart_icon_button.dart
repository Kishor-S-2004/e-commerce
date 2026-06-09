import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/utils/show_snackbar.dart';
import 'package:product_webapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:product_webapp/features/cart/presentation/view/cart/cart_screen.dart';

class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  void _openCart(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    if (authState is! AuthSuccess) {
      showSnackBar(context, 'Please log in to view your cart');
      return;
    }

    context.read<CartBloc>().add(GetCartEvent(userId: authState.uid));
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CartScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => _openCart(context),
      tooltip: 'Cart',
      icon: const Icon(
        Icons.shopping_cart_outlined,
        color: AppColors.textPrimary,
      ),
    );
  }
}
