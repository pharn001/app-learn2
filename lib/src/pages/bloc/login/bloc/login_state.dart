part of 'login_bloc.dart';

enum AuthenStatus { loading, success, failure }

class LoginState extends Equatable {
  final int count;
  final bool isAuthen;
  const LoginState({this.count = 1, this.isAuthen = false});
  LoginState copyWith({int? count, bool? isAuthen}) {
    return LoginState(
      count: count ?? this.count,
      isAuthen: isAuthen ?? this.isAuthen,
    );
  }

  @override
  List<Object?> get props => [count, isAuthen];
}
