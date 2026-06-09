part of 'products_bloc.dart';

@immutable
sealed class ProductsState {}

final class ProductsInitial extends ProductsState {}

final class ProductLoading extends ProductsState{}

final class ProductSuccess extends ProductsState {
  final List<ProductCategory> allProducts;
  final String? favError;

  ProductSuccess({required this.allProducts, this.favError});
}

final class ProductFailure extends ProductsState{
  final String message;

  ProductFailure({required this.message});
  
}


