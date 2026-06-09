import 'package:product_webapp/core/utils/price_formatter.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';

class CartModel extends Cart {
  CartModel({
    required super.id,
    required super.userId,
    required super.productId,
    required super.quantity,
    super.productName,
    super.productImageUrl,
    super.productPrice,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final product = json['products'] as Map<String, dynamic>?;

    return CartModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      productId: json['product_id'] as String,
      quantity: json['quantity'] as int,
      productName: product?['product_name'] as String?,
      productImageUrl: product?['product_image_url'] as String?,
      productPrice: parsePrice(product?['price']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'product_id': productId,
      'quantity': quantity,
    };
  }
}
