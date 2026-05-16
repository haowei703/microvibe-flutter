import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/admin/domain/usecases/audit_video_usecase.dart';

part 'audit_video_event.dart';
part 'audit_video_state.dart';
part 'audit_video_bloc.freezed.dart';

@injectable
class AuditVideoBloc extends Bloc<AuditVideoEvent, AuditVideoState> {
  final AuditVideoUseCase _auditVideoUseCase;

  AuditVideoBloc(this._auditVideoUseCase)
    : super(const AuditVideoState.initial()) {
    on<_AuditRequested>(_onAuditRequested);
  }

  Future<void> _onAuditRequested(
    _AuditRequested event,
    Emitter<AuditVideoState> emit,
  ) async {
    emit(const AuditVideoState.loading());
    final result = await _auditVideoUseCase(
      AuditVideoParams(id: event.id, status: event.status),
    ).run();

    result.fold(
      (failure) => emit(AuditVideoState.failure(failure.message)),
      (_) => emit(const AuditVideoState.success()),
    );
  }
}
