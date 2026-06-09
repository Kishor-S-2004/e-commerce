part of 'cart_bloc.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}

final class CartLoading extends CartState{}

final class CartSuccess extends CartState {
  final List<Cart> items;
  final String? actionError;
  final String? placedOrderId;

  CartSuccess({
    required this.items,
    this.actionError,
    this.placedOrderId,
  });
}

final class CartFailure extends CartState {
  final String message;

  CartFailure({required this.message});
}

final class CartItemAddedSuccess extends CartState {}
