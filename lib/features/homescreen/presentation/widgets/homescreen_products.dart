import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/common/widgets/product_star_rating.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/utils/price_formatter.dart';
import 'package:product_webapp/core/utils/show_snackbar.dart';
import 'package:product_webapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:product_webapp/features/homescreen/domain/entity/products.dart';
import 'package:product_webapp/features/homescreen/presentation/bloc/products_bloc.dart';

List<Products> repeatProductsForDisplay(
  List<Products> products, {
  int count = 9,
}) {
  if (products.isEmpty) return products;

  return List.generate(count, (index) => products[index % products.length]);
}

class HomescreenProductSection extends StatelessWidget {
  const HomescreenProductSection({
    super.key,
    required this.title,
    required this.products,
    this.isTablet = false,
    this.displayCount = 9,
  });

  final String title;
  final List<Products> products;
  final bool isTablet;
  final int displayCount;

  static const _cardWidth = 265.0;
  static const _listHeight = 400.0;

  @override
  Widget build(BuildContext context) {
    final displayProducts = repeatProductsForDisplay(
      products,
      count: displayCount,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 40,),
        Text(
          title,
          style: TextStyle(
            fontSize: isTablet ? 28 : 36,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          'Lorem Ipsum is simply dummy text of the printingand type setting industry.',
          style: TextStyle(
            fontSize: isTablet ? 14 : 14,
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: _listHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: displayProducts.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index < displayProducts.length - 1 ? 24 : 0,
                ),
                child: SizedBox(
                  width: _cardWidth,
                  child: ProductCard(product: displayProducts[index]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Products product;

  static const _imageHeight = 300.0;

  bool get _hasImage => product.productImageUrl.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: _imageHeight,
          child: ColoredBox(
            color: AppColors.textMuted,
            child: _hasImage
                ? Image.network(
                    product.productImageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: _imageHeight,
                    errorBuilder: (_, __, ___) => const Center(
                      child: Icon(
                        Icons.image_outlined,
                        color: AppColors.white,
                        size: 48,
                      ),
                    ),
                  )
                : const Center(
                    child: Icon(
                      Icons.image_outlined,
                      color: AppColors.white,
                      size: 48,
                    ),
                  ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          color: AppColors.formBackground,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      product.productName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const ProductStarRating(),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    formatPrice(product.price),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          context.read<ProductsBloc>().add(
                                ProductFavToggled(productId: product.id),
                              );
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Icon(
                          product.productIsFav
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        onPressed: () {
                          final authState = context.read<AuthBloc>().state;
                          if (authState is AuthSuccess) {
                            context.read<CartBloc>().add(
                                  AddToCartEvent(
                                    userId: authState.uid,
                                    productId: product.id,
                                    quantity: 1,
                                  ),
                                );
                          } else {
                            showSnackBar(
                              context,
                              'Please log in to add to cart',
                            );
                          }
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(
                          Icons.shopping_cart_outlined,
                          color: AppColors.black,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
