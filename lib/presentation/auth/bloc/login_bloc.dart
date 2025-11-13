import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/model/login_request_model.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthService _authService;

  LoginBloc({AuthService? authService})
    : _authService = authService ?? AuthService(),
      super(const LoginState.initial()) {
    on<LoginRequested>(_onLoginRequested);
    on<AutoLoginRequested>(_onAutoLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<LoginState> emit,
  ) async {
    emit(const LoginState.loading());

    try {
      final loginRequest = LoginRequestModel(
        email: event.email,
        password: event.password,
      );

      final result = await _authService.login(loginRequest);

      result.fold(
        (error) => emit(LoginState.failed(error)),
        (authResponse) => emit(LoginState.success(authResponse)),
      );
    } catch (e) {
      emit(LoginState.failed('Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> _onAutoLoginRequested(
    AutoLoginRequested event,
    Emitter<LoginState> emit,
  ) async {
    emit(const LoginState.loading());

    try {
      final result = await _authService.autoLogin();

      result.fold(
        (error) => emit(const LoginState.unauthenticated()),
        (authResponse) => emit(LoginState.authenticated(authResponse)),
      );
    } catch (e) {
      emit(const LoginState.unauthenticated());
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<LoginState> emit,
  ) async {
    emit(const LoginState.loading());

    try {
      final result = await _authService.logout();

      result.fold(
        (error) => emit(LoginState.failed(error)),
        (success) => emit(const LoginState.unauthenticated()),
      );
    } catch (e) {
      emit(LoginState.failed('Logout failed: ${e.toString()}'));
    }
  }

  @override
  Future<void> close() {
    _authService.dispose();
    return super.close();
  }
}
