part of 'portal_bloc.dart';

@freezed
sealed class PortalState with _$PortalState {
  const factory PortalState.initial() = _PortalInitial;
}
