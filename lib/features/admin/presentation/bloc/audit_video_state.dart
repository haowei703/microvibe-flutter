part of 'audit_video_bloc.dart';

@freezed
sealed class AuditVideoState with _$AuditVideoState {
  const factory AuditVideoState.initial() = _Initial;
  const factory AuditVideoState.loading() = _Loading;
  const factory AuditVideoState.success() = _Success;
  const factory AuditVideoState.failure(String message) = _Failure;
}
