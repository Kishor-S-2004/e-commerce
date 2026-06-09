import 'package:flutter/material.dart';
import 'package:product_webapp/features/cart/presentation/widgets/cart_widgets.dart';

class CartScreenMobile extends StatelessWidget {
  const CartScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: CartContent(),
        ),
      ),
    );
  }
}
