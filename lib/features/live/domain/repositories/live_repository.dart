import 'package:dartz/dartz.dart';
import 'package:microvibe/core/error/failures.dart';
import 'package:microvibe/core/network/page_data.dart';
import 'package:microvibe/features/live/domain/entities/live_status.dart';
import 'package:microvibe/features/live/domain/entities/live_stream_entity.dart';

/// 直播仓库抽象接口
/// 定义直播相关的所有数据操作
abstract class LiveRepository {
  /// 获取直播列表（分页）
  /// [page] 页码
  /// [pageSize] 每页数量
  /// [status] 直播状态过滤（可选）
  Task<Either<Failure, PageData<LiveStreamEntity>>> getLiveList({
    required int page,
    int pageSize = 20,
    LiveStatus? status,
  });

  /// 获取直播间详情
  /// [id] 直播间ID
  Task<Either<Failure, LiveStreamEntity>> getLiveDetail(int id);

  /// 根据房间ID获取直播间
  /// [roomId] 房间ID
  Task<Either<Failure, LiveStreamEntity>> getLiveByRoomId(String roomId);

  /// 创建直播间
  /// [title] 标题
  /// [description] 描述
  /// [cover] 封面图
  /// [categoryId] 分类ID
  /// [isVertical] 是否竖屏
  Task<Either<Failure, LiveStreamEntity>> createLive({
    required String title,
    String? description,
    String? cover,
    int? categoryId,
    bool isVertical = false,
  });

  /// 开始直播
  /// [id] 直播间ID
  Task<Either<Failure, LiveStreamEntity>> startLive(int id);

  /// 结束直播
  /// [id] 直播间ID
  Task<Either<Failure, LiveStreamEntity>> endLive(int id);

  /// 删除直播间
  /// [id] 直播间ID
  Task<Either<Failure, void>> deleteLive(int id);

  /// 点赞直播
  /// [id] 直播间ID
  Task<Either<Failure, void>> likeLive(int id);

  /// 获取我的直播间
  Task<Either<Failure, List<LiveStreamEntity>>> getMyLives();

  /// 加入直播间
  /// [roomId] 房间ID
  Task<Either<Failure, void>> joinLive(String roomId);

  /// 离开直播间
  /// [roomId] 房间ID
  Task<Either<Failure, void>> leaveLive(String roomId);
}
