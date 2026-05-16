part of 'video_action_bloc.dart';

@freezed
sealed class VideoActionState with _$VideoActionState {
  const factory VideoActionState({
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _VideoActionState;
}
