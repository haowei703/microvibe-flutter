import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_follow_entity.freezed.dart';

/// 关注/粉丝列表项实体
/// 用于展示关注列表和粉丝列表中的用户信息
@freezed
sealed class UserFollowEntity with _$UserFollowEntity {
  const factory UserFollowEntity({
    required int id,
    required String username,
    required String nickname,
    String? avatar,
    String? introduction,
    @Default(false) bool isFollowed,
  }) = _UserFollowEntity;
}
