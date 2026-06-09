import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/utils/error_logger.dart';
import 'package:product_webapp/features/cart/domain/entity/cart.dart';
import 'package:product_webapp/features/cart/domain/usecase/get_cart.dart';
import 'package:product_webapp/features/cart/domain/usecase/insert_cart.dart';
import 'package:product_webapp/features/cart/domain/usecase/remove_cart.dart';
import 'package:product_webapp/features/cart/domain/usecase/update_cart.dart';
import 'package:product_webapp/features/order/domain/usecase/place_order.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCart _getCart;
  final InsertCart _insertCart;
  final UpdateCart _updateCart;
  final RemoveCart _removeCart;
  final PlaceOrder _placeOrder;

  CartBloc({
    required GetCart getCart,
    required InsertCart insertCart,
    required UpdateCart updateCart,
    required RemoveCart removeCart,
    required PlaceOrder placeOrder,
  })  : _getCart = getCart,
        _insertCart = insertCart,
        _updateCart = updateCart,
        _removeCart = removeCart,
        _placeOrder = placeOrder,
        super(CartInitial()) {
    on<GetCartEvent>(_onGetCart);
    on<AddToCartEvent>(_onAddToCart);
    on<UpdateCartQuantityEvent>(_onUpdateCartQuantity);
    on<RemoveCartEvent>(_onRemoveCart);
    on<PlaceOrderEvent>(_onPlaceOrder);
    on<CartResetEvent>((event, emit) => emit(CartInitial()));
  }

  Future<void> _onGetCart(
    GetCartEvent event,
    Emitter<CartState> emit,
  ) async {
    emit(CartLoading());

    final result = await _getCart(GetCartParams(userId: event.userId));

    result.fold(
      (failure) => emit(CartFailure(message: failure.message)),
      (items) => emit(CartSuccess(items: items)),
    );
  }

  Future<void> _onAddToCart(
    AddToCartEvent event,
    Emitter<CartState> emit,
  ) async {
    final result = await _insertCart(
      InsertCartParams(
        userId: event.userId,
        productId: event.productId,
        quantity: event.quantity,
      ),
    );

    result.fold(
      (failure) {
        final current = state;
        if (current is CartSuccess) {
          emit(CartSuccess(items: current.items, actionError: failure.message));
        } else {
          emit(CartFailure(message: failure.message));
        }
      },
      (_) {
        emit(CartItemAddedSuccess());
        add(GetCartEvent(userId: event.userId));
      },
    );
  }

  Future<void> _onUpdateCartQuantity(
    UpdateCartQuantityEvent event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is! CartSuccess) return;

    if (event.quantity < 1) return;

    final previousItems = currentState.items;

    emit(
      CartSuccess(
        items: _updateQuantityInList(
          previousItems,
          event.cartId,
          event.quantity,
        ),
      ),
    );

    final result = await _updateCart(
      UpdateCartParams(
        cartId: event.cartId,
        quantity: event.quantity,
      ),
    );

    result.fold(
      (failure) => emit(
        CartSuccess(items: previousItems, actionError: failure.message),
      ),
      (_) {},
    );
  }

  Future<void> _onRemoveCart(
    RemoveCartEvent event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is! CartSuccess) return;

    final previousItems = currentState.items;

    emit(
      CartSuccess(
        items: previousItems
            .where((item) => item.id != event.cartId)
            .toList(),
      ),
    );

    final result = await _removeCart(
      RemoveCartParams(cartId: event.cartId),
    );

    result.fold(
      (failure) => emit(
        CartSuccess(items: previousItems, actionError: failure.message),
      ),
      (_) {},
    );
  }

  Future<void> _onPlaceOrder(
    PlaceOrderEvent event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is! CartSuccess || currentState.items.isEmpty) return;

    final previousItems = currentState.items;

    emit(CartLoading());

    final result = await _placeOrder(PlaceOrderParams(userId: event.userId));

    result.fold(
      (failure) {
        logAppError('checkout', failure.message);
        emit(
          CartSuccess(items: previousItems, actionError: failure.message),
        );
      },
      (orderId) => emit(CartSuccess(items: [], placedOrderId: orderId)),
    );
  }

  List<Cart> _updateQuantityInList(
    List<Cart> items,
    String cartId,
    int quantity,
  ) {
    return items
        .map(
          (item) => item.id == cartId ? item.copyWith(quantity: quantity) : item,
        )
        .toList();
  }
}
