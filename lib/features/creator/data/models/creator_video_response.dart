import 'package:freezed_annotation/freezed_annotation.dart';
import 'creator_video.dart';

part 'creator_video_response.freezed.dart';
part 'creator_video_response.g.dart';

@freezed
sealed class CreatorVideoListResponse with _$CreatorVideoListResponse {
  const factory CreatorVideoListResponse({
    required List<CreatorVideo> list,
    required int total,
    required int page,
    @JsonKey(name: 'page_size') required int pageSize,
  }) = _CreatorVideoListResponse;

  factory CreatorVideoListResponse.fromJson(Map<String, dynamic> json) =>
      _$CreatorVideoListResponseFromJson(json);
}
