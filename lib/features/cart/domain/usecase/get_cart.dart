
import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';
import 'package:product_webapp/features/cart/domain/repository/cart_repository.dart';

class GetCart implements UseCase<List<Cart>,GetCartParams>{
  final CartRepository cartRepository;

  GetCart(this.cartRepository);
  @override
  Future<Either<Failure, List<Cart>>> call(GetCartParams params) async{
    return await cartRepository.getCart(userId: params.userId);
  }
}

class GetCartParams{
  final String userId;

  GetCartParams({required this.userId});
  
}