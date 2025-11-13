import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/model/auth_response_model.dart';

part 'login_state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = LoginInitial;

  const factory LoginState.loading() = LoginLoading;

  const factory LoginState.success(AuthResponseModel authResponse) =
      LoginSuccess;

  const factory LoginState.failed(String message) = LoginFailed;

  const factory LoginState.authenticated(AuthResponseModel authResponse) =
      LoginAuthenticated;

  const factory LoginState.unauthenticated() = LoginUnauthenticated;
}
