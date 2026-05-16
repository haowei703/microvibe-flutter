// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoEntity {

 int get id; DateTime get createdAt; DateTime get updatedAt; int get userId; String get title; String get description; String get coverUrl; String get videoUrl; int get duration;// 视频时长（秒）
 int get width;// 视频宽度
 int get height;// 视频高度
 int get fileSize;// 文件大小（字节）
 int get categoryId; String get tags;// 标签（逗号分隔）
 int get playCount;// 播放数
 int get likeCount;// 点赞数
 int get commentCount;// 评论数
 int get shareCount;// 分享数
 int get favoriteCount;// 收藏数
 double get hotScore;// 热度分数
 double get qualityScore;// 质量分数
 VideoStatus get status;// 状态
 bool get isPublic;// 是否公开
 bool get allowComment;// 是否允许评论
 bool get isTop;// 是否置顶
 DateTime? get publishedAt;// 发布时间
 UserEntity? get user;// 关联用户
 CategoryEntity? get category;// 关联分类
 bool get isLiked;// 当前用户是否点赞（客户端状态）
 bool get isFavorited;// 当前用户是否收藏（客户端状态）
 bool get isFollowing;
/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoEntityCopyWith<VideoEntity> get copyWith => _$VideoEntityCopyWithImpl<VideoEntity>(this as VideoEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.playCount, playCount) || other.playCount == playCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.hotScore, hotScore) || other.hotScore == hotScore)&&(identical(other.qualityScore, qualityScore) || other.qualityScore == qualityScore)&&(identical(other.status, status) || other.status == status)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.isTop, isTop) || other.isTop == isTop)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.user, user) || other.user == user)&&(identical(other.category, category) || other.category == category)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isFavorited, isFavorited) || other.isFavorited == isFavorited)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,createdAt,updatedAt,userId,title,description,coverUrl,videoUrl,duration,width,height,fileSize,categoryId,tags,playCount,likeCount,commentCount,shareCount,favoriteCount,hotScore,qualityScore,status,isPublic,allowComment,isTop,publishedAt,user,category,isLiked,isFavorited,isFollowing]);

@override
String toString() {
  return 'VideoEntity(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, userId: $userId, title: $title, description: $description, coverUrl: $coverUrl, videoUrl: $videoUrl, duration: $duration, width: $width, height: $height, fileSize: $fileSize, categoryId: $categoryId, tags: $tags, playCount: $playCount, likeCount: $likeCount, commentCount: $commentCount, shareCount: $shareCount, favoriteCount: $favoriteCount, hotScore: $hotScore, qualityScore: $qualityScore, status: $status, isPublic: $isPublic, allowComment: $allowComment, isTop: $isTop, publishedAt: $publishedAt, user: $user, category: $category, isLiked: $isLiked, isFavorited: $isFavorited, isFollowing: $isFollowing)';
}


}

/// @nodoc
abstract mixin class $VideoEntityCopyWith<$Res>  {
  factory $VideoEntityCopyWith(VideoEntity value, $Res Function(VideoEntity) _then) = _$VideoEntityCopyWithImpl;
@useResult
$Res call({
 int id, DateTime createdAt, DateTime updatedAt, int userId, String title, String description, String coverUrl, String videoUrl, int duration, int width, int height, int fileSize, int categoryId, String tags, int playCount, int likeCount, int commentCount, int shareCount, int favoriteCount, double hotScore, double qualityScore, VideoStatus status, bool isPublic, bool allowComment, bool isTop, DateTime? publishedAt, UserEntity? user, CategoryEntity? category, bool isLiked, bool isFavorited, bool isFollowing
});


$UserEntityCopyWith<$Res>? get user;$CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class _$VideoEntityCopyWithImpl<$Res>
    implements $VideoEntityCopyWith<$Res> {
  _$VideoEntityCopyWithImpl(this._self, this._then);

  final VideoEntity _self;
  final $Res Function(VideoEntity) _then;

/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? userId = null,Object? title = null,Object? description = null,Object? coverUrl = null,Object? videoUrl = null,Object? duration = null,Object? width = null,Object? height = null,Object? fileSize = null,Object? categoryId = null,Object? tags = null,Object? playCount = null,Object? likeCount = null,Object? commentCount = null,Object? shareCount = null,Object? favoriteCount = null,Object? hotScore = null,Object? qualityScore = null,Object? status = null,Object? isPublic = null,Object? allowComment = null,Object? isTop = null,Object? publishedAt = freezed,Object? user = freezed,Object? category = freezed,Object? isLiked = null,Object? isFavorited = null,Object? isFollowing = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,videoUrl: null == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String,playCount: null == playCount ? _self.playCount : playCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,shareCount: null == shareCount ? _self.shareCount : shareCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,hotScore: null == hotScore ? _self.hotScore : hotScore // ignore: cast_nullable_to_non_nullable
as double,qualityScore: null == qualityScore ? _self.qualityScore : qualityScore // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VideoStatus,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,isTop: null == isTop ? _self.isTop : isTop // ignore: cast_nullable_to_non_nullable
as bool,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isFavorited: null == isFavorited ? _self.isFavorited : isFavorited // ignore: cast_nullable_to_non_nullable
as bool,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryEntityCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [VideoEntity].
extension VideoEntityPatterns on VideoEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoEntity value)  $default,){
final _that = this;
switch (_that) {
case _VideoEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoEntity value)?  $default,){
final _that = this;
switch (_that) {
case _VideoEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  DateTime createdAt,  DateTime updatedAt,  int userId,  String title,  String description,  String coverUrl,  String videoUrl,  int duration,  int width,  int height,  int fileSize,  int categoryId,  String tags,  int playCount,  int likeCount,  int commentCount,  int shareCount,  int favoriteCount,  double hotScore,  double qualityScore,  VideoStatus status,  bool isPublic,  bool allowComment,  bool isTop,  DateTime? publishedAt,  UserEntity? user,  CategoryEntity? category,  bool isLiked,  bool isFavorited,  bool isFollowing)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoEntity() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.userId,_that.title,_that.description,_that.coverUrl,_that.videoUrl,_that.duration,_that.width,_that.height,_that.fileSize,_that.categoryId,_that.tags,_that.playCount,_that.likeCount,_that.commentCount,_that.shareCount,_that.favoriteCount,_that.hotScore,_that.qualityScore,_that.status,_that.isPublic,_that.allowComment,_that.isTop,_that.publishedAt,_that.user,_that.category,_that.isLiked,_that.isFavorited,_that.isFollowing);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  DateTime createdAt,  DateTime updatedAt,  int userId,  String title,  String description,  String coverUrl,  String videoUrl,  int duration,  int width,  int height,  int fileSize,  int categoryId,  String tags,  int playCount,  int likeCount,  int commentCount,  int shareCount,  int favoriteCount,  double hotScore,  double qualityScore,  VideoStatus status,  bool isPublic,  bool allowComment,  bool isTop,  DateTime? publishedAt,  UserEntity? user,  CategoryEntity? category,  bool isLiked,  bool isFavorited,  bool isFollowing)  $default,) {final _that = this;
switch (_that) {
case _VideoEntity():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.userId,_that.title,_that.description,_that.coverUrl,_that.videoUrl,_that.duration,_that.width,_that.height,_that.fileSize,_that.categoryId,_that.tags,_that.playCount,_that.likeCount,_that.commentCount,_that.shareCount,_that.favoriteCount,_that.hotScore,_that.qualityScore,_that.status,_that.isPublic,_that.allowComment,_that.isTop,_that.publishedAt,_that.user,_that.category,_that.isLiked,_that.isFavorited,_that.isFollowing);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  DateTime createdAt,  DateTime updatedAt,  int userId,  String title,  String description,  String coverUrl,  String videoUrl,  int duration,  int width,  int height,  int fileSize,  int categoryId,  String tags,  int playCount,  int likeCount,  int commentCount,  int shareCount,  int favoriteCount,  double hotScore,  double qualityScore,  VideoStatus status,  bool isPublic,  bool allowComment,  bool isTop,  DateTime? publishedAt,  UserEntity? user,  CategoryEntity? category,  bool isLiked,  bool isFavorited,  bool isFollowing)?  $default,) {final _that = this;
switch (_that) {
case _VideoEntity() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.userId,_that.title,_that.description,_that.coverUrl,_that.videoUrl,_that.duration,_that.width,_that.height,_that.fileSize,_that.categoryId,_that.tags,_that.playCount,_that.likeCount,_that.commentCount,_that.shareCount,_that.favoriteCount,_that.hotScore,_that.qualityScore,_that.status,_that.isPublic,_that.allowComment,_that.isTop,_that.publishedAt,_that.user,_that.category,_that.isLiked,_that.isFavorited,_that.isFollowing);case _:
  return null;

}
}

}

/// @nodoc


class _VideoEntity implements VideoEntity {
  const _VideoEntity({required this.id, required this.createdAt, required this.updatedAt, required this.userId, required this.title, required this.description, required this.coverUrl, required this.videoUrl, required this.duration, required this.width, required this.height, required this.fileSize, required this.categoryId, required this.tags, required this.playCount, required this.likeCount, required this.commentCount, required this.shareCount, required this.favoriteCount, required this.hotScore, required this.qualityScore, required this.status, required this.isPublic, required this.allowComment, this.isTop = false, this.publishedAt, this.user, this.category, this.isLiked = false, this.isFavorited = false, this.isFollowing = false});
  

@override final  int id;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int userId;
@override final  String title;
@override final  String description;
@override final  String coverUrl;
@override final  String videoUrl;
@override final  int duration;
// 视频时长（秒）
@override final  int width;
// 视频宽度
@override final  int height;
// 视频高度
@override final  int fileSize;
// 文件大小（字节）
@override final  int categoryId;
@override final  String tags;
// 标签（逗号分隔）
@override final  int playCount;
// 播放数
@override final  int likeCount;
// 点赞数
@override final  int commentCount;
// 评论数
@override final  int shareCount;
// 分享数
@override final  int favoriteCount;
// 收藏数
@override final  double hotScore;
// 热度分数
@override final  double qualityScore;
// 质量分数
@override final  VideoStatus status;
// 状态
@override final  bool isPublic;
// 是否公开
@override final  bool allowComment;
// 是否允许评论
@override@JsonKey() final  bool isTop;
// 是否置顶
@override final  DateTime? publishedAt;
// 发布时间
@override final  UserEntity? user;
// 关联用户
@override final  CategoryEntity? category;
// 关联分类
@override@JsonKey() final  bool isLiked;
// 当前用户是否点赞（客户端状态）
@override@JsonKey() final  bool isFavorited;
// 当前用户是否收藏（客户端状态）
@override@JsonKey() final  bool isFollowing;

/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoEntityCopyWith<_VideoEntity> get copyWith => __$VideoEntityCopyWithImpl<_VideoEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.playCount, playCount) || other.playCount == playCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.hotScore, hotScore) || other.hotScore == hotScore)&&(identical(other.qualityScore, qualityScore) || other.qualityScore == qualityScore)&&(identical(other.status, status) || other.status == status)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.isTop, isTop) || other.isTop == isTop)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.user, user) || other.user == user)&&(identical(other.category, category) || other.category == category)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isFavorited, isFavorited) || other.isFavorited == isFavorited)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,createdAt,updatedAt,userId,title,description,coverUrl,videoUrl,duration,width,height,fileSize,categoryId,tags,playCount,likeCount,commentCount,shareCount,favoriteCount,hotScore,qualityScore,status,isPublic,allowComment,isTop,publishedAt,user,category,isLiked,isFavorited,isFollowing]);

@override
String toString() {
  return 'VideoEntity(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, userId: $userId, title: $title, description: $description, coverUrl: $coverUrl, videoUrl: $videoUrl, duration: $duration, width: $width, height: $height, fileSize: $fileSize, categoryId: $categoryId, tags: $tags, playCount: $playCount, likeCount: $likeCount, commentCount: $commentCount, shareCount: $shareCount, favoriteCount: $favoriteCount, hotScore: $hotScore, qualityScore: $qualityScore, status: $status, isPublic: $isPublic, allowComment: $allowComment, isTop: $isTop, publishedAt: $publishedAt, user: $user, category: $category, isLiked: $isLiked, isFavorited: $isFavorited, isFollowing: $isFollowing)';
}


}

/// @nodoc
abstract mixin class _$VideoEntityCopyWith<$Res> implements $VideoEntityCopyWith<$Res> {
  factory _$VideoEntityCopyWith(_VideoEntity value, $Res Function(_VideoEntity) _then) = __$VideoEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, DateTime createdAt, DateTime updatedAt, int userId, String title, String description, String coverUrl, String videoUrl, int duration, int width, int height, int fileSize, int categoryId, String tags, int playCount, int likeCount, int commentCount, int shareCount, int favoriteCount, double hotScore, double qualityScore, VideoStatus status, bool isPublic, bool allowComment, bool isTop, DateTime? publishedAt, UserEntity? user, CategoryEntity? category, bool isLiked, bool isFavorited, bool isFollowing
});


@override $UserEntityCopyWith<$Res>? get user;@override $CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class __$VideoEntityCopyWithImpl<$Res>
    implements _$VideoEntityCopyWith<$Res> {
  __$VideoEntityCopyWithImpl(this._self, this._then);

  final _VideoEntity _self;
  final $Res Function(_VideoEntity) _then;

/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? userId = null,Object? title = null,Object? description = null,Object? coverUrl = null,Object? videoUrl = null,Object? duration = null,Object? width = null,Object? height = null,Object? fileSize = null,Object? categoryId = null,Object? tags = null,Object? playCount = null,Object? likeCount = null,Object? commentCount = null,Object? shareCount = null,Object? favoriteCount = null,Object? hotScore = null,Object? qualityScore = null,Object? status = null,Object? isPublic = null,Object? allowComment = null,Object? isTop = null,Object? publishedAt = freezed,Object? user = freezed,Object? category = freezed,Object? isLiked = null,Object? isFavorited = null,Object? isFollowing = null,}) {
  return _then(_VideoEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,videoUrl: null == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,fileSize: null == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String,playCount: null == playCount ? _self.playCount : playCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,shareCount: null == shareCount ? _self.shareCount : shareCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,hotScore: null == hotScore ? _self.hotScore : hotScore // ignore: cast_nullable_to_non_nullable
as double,qualityScore: null == qualityScore ? _self.qualityScore : qualityScore // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VideoStatus,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,isTop: null == isTop ? _self.isTop : isTop // ignore: cast_nullable_to_non_nullable
as bool,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isFavorited: null == isFavorited ? _self.isFavorited : isFavorited // ignore: cast_nullable_to_non_nullable
as bool,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of VideoEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryEntityCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
