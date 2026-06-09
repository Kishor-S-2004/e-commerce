import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/features/auth/domain/repository/auth_repository.dart';
import 'package:product_webapp/core/usecase/usecase.dart';
import 'package:product_webapp/features/auth/domain/usecases/user_sign_in.dart';
import 'package:product_webapp/features/auth/domain/usecases/user_sign_out.dart';
import 'package:product_webapp/features/auth/domain/usecases/user_sign_up.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserSignIn _userSignIn;
  final UserSignOut _userSignOut;
  final AuthRepository _authRepository;

  AuthBloc({
    required UserSignUp userSignUp,
    required UserSignIn userSignIn,
    required UserSignOut userSignOut,
    required AuthRepository authRepository,
  })  : _userSignUp = userSignUp,
        _userSignIn = userSignIn,
        _userSignOut = userSignOut,
        _authRepository = authRepository,
        super(AuthInitial()) {
    on<AuthSignUp>(_onAuthSignUp);
    on<AuthSignIn>(_onAuthSignIn);
    on<AuthSessionChecked>(_onAuthSessionChecked);
    on<AuthLogout>(_onAuthLogout);
  }

  void _onAuthSessionChecked(
    AuthSessionChecked event,
    Emitter<AuthState> emit,
  ) {
    final userId = _authRepository.getCurrentUserId();
    if (userId != null) {
      emit(AuthSuccess(uid: userId));
    }
  }

  void _onAuthSignUp(AuthSignUp event, Emitter<AuthState> emit) async {
    emit(AuthSignUpLoading());
    final response = await _userSignUp(
      UserSignUpParams(
        email: event.email,
        password: event.password,
        confirmPassword: event.confirmPassword,
      ),
    );
    await response.fold(
      (l) async => emit(AuthFailure(message: l.message)),
      (r) async {
        await _userSignOut(NoParams());
        emit(AuthSignUpSuccess());
      },
    );
  }

  void _onAuthSignIn(AuthSignIn event,Emitter<AuthState> emit)async{
    emit(AuthLoading());

    final response = await _userSignIn(
      UserSignInParams(email: event.email, password: event.password)
    );

    response.fold(
      (l) => emit(AuthFailure(message: l.message)),
      (r) => emit(AuthSuccess(uid: r)),
    );
  }

  Future<void> _onAuthLogout(
    AuthLogout event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await _userSignOut(NoParams());

    result.fold(
      (failure) => emit(AuthFailure(message: failure.message)),
      (_) => emit(AuthInitial()),
    );
  }
}
