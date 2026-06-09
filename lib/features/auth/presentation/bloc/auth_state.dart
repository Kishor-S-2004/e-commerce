part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthSignUpLoading extends AuthState {}

final class AuthSuccess extends AuthState{
  final String uid;

  AuthSuccess({required this.uid});
  
}

final class AuthFailure extends AuthState {
  final String message;

  AuthFailure({required this.message});
}

final class AuthSignUpSuccess extends AuthState {}
