// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_stream_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LiveStreamEntity {

/// 直播间ID
 int get id;/// 主播用户ID
 int get ownerId;/// 标题
 String get title;/// 描述
 String? get description;/// 封面图
 String? get cover;/// 公告
 String? get notice;/// 分类ID
 int? get categoryId;/// 标签（逗号分隔）
 String? get tags;/// 房间ID
 String get roomId;/// 播放地址
 String? get playUrl;/// FLV播放地址
 String? get flvUrl;/// WebRTC播放地址
 String? get webRtcUrl;/// 录制地址
 String? get recordUrl;/// 画质：1-标清，2-高清，3-超清，4-蓝光
 int get quality;/// 是否竖屏
 bool get isVertical;/// 观看次数
 int get viewCount;/// 点赞数
 int get likeCount;/// 礼物数
 int get giftCount;/// 礼物总价值
 int get giftValue;/// 评论数
 int get commentCount;/// 分享数
 int get shareCount;/// 当前在线人数
 int get onlineCount;/// 峰值在线人数
 int get peakCount;/// 直播状态
 LiveStatus get status;/// 开始时间
 DateTime? get startedAt;/// 结束时间
 DateTime? get endedAt;/// 直播时长（秒）
 int get duration;/// 是否允许评论
 bool get allowComment;/// 是否允许送礼物
 bool get allowGift;/// 是否允许分享
 bool get allowShare;/// 是否私密直播
 bool get isPrivate;/// 是否有商品
 bool get hasProducts;/// 商品数量
 int get productCount;/// 主播信息
 UserEntity? get owner;/// 创建时间
 DateTime get createdAt;/// 更新时间
 DateTime get updatedAt;
/// Create a copy of LiveStreamEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveStreamEntityCopyWith<LiveStreamEntity> get copyWith => _$LiveStreamEntityCopyWithImpl<LiveStreamEntity>(this as LiveStreamEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveStreamEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.playUrl, playUrl) || other.playUrl == playUrl)&&(identical(other.flvUrl, flvUrl) || other.flvUrl == flvUrl)&&(identical(other.webRtcUrl, webRtcUrl) || other.webRtcUrl == webRtcUrl)&&(identical(other.recordUrl, recordUrl) || other.recordUrl == recordUrl)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.isVertical, isVertical) || other.isVertical == isVertical)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.giftCount, giftCount) || other.giftCount == giftCount)&&(identical(other.giftValue, giftValue) || other.giftValue == giftValue)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.onlineCount, onlineCount) || other.onlineCount == onlineCount)&&(identical(other.peakCount, peakCount) || other.peakCount == peakCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.allowGift, allowGift) || other.allowGift == allowGift)&&(identical(other.allowShare, allowShare) || other.allowShare == allowShare)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&(identical(other.hasProducts, hasProducts) || other.hasProducts == hasProducts)&&(identical(other.productCount, productCount) || other.productCount == productCount)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,ownerId,title,description,cover,notice,categoryId,tags,roomId,playUrl,flvUrl,webRtcUrl,recordUrl,quality,isVertical,viewCount,likeCount,giftCount,giftValue,commentCount,shareCount,onlineCount,peakCount,status,startedAt,endedAt,duration,allowComment,allowGift,allowShare,isPrivate,hasProducts,productCount,owner,createdAt,updatedAt]);

@override
String toString() {
  return 'LiveStreamEntity(id: $id, ownerId: $ownerId, title: $title, description: $description, cover: $cover, notice: $notice, categoryId: $categoryId, tags: $tags, roomId: $roomId, playUrl: $playUrl, flvUrl: $flvUrl, webRtcUrl: $webRtcUrl, recordUrl: $recordUrl, quality: $quality, isVertical: $isVertical, viewCount: $viewCount, likeCount: $likeCount, giftCount: $giftCount, giftValue: $giftValue, commentCount: $commentCount, shareCount: $shareCount, onlineCount: $onlineCount, peakCount: $peakCount, status: $status, startedAt: $startedAt, endedAt: $endedAt, duration: $duration, allowComment: $allowComment, allowGift: $allowGift, allowShare: $allowShare, isPrivate: $isPrivate, hasProducts: $hasProducts, productCount: $productCount, owner: $owner, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $LiveStreamEntityCopyWith<$Res>  {
  factory $LiveStreamEntityCopyWith(LiveStreamEntity value, $Res Function(LiveStreamEntity) _then) = _$LiveStreamEntityCopyWithImpl;
@useResult
$Res call({
 int id, int ownerId, String title, String? description, String? cover, String? notice, int? categoryId, String? tags, String roomId, String? playUrl, String? flvUrl, String? webRtcUrl, String? recordUrl, int quality, bool isVertical, int viewCount, int likeCount, int giftCount, int giftValue, int commentCount, int shareCount, int onlineCount, int peakCount, LiveStatus status, DateTime? startedAt, DateTime? endedAt, int duration, bool allowComment, bool allowGift, bool allowShare, bool isPrivate, bool hasProducts, int productCount, UserEntity? owner, DateTime createdAt, DateTime updatedAt
});


$UserEntityCopyWith<$Res>? get owner;

}
/// @nodoc
class _$LiveStreamEntityCopyWithImpl<$Res>
    implements $LiveStreamEntityCopyWith<$Res> {
  _$LiveStreamEntityCopyWithImpl(this._self, this._then);

  final LiveStreamEntity _self;
  final $Res Function(LiveStreamEntity) _then;

/// Create a copy of LiveStreamEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? title = null,Object? description = freezed,Object? cover = freezed,Object? notice = freezed,Object? categoryId = freezed,Object? tags = freezed,Object? roomId = null,Object? playUrl = freezed,Object? flvUrl = freezed,Object? webRtcUrl = freezed,Object? recordUrl = freezed,Object? quality = null,Object? isVertical = null,Object? viewCount = null,Object? likeCount = null,Object? giftCount = null,Object? giftValue = null,Object? commentCount = null,Object? shareCount = null,Object? onlineCount = null,Object? peakCount = null,Object? status = null,Object? startedAt = freezed,Object? endedAt = freezed,Object? duration = null,Object? allowComment = null,Object? allowGift = null,Object? allowShare = null,Object? isPrivate = null,Object? hasProducts = null,Object? productCount = null,Object? owner = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String?,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,playUrl: freezed == playUrl ? _self.playUrl : playUrl // ignore: cast_nullable_to_non_nullable
as String?,flvUrl: freezed == flvUrl ? _self.flvUrl : flvUrl // ignore: cast_nullable_to_non_nullable
as String?,webRtcUrl: freezed == webRtcUrl ? _self.webRtcUrl : webRtcUrl // ignore: cast_nullable_to_non_nullable
as String?,recordUrl: freezed == recordUrl ? _self.recordUrl : recordUrl // ignore: cast_nullable_to_non_nullable
as String?,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,isVertical: null == isVertical ? _self.isVertical : isVertical // ignore: cast_nullable_to_non_nullable
as bool,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,giftCount: null == giftCount ? _self.giftCount : giftCount // ignore: cast_nullable_to_non_nullable
as int,giftValue: null == giftValue ? _self.giftValue : giftValue // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,shareCount: null == shareCount ? _self.shareCount : shareCount // ignore: cast_nullable_to_non_nullable
as int,onlineCount: null == onlineCount ? _self.onlineCount : onlineCount // ignore: cast_nullable_to_non_nullable
as int,peakCount: null == peakCount ? _self.peakCount : peakCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LiveStatus,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,allowGift: null == allowGift ? _self.allowGift : allowGift // ignore: cast_nullable_to_non_nullable
as bool,allowShare: null == allowShare ? _self.allowShare : allowShare // ignore: cast_nullable_to_non_nullable
as bool,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,hasProducts: null == hasProducts ? _self.hasProducts : hasProducts // ignore: cast_nullable_to_non_nullable
as bool,productCount: null == productCount ? _self.productCount : productCount // ignore: cast_nullable_to_non_nullable
as int,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserEntity?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of LiveStreamEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// Adds pattern-matching-related methods to [LiveStreamEntity].
extension LiveStreamEntityPatterns on LiveStreamEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LiveStreamEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LiveStreamEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LiveStreamEntity value)  $default,){
final _that = this;
switch (_that) {
case _LiveStreamEntity():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LiveStreamEntity value)?  $default,){
final _that = this;
switch (_that) {
case _LiveStreamEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int ownerId,  String title,  String? description,  String? cover,  String? notice,  int? categoryId,  String? tags,  String roomId,  String? playUrl,  String? flvUrl,  String? webRtcUrl,  String? recordUrl,  int quality,  bool isVertical,  int viewCount,  int likeCount,  int giftCount,  int giftValue,  int commentCount,  int shareCount,  int onlineCount,  int peakCount,  LiveStatus status,  DateTime? startedAt,  DateTime? endedAt,  int duration,  bool allowComment,  bool allowGift,  bool allowShare,  bool isPrivate,  bool hasProducts,  int productCount,  UserEntity? owner,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LiveStreamEntity() when $default != null:
return $default(_that.id,_that.ownerId,_that.title,_that.description,_that.cover,_that.notice,_that.categoryId,_that.tags,_that.roomId,_that.playUrl,_that.flvUrl,_that.webRtcUrl,_that.recordUrl,_that.quality,_that.isVertical,_that.viewCount,_that.likeCount,_that.giftCount,_that.giftValue,_that.commentCount,_that.shareCount,_that.onlineCount,_that.peakCount,_that.status,_that.startedAt,_that.endedAt,_that.duration,_that.allowComment,_that.allowGift,_that.allowShare,_that.isPrivate,_that.hasProducts,_that.productCount,_that.owner,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int ownerId,  String title,  String? description,  String? cover,  String? notice,  int? categoryId,  String? tags,  String roomId,  String? playUrl,  String? flvUrl,  String? webRtcUrl,  String? recordUrl,  int quality,  bool isVertical,  int viewCount,  int likeCount,  int giftCount,  int giftValue,  int commentCount,  int shareCount,  int onlineCount,  int peakCount,  LiveStatus status,  DateTime? startedAt,  DateTime? endedAt,  int duration,  bool allowComment,  bool allowGift,  bool allowShare,  bool isPrivate,  bool hasProducts,  int productCount,  UserEntity? owner,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _LiveStreamEntity():
return $default(_that.id,_that.ownerId,_that.title,_that.description,_that.cover,_that.notice,_that.categoryId,_that.tags,_that.roomId,_that.playUrl,_that.flvUrl,_that.webRtcUrl,_that.recordUrl,_that.quality,_that.isVertical,_that.viewCount,_that.likeCount,_that.giftCount,_that.giftValue,_that.commentCount,_that.shareCount,_that.onlineCount,_that.peakCount,_that.status,_that.startedAt,_that.endedAt,_that.duration,_that.allowComment,_that.allowGift,_that.allowShare,_that.isPrivate,_that.hasProducts,_that.productCount,_that.owner,_that.createdAt,_that.updatedAt);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int ownerId,  String title,  String? description,  String? cover,  String? notice,  int? categoryId,  String? tags,  String roomId,  String? playUrl,  String? flvUrl,  String? webRtcUrl,  String? recordUrl,  int quality,  bool isVertical,  int viewCount,  int likeCount,  int giftCount,  int giftValue,  int commentCount,  int shareCount,  int onlineCount,  int peakCount,  LiveStatus status,  DateTime? startedAt,  DateTime? endedAt,  int duration,  bool allowComment,  bool allowGift,  bool allowShare,  bool isPrivate,  bool hasProducts,  int productCount,  UserEntity? owner,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _LiveStreamEntity() when $default != null:
return $default(_that.id,_that.ownerId,_that.title,_that.description,_that.cover,_that.notice,_that.categoryId,_that.tags,_that.roomId,_that.playUrl,_that.flvUrl,_that.webRtcUrl,_that.recordUrl,_that.quality,_that.isVertical,_that.viewCount,_that.likeCount,_that.giftCount,_that.giftValue,_that.commentCount,_that.shareCount,_that.onlineCount,_that.peakCount,_that.status,_that.startedAt,_that.endedAt,_that.duration,_that.allowComment,_that.allowGift,_that.allowShare,_that.isPrivate,_that.hasProducts,_that.productCount,_that.owner,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _LiveStreamEntity implements LiveStreamEntity {
  const _LiveStreamEntity({required this.id, required this.ownerId, required this.title, this.description, this.cover, this.notice, this.categoryId, this.tags, required this.roomId, this.playUrl, this.flvUrl, this.webRtcUrl, this.recordUrl, this.quality = 2, this.isVertical = false, this.viewCount = 0, this.likeCount = 0, this.giftCount = 0, this.giftValue = 0, this.commentCount = 0, this.shareCount = 0, this.onlineCount = 0, this.peakCount = 0, this.status = LiveStatus.waiting, this.startedAt, this.endedAt, this.duration = 0, this.allowComment = true, this.allowGift = true, this.allowShare = true, this.isPrivate = false, this.hasProducts = false, this.productCount = 0, this.owner, required this.createdAt, required this.updatedAt});
  

/// 直播间ID
@override final  int id;
/// 主播用户ID
@override final  int ownerId;
/// 标题
@override final  String title;
/// 描述
@override final  String? description;
/// 封面图
@override final  String? cover;
/// 公告
@override final  String? notice;
/// 分类ID
@override final  int? categoryId;
/// 标签（逗号分隔）
@override final  String? tags;
/// 房间ID
@override final  String roomId;
/// 播放地址
@override final  String? playUrl;
/// FLV播放地址
@override final  String? flvUrl;
/// WebRTC播放地址
@override final  String? webRtcUrl;
/// 录制地址
@override final  String? recordUrl;
/// 画质：1-标清，2-高清，3-超清，4-蓝光
@override@JsonKey() final  int quality;
/// 是否竖屏
@override@JsonKey() final  bool isVertical;
/// 观看次数
@override@JsonKey() final  int viewCount;
/// 点赞数
@override@JsonKey() final  int likeCount;
/// 礼物数
@override@JsonKey() final  int giftCount;
/// 礼物总价值
@override@JsonKey() final  int giftValue;
/// 评论数
@override@JsonKey() final  int commentCount;
/// 分享数
@override@JsonKey() final  int shareCount;
/// 当前在线人数
@override@JsonKey() final  int onlineCount;
/// 峰值在线人数
@override@JsonKey() final  int peakCount;
/// 直播状态
@override@JsonKey() final  LiveStatus status;
/// 开始时间
@override final  DateTime? startedAt;
/// 结束时间
@override final  DateTime? endedAt;
/// 直播时长（秒）
@override@JsonKey() final  int duration;
/// 是否允许评论
@override@JsonKey() final  bool allowComment;
/// 是否允许送礼物
@override@JsonKey() final  bool allowGift;
/// 是否允许分享
@override@JsonKey() final  bool allowShare;
/// 是否私密直播
@override@JsonKey() final  bool isPrivate;
/// 是否有商品
@override@JsonKey() final  bool hasProducts;
/// 商品数量
@override@JsonKey() final  int productCount;
/// 主播信息
@override final  UserEntity? owner;
/// 创建时间
@override final  DateTime createdAt;
/// 更新时间
@override final  DateTime updatedAt;

/// Create a copy of LiveStreamEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveStreamEntityCopyWith<_LiveStreamEntity> get copyWith => __$LiveStreamEntityCopyWithImpl<_LiveStreamEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LiveStreamEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.playUrl, playUrl) || other.playUrl == playUrl)&&(identical(other.flvUrl, flvUrl) || other.flvUrl == flvUrl)&&(identical(other.webRtcUrl, webRtcUrl) || other.webRtcUrl == webRtcUrl)&&(identical(other.recordUrl, recordUrl) || other.recordUrl == recordUrl)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.isVertical, isVertical) || other.isVertical == isVertical)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.giftCount, giftCount) || other.giftCount == giftCount)&&(identical(other.giftValue, giftValue) || other.giftValue == giftValue)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.onlineCount, onlineCount) || other.onlineCount == onlineCount)&&(identical(other.peakCount, peakCount) || other.peakCount == peakCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.allowGift, allowGift) || other.allowGift == allowGift)&&(identical(other.allowShare, allowShare) || other.allowShare == allowShare)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&(identical(other.hasProducts, hasProducts) || other.hasProducts == hasProducts)&&(identical(other.productCount, productCount) || other.productCount == productCount)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,ownerId,title,description,cover,notice,categoryId,tags,roomId,playUrl,flvUrl,webRtcUrl,recordUrl,quality,isVertical,viewCount,likeCount,giftCount,giftValue,commentCount,shareCount,onlineCount,peakCount,status,startedAt,endedAt,duration,allowComment,allowGift,allowShare,isPrivate,hasProducts,productCount,owner,createdAt,updatedAt]);

@override
String toString() {
  return 'LiveStreamEntity(id: $id, ownerId: $ownerId, title: $title, description: $description, cover: $cover, notice: $notice, categoryId: $categoryId, tags: $tags, roomId: $roomId, playUrl: $playUrl, flvUrl: $flvUrl, webRtcUrl: $webRtcUrl, recordUrl: $recordUrl, quality: $quality, isVertical: $isVertical, viewCount: $viewCount, likeCount: $likeCount, giftCount: $giftCount, giftValue: $giftValue, commentCount: $commentCount, shareCount: $shareCount, onlineCount: $onlineCount, peakCount: $peakCount, status: $status, startedAt: $startedAt, endedAt: $endedAt, duration: $duration, allowComment: $allowComment, allowGift: $allowGift, allowShare: $allowShare, isPrivate: $isPrivate, hasProducts: $hasProducts, productCount: $productCount, owner: $owner, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LiveStreamEntityCopyWith<$Res> implements $LiveStreamEntityCopyWith<$Res> {
  factory _$LiveStreamEntityCopyWith(_LiveStreamEntity value, $Res Function(_LiveStreamEntity) _then) = __$LiveStreamEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int ownerId, String title, String? description, String? cover, String? notice, int? categoryId, String? tags, String roomId, String? playUrl, String? flvUrl, String? webRtcUrl, String? recordUrl, int quality, bool isVertical, int viewCount, int likeCount, int giftCount, int giftValue, int commentCount, int shareCount, int onlineCount, int peakCount, LiveStatus status, DateTime? startedAt, DateTime? endedAt, int duration, bool allowComment, bool allowGift, bool allowShare, bool isPrivate, bool hasProducts, int productCount, UserEntity? owner, DateTime createdAt, DateTime updatedAt
});


@override $UserEntityCopyWith<$Res>? get owner;

}
/// @nodoc
class __$LiveStreamEntityCopyWithImpl<$Res>
    implements _$LiveStreamEntityCopyWith<$Res> {
  __$LiveStreamEntityCopyWithImpl(this._self, this._then);

  final _LiveStreamEntity _self;
  final $Res Function(_LiveStreamEntity) _then;

/// Create a copy of LiveStreamEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? title = null,Object? description = freezed,Object? cover = freezed,Object? notice = freezed,Object? categoryId = freezed,Object? tags = freezed,Object? roomId = null,Object? playUrl = freezed,Object? flvUrl = freezed,Object? webRtcUrl = freezed,Object? recordUrl = freezed,Object? quality = null,Object? isVertical = null,Object? viewCount = null,Object? likeCount = null,Object? giftCount = null,Object? giftValue = null,Object? commentCount = null,Object? shareCount = null,Object? onlineCount = null,Object? peakCount = null,Object? status = null,Object? startedAt = freezed,Object? endedAt = freezed,Object? duration = null,Object? allowComment = null,Object? allowGift = null,Object? allowShare = null,Object? isPrivate = null,Object? hasProducts = null,Object? productCount = null,Object? owner = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_LiveStreamEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as String?,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String?,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,playUrl: freezed == playUrl ? _self.playUrl : playUrl // ignore: cast_nullable_to_non_nullable
as String?,flvUrl: freezed == flvUrl ? _self.flvUrl : flvUrl // ignore: cast_nullable_to_non_nullable
as String?,webRtcUrl: freezed == webRtcUrl ? _self.webRtcUrl : webRtcUrl // ignore: cast_nullable_to_non_nullable
as String?,recordUrl: freezed == recordUrl ? _self.recordUrl : recordUrl // ignore: cast_nullable_to_non_nullable
as String?,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as int,isVertical: null == isVertical ? _self.isVertical : isVertical // ignore: cast_nullable_to_non_nullable
as bool,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,giftCount: null == giftCount ? _self.giftCount : giftCount // ignore: cast_nullable_to_non_nullable
as int,giftValue: null == giftValue ? _self.giftValue : giftValue // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,shareCount: null == shareCount ? _self.shareCount : shareCount // ignore: cast_nullable_to_non_nullable
as int,onlineCount: null == onlineCount ? _self.onlineCount : onlineCount // ignore: cast_nullable_to_non_nullable
as int,peakCount: null == peakCount ? _self.peakCount : peakCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LiveStatus,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,allowGift: null == allowGift ? _self.allowGift : allowGift // ignore: cast_nullable_to_non_nullable
as bool,allowShare: null == allowShare ? _self.allowShare : allowShare // ignore: cast_nullable_to_non_nullable
as bool,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,hasProducts: null == hasProducts ? _self.hasProducts : hasProducts // ignore: cast_nullable_to_non_nullable
as bool,productCount: null == productCount ? _self.productCount : productCount // ignore: cast_nullable_to_non_nullable
as int,owner: freezed == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as UserEntity?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of LiveStreamEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get owner {
    if (_self.owner == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.owner!, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}

// dart format on
