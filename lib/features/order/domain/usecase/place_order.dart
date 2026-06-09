import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/order/domain/repository/order_repository.dart';

class PlaceOrder implements UseCase<String, PlaceOrderParams> {
  final OrderRepository orderRepository;

  PlaceOrder(this.orderRepository);

  @override
  Future<Either<Failure, String>> call(PlaceOrderParams params) {
    return orderRepository.placeOrder(userId: params.userId);
  }
}

class PlaceOrderParams {
  final String userId;

  PlaceOrderParams({required this.userId});
}
