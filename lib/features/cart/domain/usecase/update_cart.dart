
import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';
import 'package:product_webapp/features/cart/domain/repository/cart_repository.dart';

class UpdateCart implements UseCase<Cart,UpdateCartParams>{
  final CartRepository cartRepository;

  UpdateCart(this.cartRepository);
  @override
  Future<Either<Failure, Cart>> call(UpdateCartParams params) async{
    return await cartRepository.updateCartQuantity(cartId: params.cartId, quantity: params.quantity);
  }
}

class UpdateCartParams{
  final String cartId;
  final int quantity;

  UpdateCartParams({required this.cartId, required this.quantity});

  
}