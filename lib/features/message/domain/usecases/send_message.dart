import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/features/message/domain/repositories/message_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SendMessageUseCase {
  final MessageRepository repository;

  SendMessageUseCase(this.repository);

  Task<Either<Failure, void>> call({
    required int conversationId,
    required String content,
    int type = 1,
    String? mediaUrl,
    int? videoId,
  }) {
    return repository.sendMessage(
      conversationId: conversationId,
      content: content,
      type: type,
      mediaUrl: mediaUrl,
      videoId: videoId,
    );
  }
}
