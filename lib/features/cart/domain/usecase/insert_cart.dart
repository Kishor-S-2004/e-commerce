
import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';
import 'package:product_webapp/features/cart/domain/repository/cart_repository.dart';

class InsertCart implements UseCase<Cart,InsertCartParams>{
  final CartRepository cartRepository;

  InsertCart(this.cartRepository);
  @override
  Future<Either<Failure, Cart>> call(InsertCartParams params) async{
    return await cartRepository.addToCart(userId: params.userId, productId: params.productId, quantity: params.quantity);
  }
}

class InsertCartParams{
  final String userId;
  final String productId;
  final int quantity;

  InsertCartParams({required this.userId, required this.productId, required this.quantity});

  
}