import 'package:fpdart/fpdart.dart';
import 'package:product_webapp/core/error/exception.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/features/auth/data/data_sources/auth_remote_datasource.dart';
import 'package:product_webapp/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource remoteDatasource;
  AuthRepositoryImpl(this.remoteDatasource);

  @override
  Future<Either<Failure, String>> signInWithEmail({
    required String email,
    required String password,
  }) async{
   try{
    final userId = await remoteDatasource.signInwithEmail(email: email, password: password);
    return right(userId); 
   }on ServerException catch(e){
    return left(Failure(e.message));
   }
  }

  @override
  String? getCurrentUserId() => remoteDatasource.getCurrentUserId();

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await remoteDatasource.signOut();
      return right(null);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> signUpWithEmail({
    required String confirmPassword,
    required String email,
    required String password,
  }) async {
    try {
      final user = await remoteDatasource.signUpwithEmail(
        confirmPassword: confirmPassword,
        email: email,
        password: password,
      );
      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }
}
