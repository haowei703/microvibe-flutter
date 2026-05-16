part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.appStarted() = _AppStarted;
  const factory AuthEvent.loginRequested({
    required String username,
    required String password,
  }) = _LoginRequested;
  const factory AuthEvent.registerRequested({
    required String username,
    required String email,
    required String password,
    String? nickname,
  }) = _RegisterRequested;
  const factory AuthEvent.logoutRequested() = _LogoutRequested;
  const factory AuthEvent.oauthDeepLinkReceived({
    required String token,
    String? userId,
  }) = _OAuthDeepLinkReceived;
  const factory AuthEvent.userChanged(UserEntity user) = _UserChanged;
}
