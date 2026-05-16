part of 'register_bloc.dart';

@freezed
sealed class RegisterEvent with _$RegisterEvent {
  const factory RegisterEvent.registerRequested({
    required String username,
    required String email,
    required String password,
    String? nickname,
  }) = _RegisterRequested;
}
