import 'package:product_webapp/core/error/exception.dart';
import 'package:product_webapp/core/utils/error_logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class OrderRemoteDataSource {
  Future<String> placeOrder({required String userId});
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final SupabaseClient supabaseClient;

  OrderRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<String> placeOrder({required String userId}) async {
    try {
      final sessionUserId = supabaseClient.auth.currentUser?.id;
      if (sessionUserId == null) {
        throw ServerException('Not authenticated. Please log in again.');
      }

      final response = await supabaseClient.rpc(
        'place_order',
        params: {'p_user_id': sessionUserId},
      );

      if (response == null) {
        throw ServerException('Failed to place order.');
      }

      return response.toString();
    } catch (e, stackTrace) {
      logAppError('place_order', e, stackTrace);
      throw ServerException(formatAppError(e));
    }
  }
}
