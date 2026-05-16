import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'portal_event.dart';
part 'portal_state.dart';
part 'portal_bloc.freezed.dart';

@injectable
class PortalBloc extends Bloc<PortalEvent, PortalState> {
  PortalBloc() : super(const PortalState.initial()) {
    on<PortalEvent>((event, emit) {});
  }
}
