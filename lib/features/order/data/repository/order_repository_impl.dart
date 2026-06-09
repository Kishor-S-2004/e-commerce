import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/exception.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/features/order/data/datasource/order_remote_data_source.dart';
import 'package:product_webapp/features/order/domain/repository/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource orderRemoteDataSource;

  OrderRepositoryImpl(this.orderRemoteDataSource);

  @override
  Future<Either<Failure, String>> placeOrder({required String userId}) async {
    try {
      final orderId =
          await orderRemoteDataSource.placeOrder(userId: userId);
      return right(orderId);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}
