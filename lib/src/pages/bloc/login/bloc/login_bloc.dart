import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../models/user.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<LoginAddEvent>((event, emit) async {
      await Future.delayed(const Duration(seconds: 0), () {
        emit(state.copyWith(count: state.count + 1));
      });
    });
    on<LoginRemoveEvent>((event, emit) {
      emit(state.copyWith(count: state.count - 1));
    });
    on<LoginAuthenticateEvent>((event, emit) {
      if (event.payload.username == "admin" &&
          event.payload.Password == "123") {
        emit(state.copyWith(isAuthen: true));
      } else {
        emit(state.copyWith(isAuthen: false));
      }
    });
  }
}
