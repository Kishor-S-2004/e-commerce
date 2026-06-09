import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/homescreen/domain/entity/product_category.dart';
import 'package:product_webapp/features/homescreen/domain/repository/product_repository.dart';

class GetProductCategories implements UseCase<List<ProductCategory>, NoParams> {
  final ProductRepository productRepository;

  GetProductCategories(this.productRepository);

  @override
  Future<Either<Failure, List<ProductCategory>>> call(NoParams params) async {
    return productRepository.getProductCategories();
  }
}
