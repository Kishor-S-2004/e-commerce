part of 'cart_bloc.dart';

@immutable
sealed class CartEvent {}

class AddToCartEvent extends CartEvent{
  final String userId;
  final String productId;
  final int quantity;

  AddToCartEvent({required this.userId, required this.productId, required this.quantity});
}

class UpdateCartQuantityEvent extends CartEvent{
  final String cartId;
  final int quantity;

  UpdateCartQuantityEvent({required this.cartId, required this.quantity});
}

class RemoveCartEvent extends CartEvent{
  final String cartId;

  RemoveCartEvent({required this.cartId});
  
}

class GetCartEvent extends CartEvent{
  final String userId;

  GetCartEvent({required this.userId});
}

class PlaceOrderEvent extends CartEvent {
  final String userId;

  PlaceOrderEvent({required this.userId});
}

class CartResetEvent extends CartEvent {}
