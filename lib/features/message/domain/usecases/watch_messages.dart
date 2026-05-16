import 'package:injectable/injectable.dart';
import 'package:microvibe/features/message/domain/entities/chat_message_entity.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';

@injectable
class WatchMessagesUseCase {
  final MessageRepository repository;

  WatchMessagesUseCase(this.repository);

  Stream<ChatMessageEntity> call() {
    return repository.watchMessages();
  }
}
