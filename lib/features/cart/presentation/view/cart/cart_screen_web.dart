import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'dart:developer' as developer;

import 'package:product_webapp/core/utils/show_snackbar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:product_webapp/core/widgets/hexashop_footer.dart';
import 'package:product_webapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:product_webapp/features/cart/presentation/widgets/cart_widgets.dart';

class CartScreenWeb extends StatelessWidget {
  const CartScreenWeb({super.key});

  static const _maxContentWidth = 1240.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth < 1024;
        final horizontalPadding = isTablet ? 24.0 : 48.0;
        final columnGap = isTablet ? 24.0 : 40.0;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  isTablet ? 32 : 48,
                  horizontalPadding,
                  isTablet ? 24 : 32,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(maxWidth: _maxContentWidth),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Shopping Cart',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: isTablet ? 28 : 36,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: isTablet ? 24 : 32),
                          isTablet
                              ? Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    const CartContent(),
                                    SizedBox(height: columnGap),
                                    const _OrderSummaryCard(),
                                  ],
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Expanded(
                                      flex: 3,
                                      child: CartContent(),
                                    ),
                                    SizedBox(width: columnGap),
                                    const Expanded(
                                      flex: 2,
                                      child: _OrderSummaryCard(),
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 48),
              const HexashopFooter(),
            ],
          ),
        );
      },
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  const _OrderSummaryCard();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        final isLoading = state is CartLoading;
        final subtotal = state is CartSuccess
            ? state.items.fold<int>(
                0,
                (sum, item) => sum + (item.productPrice * item.quantity),
              )
            : 0;

        VoidCallback? onCheckout;
        if (!isLoading && state is CartSuccess && state.items.isNotEmpty) {
          onCheckout = () {
            final authState = context.read<AuthBloc>().state;
            final sessionUser = Supabase.instance.client.auth.currentUser;

            developer.log(
              'AuthBloc: ${authState.runtimeType}, '
              'Supabase user: ${sessionUser?.id ?? "none"}',
              name: 'checkout_debug',
            );

            if (authState is! AuthSuccess) {
              showErrorSnackBar(
                context,
                'Not logged in. AuthBloc=${authState.runtimeType}, '
                'Supabase user=${sessionUser?.id ?? "none"}',
              );
              return;
            }

            context.read<CartBloc>().add(
                  PlaceOrderEvent(userId: authState.uid),
                );
          };
        }

        return Card(
          elevation: 3,
          margin: EdgeInsets.zero,
          color: AppColors.white,
          surfaceTintColor: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Order Summary',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(color: AppColors.black, thickness: 3),
                const SizedBox(height: 24),
                const CustomButton(),
                const SizedBox(height: 28),
                OrderSummaryTotals(
                  subtotal: subtotal,
                  onCheckout: onCheckout,
                  isLoading: isLoading,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
