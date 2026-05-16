import 'package:freezed_annotation/freezed_annotation.dart';

part 'send_message_request.freezed.dart';
part 'send_message_request.g.dart';

@freezed
sealed class SendMessageRequest with _$SendMessageRequest {
  const factory SendMessageRequest({
    @JsonKey(name: 'conversation_id') required int conversationId,
    required String content,
    required int type,
    @JsonKey(name: 'media_url') String? mediaUrl,
    @JsonKey(name: 'video_id') int? videoId,
  }) = _SendMessageRequest;

  factory SendMessageRequest.fromJson(Map<String, dynamic> json) =>
      _$SendMessageRequestFromJson(json);
}
