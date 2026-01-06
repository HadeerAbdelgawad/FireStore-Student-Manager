part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

//signup
class SignUpInitial extends AuthState {}
class SignUpLoading extends AuthState {}
class SignUpSuccess extends AuthState {}
class SignUpFailure extends AuthState {}

//login
class LoginInitial extends AuthState {}
class LoginLoading extends AuthState {}
class LoginSuccess extends AuthState {}
class LoginFailure extends AuthState {}
