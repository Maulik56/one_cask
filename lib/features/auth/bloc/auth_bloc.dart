import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../core/services/hive_storage.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthStarted>(_onStarted);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLoggedOut>(_onLoggedOut);
  }

  static const _loggedInKey = 'logged_in';

  Future<void> _onStarted(AuthStarted event, Emitter<AuthState> emit) async {
    final loggedIn = HiveStorage.appBox.get(_loggedInKey, defaultValue: false) as bool;
    emit(loggedIn ? Authenticated() : AuthInitial());
  }

  Future<void> _onLoginRequested(AuthLoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future<void>.delayed(const Duration(milliseconds: 800));

    final emailValid = event.email.contains('@');
    final passwordValid = event.password.length >= 6;

    if (emailValid && passwordValid) {
      await HiveStorage.appBox.put(_loggedInKey, true);
      emit(Authenticated());
    } else {
      emit(const AuthFailure('Check your email and password.'));
    }
  }

  Future<void> _onLoggedOut(AuthLoggedOut event, Emitter<AuthState> emit) async {
    await HiveStorage.appBox.put(_loggedInKey, false);
    emit(AuthInitial());
  }
}

