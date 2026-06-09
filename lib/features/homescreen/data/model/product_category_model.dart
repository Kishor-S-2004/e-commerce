import 'package:product_webapp/features/homescreen/data/model/product_model.dart';
import 'package:product_webapp/features/homescreen/domain/entity/product_category.dart';
import 'package:product_webapp/features/homescreen/domain/entity/products.dart';

class ProductCategoryModel extends ProductCategory {
  ProductCategoryModel({
    required super.id,
    required super.productCategory,
    required super.products,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    final productList = json['products'] as List? ?? [];

    final parsedProducts = productList
        .map((p) => ProductModel.fromJson(p as Map<String, dynamic>))
        .toList();

    return ProductCategoryModel(
      id: json['product_category_id'] as String,
      productCategory: json['product_category'] as String? ?? 'Unknown',
      products: List<Products>.from(parsedProducts),
    );
  }
}
