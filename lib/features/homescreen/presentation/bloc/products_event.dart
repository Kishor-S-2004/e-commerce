part of 'products_bloc.dart';

@immutable
sealed class ProductsEvent {}

class FetchProductCategories extends ProductsEvent {}

class ProductFavToggled extends ProductsEvent {
  final String productId;

  ProductFavToggled({required this.productId});
}
