part of 'authentication_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthenticationInitial extends AuthState {}

final class AuthenticationSuccess extends AuthState {
}

final class AuthenticationFailure extends AuthState {
  final String error;
  AuthenticationFailure(this.error);
}

final class AuthenticationLoading extends AuthState {}
