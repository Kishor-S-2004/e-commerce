import 'package:flutter/material.dart';
import 'package:product_webapp/core/theme/app_colors.dart';

class ProductStarRating extends StatelessWidget {
  const ProductStarRating({
    super.key,
    this.rating = 5,
    this.size = 14,
  });

  final int rating;
  final double size;

  static const _filledColor = Color(0xFFFFA500);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          Icons.star,
          size: size,
          color: index < rating ? _filledColor : AppColors.border,
        );
      }),
    );
  }
}
