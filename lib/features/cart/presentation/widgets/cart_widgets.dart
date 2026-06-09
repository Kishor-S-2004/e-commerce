import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/common/widgets/loader.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/utils/price_formatter.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';

const _headerStyle = TextStyle(
  fontWeight: FontWeight.w700,
  fontSize: 15,
  color: AppColors.textPrimary,
);

const _cellStyle = TextStyle(fontSize: 15, color: AppColors.textPrimary);

class CartItemsTable extends StatelessWidget {
  const CartItemsTable({super.key, required this.items});

  final List<Cart> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: Text(
            'Your cart is empty.',
            style: TextStyle(color: AppColors.textPrimary),
          ),
        ),
      );
    }

    return DataTable(
      headingRowHeight: 44,
      dataRowMinHeight: 88,
      dataRowMaxHeight: 88,
      columnSpacing: 24,
      horizontalMargin: 0,
      dividerThickness: 0,
      border: const TableBorder(),
      columns: const [
        DataColumn(label: SizedBox(width: 72)),
        DataColumn(label: Text('Name', style: _headerStyle)),
        DataColumn(label: Text('Amount', style: _headerStyle)),
        DataColumn(label: Text('Quantity', style: _headerStyle)),
        DataColumn(label: SizedBox(width: 40)),
      ],
      rows: items.map((item) {
        return DataRow(
          cells: [
            DataCell(_CartThumbnail(imageUrl: item.productImageUrl)),
            DataCell(
              Text(
                item.productName ?? 'Unnamed product',
                style: _cellStyle,
              ),
            ),
            DataCell(
              Text(
                formatPrice(item.productPrice),
                style: _cellStyle,
              ),
            ),
            DataCell(
              _QuantitySelector(
                quantity: item.quantity,
                onDecrease: item.quantity > 1
                    ? () => context.read<CartBloc>().add(
                          UpdateCartQuantityEvent(
                            cartId: item.id,
                            quantity: item.quantity - 1,
                          ),
                        )
                    : null,
                onIncrease: () => context.read<CartBloc>().add(
                      UpdateCartQuantityEvent(
                        cartId: item.id,
                        quantity: item.quantity + 1,
                      ),
                    ),
              ),
            ),
            DataCell(
              IconButton(
                onPressed: () => context.read<CartBloc>().add(
                      RemoveCartEvent(cartId: item.id),
                    ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: const Icon(
                  Icons.delete_outline,
                  color: AppColors.textSecondary,
                  size: 22,
                ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}

class _CartThumbnail extends StatelessWidget {
  const _CartThumbnail({this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return ClipRRect(
      child: Container(
        width: 72,
        height: 72,
        color: AppColors.formBackground,
        child: hasImage
            ? Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.image_outlined,
                  color: AppColors.textMuted,
                ),
              )
            : const Icon(Icons.image_outlined, color: AppColors.textMuted),
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  const _QuantitySelector({
    required this.quantity,
    required this.onIncrease,
    this.onDecrease,
  });

  final int quantity;
  final VoidCallback? onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onDecrease,
          child: Icon(
            Icons.remove,
            size: 18,
            color: onDecrease == null ? AppColors.border : AppColors.black,
          ),
        ),
        Container(
          width: 36,
          height: 32,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.08),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text('$quantity', style: _cellStyle),
        ),
        InkWell(onTap: onIncrease, child: const Icon(Icons.add, size: 18)),
      ],
    );
  }
}

class CartContent extends StatelessWidget {
  const CartContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        if (state is CartLoading || state is CartInitial) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: Loader()),
          );
        }

        if (state is CartFailure) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Column(
              children: [
                Text(
                  state.message,
                  style: const TextStyle(color: AppColors.textPrimary),
                ),
              ],
            ),
          );
        }

        if (state is CartSuccess) {
          return CartItemsTable(items: state.items);
        }

        return const SizedBox.shrink();
      },
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.black),
      ),
      child: const Center(
        child: Text(
          'Have a promo code',
          style: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.w400,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}

class OrderSummaryTotals extends StatelessWidget {
  const OrderSummaryTotals({
    super.key,
    this.subtotal = 0,
    this.shipping = 10,
    this.onCheckout,
    this.isLoading = false,
  });

  final int subtotal;
  final int shipping;
  final VoidCallback? onCheckout;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final orderTotal = subtotal + shipping;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SummaryRow(label: 'Payable Amount', value: formatPrice(subtotal)),
        const SizedBox(height: 16),
        _SummaryRow(label: 'Shipping', value: formatPrice(shipping)),
        const SizedBox(height: 20),
        const Divider(color: AppColors.black, thickness: 1, height: 1),
        const SizedBox(height: 20),
        _SummaryRow(
          label: 'Order Total',
          value: formatPrice(orderTotal),
          isBold: true,
        ),
        const SizedBox(height: 28),
        SizedBox(
          height: 50,
          child: OutlinedButton(
            onPressed: isLoading ? null : onCheckout,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.black,
              side: const BorderSide(color: AppColors.black, width: 2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(0),
              ),
            ),
            child: isLoading
                ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'Proceed To Checkout',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  final String label;
  final String value;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 18 : 16,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 18 : 16,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
