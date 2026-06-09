import 'package:product_webapp/features/homescreen/domain/entity/products.dart';

class ProductCategory {
  final String id;
  final String productCategory;
  final List<Products> products;

  ProductCategory({required this.id, required this.productCategory, required this.products});
}