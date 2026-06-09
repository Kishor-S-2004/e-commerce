import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/failures.dart';

abstract interface class AuthRepository {
  Future <Either<Failure, String>> signUpWithEmail({
    required String email,
    required String password,
      required String confirmPassword,
  });

  Future <Either<Failure, String>> signInWithEmail({
    required String email,
    required String password
  });

  String? getCurrentUserId();

  Future<Either<Failure, void>> signOut();
}
