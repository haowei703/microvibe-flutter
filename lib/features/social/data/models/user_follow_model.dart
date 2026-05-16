import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/social/domain/entities/user_follow_entity.dart';

part 'user_follow_model.freezed.dart';
part 'user_follow_model.g.dart';

/// 关注/粉丝列表项数据模型
@freezed
sealed class UserFollowModel with _$UserFollowModel {
  const UserFollowModel._();

  const factory UserFollowModel({
    required int id,
    required String username,
    required String nickname,
    String? avatar,
    String? introduction,
    @Default(false) @JsonKey(name: 'is_followed') bool isFollowed,
  }) = _UserFollowModel;

  factory UserFollowModel.fromJson(Map<String, dynamic> json) =>
      _$UserFollowModelFromJson(json);

  /// 转换为领域实体
  UserFollowEntity toEntity() => UserFollowEntity(
    id: id,
    username: username,
    nickname: nickname,
    avatar: avatar,
    introduction: introduction,
    isFollowed: isFollowed,
  );
}
