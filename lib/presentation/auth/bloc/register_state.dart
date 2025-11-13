import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../data/model/auth_response_model.dart';

part 'register_state.freezed.dart';

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState.initial() = RegisterInitial;

  const factory RegisterState.loading() = RegisterLoading;

  const factory RegisterState.success(AuthResponseModel authResponse) =
      RegisterSuccess;

  const factory RegisterState.failed(String message) = RegisterFailed;
}
