import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/service/auth_service.dart';
import '../../../data/model/register_request_model.dart';
import 'register_event.dart';
import 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final AuthService _authService;

  RegisterBloc({AuthService? authService})
    : _authService = authService ?? AuthService(),
      super(const RegisterState.initial()) {
    on<RegisterRequested>(_onRegisterRequested);
    on<RegisterReset>(_onRegisterReset);
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<RegisterState> emit,
  ) async {
    emit(const RegisterState.loading());

    try {
      final registerRequest = RegisterRequestModel(
        name: event.name,
        email: event.email,
        password: event.password,
        passwordConfirmation: event.passwordConfirmation,
      );

      final result = await _authService.register(registerRequest);

      result.fold(
        (error) {
          emit(RegisterState.failed(error));
        },
        (authResponse) {
          emit(RegisterState.success(authResponse));
        },
      );
    } catch (e) {
      emit(RegisterState.failed('Unexpected error: ${e.toString()}'));
    }
  }

  void _onRegisterReset(RegisterReset event, Emitter<RegisterState> emit) {
    emit(const RegisterState.initial());
  }

  @override
  Future<void> close() {
    _authService.dispose();
    return super.close();
  }
}
