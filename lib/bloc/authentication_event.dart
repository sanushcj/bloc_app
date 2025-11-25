part of 'authentication_bloc.dart';

@immutable
sealed class AuthenticationEvent {}

final class LoginButtonPressed extends AuthenticationEvent {
final String username;
  final String password;

  LoginButtonPressed({required this.username, required this.password}); 


}
final class LogoutButtonPressed extends AuthenticationEvent {}
final class SignUpButtonPressed extends AuthenticationEvent {}
final class AuthenticationStarted extends AuthenticationEvent {}