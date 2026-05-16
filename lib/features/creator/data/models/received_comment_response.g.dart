// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'received_comment_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReceivedCommentListResponse _$ReceivedCommentListResponseFromJson(
  Map<String, dynamic> json,
) => _ReceivedCommentListResponse(
  list: (json['list'] as List<dynamic>)
      .map((e) => ReceivedComment.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['page_size'] as num).toInt(),
);

Map<String, dynamic> _$ReceivedCommentListResponseToJson(
  _ReceivedCommentListResponse instance,
) => <String, dynamic>{
  'list': instance.list,
  'total': instance.total,
  'page': instance.page,
  'page_size': instance.pageSize,
};
