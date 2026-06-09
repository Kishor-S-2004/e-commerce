import 'package:product_webapp/core/utils/price_formatter.dart';
import 'package:product_webapp/features/homescreen/domain/entity/products.dart';

class ProductModel extends Products {
  ProductModel({
    required super.id,
    required super.productCategoryId,
    required super.productImageUrl,
    required super.productName,
    required super.price,
    required super.productIsFav,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      productCategoryId: json['product_category_id'] as String? ?? '',
      productImageUrl: json['product_image_url'] as String? ?? '',
      productName: json['product_name'] as String? ?? 'Unnamed product',
      price: parsePrice(json['price']),
      productIsFav: json['product_isFav'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_category_id': productCategoryId,
      'product_image_url': productImageUrl,
      'product_name': productName,
      'price': price,
      'product_isFav': productIsFav,
    };
  }
}
