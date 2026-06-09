class Products {
  final String id;
  final String productCategoryId;
  final String productImageUrl;
  final String productName;
  final int price;
  final bool productIsFav;

  Products({
    required this.id,
    required this.productCategoryId,
    required this.productImageUrl,
    required this.productName,
    required this.price,
    required this.productIsFav,
  });

  Products copyWith({bool? productIsFav}) {
    return Products(
      id: id,
      productCategoryId: productCategoryId,
      productImageUrl: productImageUrl,
      productName: productName,
      price: price,
      productIsFav: productIsFav ?? this.productIsFav,
    );
  }
}
