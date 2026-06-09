import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/homescreen/domain/repository/product_repository.dart';

class ToggleProductFav implements UseCase<void, ToggleProductFavParams> {
  final ProductRepository productRepository;

  ToggleProductFav(this.productRepository);

  @override
  Future<Either<Failure, void>> call(ToggleProductFavParams params) async {
    return productRepository.updateProductFav(
      productId: params.productId,
      isFav: params.isFav,
    );
  }
}

class ToggleProductFavParams {
  final String productId;
  final bool isFav;

  ToggleProductFavParams({
    required this.productId,
    required this.isFav,
  });
}
