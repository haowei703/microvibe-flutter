import 'package:injectable/injectable.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';

@injectable
class ConnectSocketUseCase {
  final MessageRepository repository;

  ConnectSocketUseCase(this.repository);

  void call() {
    repository.connectSocket();
  }
}
