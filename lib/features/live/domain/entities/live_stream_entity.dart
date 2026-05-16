import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:microvibe/features/auth/domain/entities/user_entity.dart';
import 'package:microvibe/features/live/domain/entities/live_status.dart';

part 'live_stream_entity.freezed.dart';

/// 直播间实体 - 业务核心对象
/// Pure Dart model with no Flutter dependencies
@freezed
sealed class LiveStreamEntity with _$LiveStreamEntity {
  const factory LiveStreamEntity({
    /// 直播间ID
    required int id,

    /// 主播用户ID
    required int ownerId,

    /// 标题
    required String title,

    /// 描述
    String? description,

    /// 封面图
    String? cover,

    /// 公告
    String? notice,

    /// 分类ID
    int? categoryId,

    /// 标签（逗号分隔）
    String? tags,

    /// 房间ID
    required String roomId,

    /// 播放地址
    String? playUrl,

    /// FLV播放地址
    String? flvUrl,

    /// WebRTC播放地址
    String? webRtcUrl,

    /// 录制地址
    String? recordUrl,

    /// 画质：1-标清，2-高清，3-超清，4-蓝光
    @Default(2) int quality,

    /// 是否竖屏
    @Default(false) bool isVertical,

    /// 观看次数
    @Default(0) int viewCount,

    /// 点赞数
    @Default(0) int likeCount,

    /// 礼物数
    @Default(0) int giftCount,

    /// 礼物总价值
    @Default(0) int giftValue,

    /// 评论数
    @Default(0) int commentCount,

    /// 分享数
    @Default(0) int shareCount,

    /// 当前在线人数
    @Default(0) int onlineCount,

    /// 峰值在线人数
    @Default(0) int peakCount,

    /// 直播状态
    @Default(LiveStatus.waiting) LiveStatus status,

    /// 开始时间
    DateTime? startedAt,

    /// 结束时间
    DateTime? endedAt,

    /// 直播时长（秒）
    @Default(0) int duration,

    /// 是否允许评论
    @Default(true) bool allowComment,

    /// 是否允许送礼物
    @Default(true) bool allowGift,

    /// 是否允许分享
    @Default(true) bool allowShare,

    /// 是否私密直播
    @Default(false) bool isPrivate,

    /// 是否有商品
    @Default(false) bool hasProducts,

    /// 商品数量
    @Default(0) int productCount,

    /// 主播信息
    UserEntity? owner,

    /// 创建时间
    required DateTime createdAt,

    /// 更新时间
    required DateTime updatedAt,
  }) = _LiveStreamEntity;
}
