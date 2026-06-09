import 'package:get_it/get_it.dart';
import 'package:product_webapp/core/secrets/secrets.dart';
import 'package:product_webapp/features/auth/data/data_sources/auth_remote_datasource.dart';
import 'package:product_webapp/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:product_webapp/features/auth/domain/repository/auth_repository.dart';
import 'package:product_webapp/features/auth/domain/usecases/user_sign_in.dart';
import 'package:product_webapp/features/auth/domain/usecases/user_sign_out.dart';
import 'package:product_webapp/features/auth/domain/usecases/user_sign_up.dart';
import 'package:product_webapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:product_webapp/features/cart/data/datasource/cart_remote_data_source.dart';
import 'package:product_webapp/features/cart/data/repository/cart_repository_impl.dart';
import 'package:product_webapp/features/cart/domain/repository/cart_repository.dart';
import 'package:product_webapp/features/cart/domain/usecase/get_cart.dart';
import 'package:product_webapp/features/cart/domain/usecase/insert_cart.dart';
import 'package:product_webapp/features/cart/domain/usecase/remove_cart.dart';
import 'package:product_webapp/features/cart/domain/usecase/update_cart.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:product_webapp/features/order/data/datasource/order_remote_data_source.dart';
import 'package:product_webapp/features/order/data/repository/order_repository_impl.dart';
import 'package:product_webapp/features/order/domain/repository/order_repository.dart';
import 'package:product_webapp/features/order/domain/usecase/place_order.dart';
import 'package:product_webapp/features/homescreen/data/data_sources/product_remote_datasource.dart';
import 'package:product_webapp/features/homescreen/data/repository/product_repository_impl.dart';
import 'package:product_webapp/features/homescreen/domain/repository/product_repository.dart';
import 'package:product_webapp/features/homescreen/domain/usecases/get_products.dart';
import 'package:product_webapp/features/homescreen/domain/usecases/toggle_product_fav.dart';
import 'package:product_webapp/features/homescreen/presentation/bloc/products_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependency() async {
  _initAuth();
  _initProducts();
  _initCart();
  _initOrder();
  final supabase = await Supabase.initialize(
    url: Secrets.supabaseUrl,
    publishableKey: Secrets.anonKey,
  );

  serviceLocator.registerLazySingleton(() => supabase.client);
}

void _initAuth() {
  serviceLocator.registerFactory<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(serviceLocator()),
  );

  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepositoryImpl(serviceLocator()),
  );

  serviceLocator.registerFactory(() => UserSignUp(serviceLocator()));
  serviceLocator.registerFactory(() => UserSignIn(serviceLocator()));
  serviceLocator.registerFactory(() => UserSignOut(serviceLocator()));

  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      userSignUp: serviceLocator(),
      userSignIn: serviceLocator(),
      userSignOut: serviceLocator(),
      authRepository: serviceLocator(),
    ),
  );
}

void _initProducts() {
  serviceLocator.registerFactory<ProductRemoteDatasource>(
    () => ProductRemoteDatasourceImpl(serviceLocator()),
  );

  serviceLocator.registerFactory<ProductRepository>(
    () => ProductRepositoryImpl(serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => GetProductCategories(serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => ToggleProductFav(serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => ProductsBloc(
      getProductCategories: serviceLocator(),
      toggleProductFav: serviceLocator(),
    ),
  );
}

void _initCart() {
  serviceLocator.registerFactory<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(serviceLocator()),
  );

  serviceLocator.registerFactory<CartRepository>(
    () => CartRepositoryImpl(serviceLocator()),
  );

  serviceLocator.registerFactory(() => InsertCart(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateCart(serviceLocator()));
  serviceLocator.registerFactory(() => GetCart(serviceLocator()));
  serviceLocator.registerFactory(() => RemoveCart(serviceLocator()));

  serviceLocator.registerFactory(
    () => CartBloc(
      getCart: serviceLocator(),
      insertCart: serviceLocator(),
      updateCart: serviceLocator(),
      removeCart: serviceLocator(),
      placeOrder: serviceLocator(),
    ),
  );
}

void _initOrder() {
  serviceLocator.registerFactory<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(serviceLocator()),
  );

  serviceLocator.registerFactory<OrderRepository>(
    () => OrderRepositoryImpl(serviceLocator()),
  );

  serviceLocator.registerFactory(() => PlaceOrder(serviceLocator()));
}
