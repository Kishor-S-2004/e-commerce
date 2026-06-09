import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';

abstract interface class CartRepository {
  Future<Either<Failure,Cart>> addToCart({
    required String userId,required String productId,required int quantity
  });

  Future<Either<Failure,Cart>> updateCartQuantity({
    required String cartId,
    required int quantity
  });

  Future<Either<Failure,List<Cart>>> getCart({required String userId});

  Future<Either<Failure, void>> removeFromCart({required String cartId});
}