import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/exception.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/features/cart/data/datasource/cart_remote_data_source.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';
import 'package:product_webapp/features/cart/domain/repository/cart_repository.dart';

class CartRepositoryImpl implements CartRepository{
  final CartRemoteDataSource cartRemoteDataSource;

  CartRepositoryImpl(this.cartRemoteDataSource);
  
  @override
  Future<Either<Failure, Cart>> addToCart({required String userId, required String productId, required int quantity}) async{
    try{
      final cart = await cartRemoteDataSource.addCart(productId: productId, userId: userId, quantity: quantity);
      return right(cart);
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  }
  @override
  Future<Either<Failure, void>> removeFromCart({required String cartId}) async{
    try{
      await cartRemoteDataSource.deleteCartItem(cartId: cartId);
      return right(null);
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  }
  
  @override
  Future<Either<Failure, Cart>> updateCartQuantity({required String cartId, required int quantity}) async{
   try{
    final updatedCart = await cartRemoteDataSource.updateCartQuantity(cartId: cartId, quantity: quantity);
    return right(updatedCart);
   }on ServerException catch(e){
     return left(Failure(e.message));
   }
  }
  
  @override
  Future<Either<Failure, List<Cart>>> getCart({required String userId}) async{
    try{
     final fetchedCart= await cartRemoteDataSource.getCart(userId: userId);
     return right(List<Cart>.from(fetchedCart));
    }on ServerException catch(e){
      return left(Failure(e.message));
    }
  } 
}