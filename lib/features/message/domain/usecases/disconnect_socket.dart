import 'package:injectable/injectable.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';

@injectable
class DisconnectSocketUseCase {
  final MessageRepository repository;

  DisconnectSocketUseCase(this.repository);

  void call() {
    repository.disconnectSocket();
  }
}
