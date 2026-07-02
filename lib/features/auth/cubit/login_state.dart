part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}
final class LogInLoading extends LoginState {}

final class LogInError extends LoginState {
  final String message;
  LogInError(this.message);
}

final class LogInSuccess extends LoginState {}