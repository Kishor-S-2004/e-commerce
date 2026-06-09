import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/features/homescreen/domain/entity/product_category.dart';

abstract interface class ProductRepository {
  Future<Either<Failure, List<ProductCategory>>> getProductCategories();

  Future<Either<Failure, void>> updateProductFav({
    required String productId,
    required bool isFav,
  });
}