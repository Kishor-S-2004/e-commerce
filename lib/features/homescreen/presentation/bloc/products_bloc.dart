import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/homescreen/domain/entity/product_category.dart';
import 'package:product_webapp/features/homescreen/domain/entity/products.dart';
import 'package:product_webapp/features/homescreen/domain/usecases/get_products.dart';
import 'package:product_webapp/features/homescreen/domain/usecases/toggle_product_fav.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProductCategories _getProductCategories;
  final ToggleProductFav _toggleProductFav;

  ProductsBloc({
    required GetProductCategories getProductCategories,
    required ToggleProductFav toggleProductFav,
  })  : _getProductCategories = getProductCategories,
        _toggleProductFav = toggleProductFav,
        super(ProductsInitial()) {
    on<FetchProductCategories>(_onFetchProductCategories);
    on<ProductFavToggled>(_onProductFavToggled);
  }

  Future<void> _onFetchProductCategories(
    FetchProductCategories event,
    Emitter<ProductsState> emit,
  ) async {
    emit(ProductLoading());

    final result = await _getProductCategories(NoParams());

    result.fold(
      (failure) => emit(ProductFailure(message: failure.message)),
      (categories) => emit(ProductSuccess(allProducts: categories, favError: null)),
    );
  }

  Future<void> _onProductFavToggled(
    ProductFavToggled event,
    Emitter<ProductsState> emit,
  ) async {
    final currentState = state;
    if (currentState is! ProductSuccess) return;

    final product = _findProduct(currentState.allProducts, event.productId);
    if (product == null) return;

    final newIsFav = !product.productIsFav;
    final previousCategories = currentState.allProducts;

    emit(ProductSuccess(allProducts: _updateFavInCategories(
          previousCategories,
          event.productId,
          newIsFav,
        ),
        favError: null,
      ),
    );

    final result = await _toggleProductFav(
      ToggleProductFavParams(
        productId: event.productId,
        isFav: newIsFav,
      ),
    );

    result.fold(
      (failure) => emit(
        ProductSuccess(
          allProducts: previousCategories,
          favError: failure.message,
        ),
      ),
      (_) {},
    );
  }

  Products? _findProduct(List<ProductCategory> categories, String productId) {
    for (final category in categories) {
      for (final product in category.products) {
        if (product.id == productId) return product;
      }
    }
    return null;
  }

  List<ProductCategory> _updateFavInCategories(
    List<ProductCategory> categories,
    String productId,
    bool isFav,
  ) {
    return categories
        .map(
          (category) => ProductCategory(
            id: category.id,
            productCategory: category.productCategory,
            products: category.products
                .map(
                  (product) => product.id == productId
                      ? product.copyWith(productIsFav: isFav)
                      : product,
                )
                .toList(),
          ),
        )
        .toList();
  }
}
