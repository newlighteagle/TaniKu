import '../../domain/entities/app_user.dart';

sealed class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  Authenticated(this.user);

  final AppUser user;
}

class Unauthenticated extends AuthState {}

class AuthFailure extends AuthState {
  AuthFailure(this.message);

  final String message;
}
