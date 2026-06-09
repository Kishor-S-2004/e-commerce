import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/utils/show_snackbar.dart';
import 'package:product_webapp/core/widgets/responsive_widget.dart';
import 'package:product_webapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:product_webapp/features/cart/presentation/view/cart/cart_screen_mobile.dart';
import 'package:product_webapp/features/cart/presentation/view/cart/cart_screen_web.dart';
import 'package:product_webapp/features/homescreen/presentation/view/homescreen/homescreen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthSuccess) {
      context.read<CartBloc>().add(GetCartEvent(userId: authState.uid));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartBloc, CartState>(
      listenWhen: (previous, current) {
        if (current is CartSuccess && current.placedOrderId != null) {
          return true;
        }
        if (current is CartSuccess && current.actionError != null) {
          if (previous is CartSuccess) {
            return previous.actionError != current.actionError;
          }
          return true;
        }
        return false;
      },
      listener: (context, state) {
        if (state is CartSuccess && state.placedOrderId != null) {
          showSnackBar(context, 'Order placed successfully');
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const Homescreen()),
            (_) => false,
          );
          return;
        }
        if (state is CartSuccess && state.actionError != null) {
          showErrorSnackBar(context, state.actionError!);
          showErrorDialog(context, 'Checkout failed', state.actionError!);
        }
      },
      child: const ResponsiveScreen(
        desktopLayout: CartScreenWeb(),
        mobileLayout: CartScreenMobile(),
      ),
    );
  }
}
