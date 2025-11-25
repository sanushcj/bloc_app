import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthState> {
  AuthenticationBloc() : super(AuthenticationInitial()) {
    on<LoginButtonPressed>((event, emit) {

      if (event.username == 'user' && event.password == 'password') {
        emit(AuthenticationFailure('goooooooooo'));
        emit(AuthenticationSuccess());
      } else {
        emit(AuthenticationFailure('Invalid username or password'));
      }

    });
  }
}
