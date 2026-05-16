import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/auth/domain/usecases/register_usecase.dart';

part 'register_bloc.freezed.dart';
part 'register_event.dart';
part 'register_state.dart';

@injectable
class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUseCase _registerUseCase;

  RegisterBloc(this._registerUseCase) : super(const RegisterState.initial()) {
    on<_RegisterRequested>(_onRegisterRequested);
  }

  Future<void> _onRegisterRequested(
    _RegisterRequested event,
    Emitter<RegisterState> emit,
  ) async {
    emit(const RegisterState.loading());
    final result = await _registerUseCase(
      RegisterParams(
        username: event.username,
        email: event.email,
        password: event.password,
        nickname: event.nickname,
      ),
    ).run();
    result.fold(
      (failure) => emit(RegisterState.failure(failure.message)),
      (user) => emit(RegisterState.success(user)),
    );
  }
}
