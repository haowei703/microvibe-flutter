import 'package:freezed_annotation/freezed_annotation.dart';

part 'messages_event.freezed.dart';

enum InteractionFilter {
  all('全部消息'),
  like('赞与收藏'),
  mention('提及'),
  receivedComment('收到的评论'),
  sentComment('发出的评论');

  final String label;
  const InteractionFilter(this.label);
}

@freezed
class MessagesEvent with _$MessagesEvent {
  const factory MessagesEvent.loadMessages() = _LoadMessages;
  const factory MessagesEvent.refresh() = _Refresh;
  const factory MessagesEvent.deleteSession(int conversationId) =
      _DeleteSession;
  const factory MessagesEvent.startWatching() = _StartWatching;
  const factory MessagesEvent.stopWatching() = _StopWatching;
}
