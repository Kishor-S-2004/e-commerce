import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/common/widgets/responsive_widget.dart';
import 'package:product_webapp/core/utils/show_snackbar.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:product_webapp/features/homescreen/presentation/bloc/products_bloc.dart';
import 'package:product_webapp/features/homescreen/presentation/view/homescreen/homescreen_mobile.dart';
import 'package:product_webapp/features/homescreen/presentation/view/homescreen/homescreen_web.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartBloc, CartState>(
      listenWhen: (previous, current) => current is CartItemAddedSuccess,
      listener: (context, state) {
        showSnackBar(context, 'Added to cart');
      },
      child: BlocListener<ProductsBloc, ProductsState>(
        listenWhen: (previous, current) =>
            current is ProductSuccess && current.favError != null,
        listener: (context, state) {
          if (state is ProductSuccess && state.favError != null) {
            showSnackBar(context, state.favError!);
          }
        },
        child: const ResponsiveScreen(
          desktopLayout: HomescreenWeb(),
          mobileLayout: HomescreenMobile(),
        ),
      ),
    );
  }
}
