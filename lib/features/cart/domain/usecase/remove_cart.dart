
import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/cart/domain/repository/cart_repository.dart';

class RemoveCart implements UseCase<void,RemoveCartParams>{
  final CartRepository cartRepository;

  RemoveCart(this.cartRepository);
  @override
  Future<Either<Failure, void>> call(RemoveCartParams params) async{
    return await cartRepository.removeFromCart(cartId: params.cartId);
  }
}

class RemoveCartParams{
  final String cartId;

  RemoveCartParams({required this.cartId});
  
}