import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}
//==> when app is loading
class AuthLoading extends AuthState {}
//==> when user logged in
class AuthAuthenticated extends AuthState {
  final User user;
  AuthAuthenticated(this.user);
}
//==> if log in failed
class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}
