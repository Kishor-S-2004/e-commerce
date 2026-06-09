import 'package:fpdart/src/either.dart';
import 'package:product_webapp/core/error/failures.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/auth/domain/repository/auth_repository.dart';

class UserSignUp implements UseCase<String, UserSignUpParams> {
  final AuthRepository authRepository;

  UserSignUp(this.authRepository);

  @override
  Future<Either<Failure, String>> call(UserSignUpParams params) async {
    if(params.password != params.confirmPassword){
      return left(Failure('Passwords do not match'));
    }
    return await authRepository.signUpWithEmail(
      confirmPassword: params.confirmPassword,
      email: params.email,
      password: params.password,
    );
  }
}

class UserSignUpParams {
  final String email;
  final String password;
  final String confirmPassword;

  UserSignUpParams({
    required this.email,
    required this.password,
    required this.confirmPassword,
  });
}
