part of 'authentication_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthenticationInitial extends AuthState {}

final class AuthenticationSuccess extends AuthState {
  @override
  String toString() {
    //log("edaaa work aayada");

    return "Edaaa work aayada";
  }
}

final class AuthenticationFailure extends AuthState {
  final String error;
  AuthenticationFailure(this.error);
}
