part of 'login_bloc.dart';

sealed class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}
class LoginAddEvent extends LoginEvent {
  const LoginAddEvent();
}
class LoginRemoveEvent extends LoginEvent {
  const LoginRemoveEvent();
}
  class LoginAuthenticateEvent extends LoginEvent {
    final User payload;
    const LoginAuthenticateEvent(this.payload);
  }
