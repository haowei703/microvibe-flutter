part of 'audit_video_bloc.dart';

@freezed
sealed class AuditVideoEvent with _$AuditVideoEvent {
  const factory AuditVideoEvent.auditRequested({
    required int id,
    required int status,
  }) = _AuditRequested;
}
