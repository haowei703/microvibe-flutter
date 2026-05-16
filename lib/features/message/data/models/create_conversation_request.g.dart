// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_conversation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateConversationRequest _$CreateConversationRequestFromJson(
  Map<String, dynamic> json,
) => _CreateConversationRequest(
  targetUserId: (json['target_user_id'] as num).toInt(),
);

Map<String, dynamic> _$CreateConversationRequestToJson(
  _CreateConversationRequest instance,
) => <String, dynamic>{'target_user_id': instance.targetUserId};
