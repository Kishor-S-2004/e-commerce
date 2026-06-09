import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/exception.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/features/homescreen/data/data_sources/product_remote_datasource.dart';
import 'package:product_webapp/features/homescreen/domain/entity/product_category.dart';
import 'package:product_webapp/features/homescreen/domain/repository/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDatasource productRemoteDatasource;

  ProductRepositoryImpl(this.productRemoteDatasource);

  @override
  Future<Either<Failure, List<ProductCategory>>> getProductCategories() async {
    try {
      final categories = await productRemoteDatasource.getProductCategories();
      return right(List<ProductCategory>.from(categories));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> updateProductFav({
    required String productId,
    required bool isFav,
  }) async {
    try {
      await productRemoteDatasource.updateProductFav(
        productId: productId,
        isFav: isFav,
      );
      return right(null);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}