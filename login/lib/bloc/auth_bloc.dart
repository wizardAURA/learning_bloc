import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) {
      // TODO: implement event handler
      on<AuthLoginRequested>((event, emit) async {
        emit(AuthLoading());
        try {
          final email = event.email;
          final password = event.password;
          if (password.length < 6) {
            return emit(
              AuthFailure('Password must be at least 6 characters long.'),
            );
          }
          await Future.delayed(const Duration(seconds: 1), () {
            return emit((AuthSuccess('Sign in successful.')));
          });
        } catch (e) {
          emit(AuthFailure(e.toString()));
        }
      });
    });
  }
}
