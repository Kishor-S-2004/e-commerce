class Cart {
  final String id;
  final String userId;
  final String productId;
  final int quantity;
  final String? productName;
  final String? productImageUrl;
  final int productPrice;

  Cart({
    required this.id,
    required this.userId,
    required this.productId,
    required this.quantity,
    this.productName,
    this.productImageUrl,
    this.productPrice = 0,
  });

  Cart copyWith({
    int? quantity,
    String? productName,
    String? productImageUrl,
    int? productPrice,
  }) {
    return Cart(
      id: id,
      userId: userId,
      productId: productId,
      quantity: quantity ?? this.quantity,
      productName: productName ?? this.productName,
      productImageUrl: productImageUrl ?? this.productImageUrl,
      productPrice: productPrice ?? this.productPrice,
    );
  }
}
