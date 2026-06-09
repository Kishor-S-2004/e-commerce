import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';

abstract interface class OrderRepository {
  Future<Either<Failure, String>> placeOrder({required String userId});
}
