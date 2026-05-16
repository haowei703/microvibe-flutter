import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_conversation_request.freezed.dart';
part 'create_conversation_request.g.dart';

@freezed
sealed class CreateConversationRequest with _$CreateConversationRequest {
  const factory CreateConversationRequest({
    @JsonKey(name: 'target_user_id') required int targetUserId,
  }) = _CreateConversationRequest;

  factory CreateConversationRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateConversationRequestFromJson(json);
}
