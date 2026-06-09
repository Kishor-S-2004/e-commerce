part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignUp extends AuthEvent{
  final String email;
  final String password;
  final String confirmPassword;

  AuthSignUp({required this.email, required this.password, required this.confirmPassword});
}


final class AuthSignIn extends AuthEvent{
  final String email;
  final String password;

  AuthSignIn({required this.email, required this.password});
}

final class AuthSessionChecked extends AuthEvent {}

final class AuthLogout extends AuthEvent {}
