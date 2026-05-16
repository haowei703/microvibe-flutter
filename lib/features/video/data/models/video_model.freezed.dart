// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoUserModel {

 int get id; String get nickname; String? get avatar;@JsonKey(name: 'is_followed') bool get isFollowed;
/// Create a copy of VideoUserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoUserModelCopyWith<VideoUserModel> get copyWith => _$VideoUserModelCopyWithImpl<VideoUserModel>(this as VideoUserModel, _$identity);

  /// Serializes this VideoUserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoUserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nickname,avatar,isFollowed);

@override
String toString() {
  return 'VideoUserModel(id: $id, nickname: $nickname, avatar: $avatar, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class $VideoUserModelCopyWith<$Res>  {
  factory $VideoUserModelCopyWith(VideoUserModel value, $Res Function(VideoUserModel) _then) = _$VideoUserModelCopyWithImpl;
@useResult
$Res call({
 int id, String nickname, String? avatar,@JsonKey(name: 'is_followed') bool isFollowed
});




}
/// @nodoc
class _$VideoUserModelCopyWithImpl<$Res>
    implements $VideoUserModelCopyWith<$Res> {
  _$VideoUserModelCopyWithImpl(this._self, this._then);

  final VideoUserModel _self;
  final $Res Function(VideoUserModel) _then;

/// Create a copy of VideoUserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nickname = null,Object? avatar = freezed,Object? isFollowed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoUserModel].
extension VideoUserModelPatterns on VideoUserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoUserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoUserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoUserModel value)  $default,){
final _that = this;
switch (_that) {
case _VideoUserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoUserModel value)?  $default,){
final _that = this;
switch (_that) {
case _VideoUserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nickname,  String? avatar, @JsonKey(name: 'is_followed')  bool isFollowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoUserModel() when $default != null:
return $default(_that.id,_that.nickname,_that.avatar,_that.isFollowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nickname,  String? avatar, @JsonKey(name: 'is_followed')  bool isFollowed)  $default,) {final _that = this;
switch (_that) {
case _VideoUserModel():
return $default(_that.id,_that.nickname,_that.avatar,_that.isFollowed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nickname,  String? avatar, @JsonKey(name: 'is_followed')  bool isFollowed)?  $default,) {final _that = this;
switch (_that) {
case _VideoUserModel() when $default != null:
return $default(_that.id,_that.nickname,_that.avatar,_that.isFollowed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoUserModel extends VideoUserModel {
  const _VideoUserModel({required this.id, this.nickname = '', this.avatar = '', @JsonKey(name: 'is_followed') this.isFollowed = false}): super._();
  factory _VideoUserModel.fromJson(Map<String, dynamic> json) => _$VideoUserModelFromJson(json);

@override final  int id;
@override@JsonKey() final  String nickname;
@override@JsonKey() final  String? avatar;
@override@JsonKey(name: 'is_followed') final  bool isFollowed;

/// Create a copy of VideoUserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoUserModelCopyWith<_VideoUserModel> get copyWith => __$VideoUserModelCopyWithImpl<_VideoUserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoUserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoUserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nickname,avatar,isFollowed);

@override
String toString() {
  return 'VideoUserModel(id: $id, nickname: $nickname, avatar: $avatar, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class _$VideoUserModelCopyWith<$Res> implements $VideoUserModelCopyWith<$Res> {
  factory _$VideoUserModelCopyWith(_VideoUserModel value, $Res Function(_VideoUserModel) _then) = __$VideoUserModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String nickname, String? avatar,@JsonKey(name: 'is_followed') bool isFollowed
});




}
/// @nodoc
class __$VideoUserModelCopyWithImpl<$Res>
    implements _$VideoUserModelCopyWith<$Res> {
  __$VideoUserModelCopyWithImpl(this._self, this._then);

  final _VideoUserModel _self;
  final $Res Function(_VideoUserModel) _then;

/// Create a copy of VideoUserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nickname = null,Object? avatar = freezed,Object? isFollowed = null,}) {
  return _then(_VideoUserModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$VideoModel {

 int get id;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;@JsonKey(name: 'user_id') int get userId; String get title; String get description;@JsonKey(name: 'cover_url') String get coverUrl;@JsonKey(name: 'video_url') String get videoUrl; int get duration; int get width; int get height;@JsonKey(name: 'file_size') int get fileSize;@JsonKey(name: 'category_id') int get categoryId; String get tags;@JsonKey(name: 'play_count') int get playCount;@JsonKey(name: 'like_count') int get likeCount;@JsonKey(name: 'comment_count') int get commentCount;@JsonKey(name: 'share_count') int get shareCount;@JsonKey(name: 'favorite_count') int get favoriteCount;@JsonKey(name: 'hot_score') double get hotScore;@JsonKey(name: 'quality_score') double get qualityScore; int get status;@JsonKey(name: 'is_public') bool get isPublic;@JsonKey(name: 'allow_comment') bool get allowComment;@JsonKey(name: 'is_top') bool get isTop;@JsonKey(name: 'published_at') DateTime? get publishedAt; VideoUserModel? get user;@JsonKey(name: 'is_liked') bool get isLiked;@JsonKey(name: 'is_favorited') bool get isFavorited;
/// Create a copy of VideoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoModelCopyWith<VideoModel> get copyWith => _$VideoModelCopyWithImpl<VideoModel>(this as VideoModel, _$identity);

  /// Serializes this VideoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.playCount, playCount) || other.playCount == playCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.hotScore, hotScore) || other.hotScore == hotScore)&&(identical(other.qualityScore, qualityScore) || other.qualityScore == qualityScore)&&(identical(other.status, status) || other.status == status)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.isTop, isTop) || other.isTop == isTop)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.user, user) || other.user == user)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isFavorited, isFavorited) || other.isFavorited == isFavorited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,createdAt,updatedAt,userId,title,description,coverUrl,videoUrl,duration,width,height,fileSize,categoryId,tags,playCount,likeCount,commentCount,shareCount,favoriteCount,hotScore,qualityScore,status,isPublic,allowComment,isTop,publishedAt,user,isLiked,isFavorited]);

@override
String toString() {
  return 'VideoModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, userId: $userId, title: $title, description: $description, coverUrl: $coverUrl, videoUrl: $videoUrl, duration: $duration, width: $width, height: $height, fileSize: $fileSize, categoryId: $categoryId, tags: $tags, playCount: $playCount, likeCount: $likeCount, commentCount: $commentCount, shareCount: $shareCount, favoriteCount: $favoriteCount, hotScore: $hotScore, qualityScore: $qualityScore, status: $status, isPublic: $isPublic, allowComment: $allowComment, isTop: $isTop, publishedAt: $publishedAt, user: $user, isLiked: $isLiked, isFavorited: $isFavorited)';
}


}

/// @nodoc
abstract mixin class $VideoModelCopyWith<$Res>  {
  factory $VideoModelCopyWith(VideoModel value, $Res Function(VideoModel) _then) = _$VideoModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'user_id') int userId, String title, String description,@JsonKey(name: 'cover_url') String coverUrl,@JsonKey(name: 'video_url') String videoUrl, int duration, int width, int height,@JsonKey(name: 'file_size') int fileSize,@JsonKey(name: 'category_id') int categoryId, String tags,@JsonKey(name: 'play_count') int playCount,@JsonKey(name: 'like_count') int likeCount,@JsonKey(name: 'comment_count') int commentCount,@JsonKey(name: 'share_count') int shareCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'hot_score') double hotScore,@JsonKey(name: 'quality_score') double qualityScore, int status,@JsonKey(name: 'is_public') bool isPublic,@JsonKey(name: 'allow_comment') bool allowComment,@JsonKey(name: 'is_top') bool isTop,@JsonKey(name: 'published_at') DateTime? publishedAt, VideoUserModel? user,@JsonKey(name: 'is_liked') bool isLiked,@JsonKey(name: 'is_favorited') bool isFavorited
});


$VideoUserModelCopyWith<$Res>? get user;

}
/// @nodoc
class _$VideoModelCopyWithImpl<$Res>
    implements $VideoModelCopyWith<$Res> {
  _$VideoModelCopyWithImpl(this._self, this._then);

  final VideoModel _self;
  final $Res Function(VideoModel) _then;

/// Create a copy of VideoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? userId = null,Object? title = null,Object? description = null,Object? coverUrl = null,Object? videoUrl = null,Object? duration = null,Object? width = null,Object? height = null,Object? fileSize = null,Object? categoryId = null,Object? tags = null,Object? playCount = null,Object? likeCount = null,Object? commentCount = null,Object? shareCount = null,Object? favoriteCount = null,Object? hotScore = null,Object? qualityScore = null,Object? status = null,Object? isPublic = null,Object? allowComment = null,Object? isTop = null,Object? publishedAt = freezed,Object? user = freezed,Object? isLiked = null,Object? isFavorited = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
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
as int,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,isTop: null == isTop ? _self.isTop : isTop // ignore: cast_nullable_to_non_nullable
as bool,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as VideoUserModel?,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isFavorited: null == isFavorited ? _self.isFavorited : isFavorited // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of VideoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $VideoUserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [VideoModel].
extension VideoModelPatterns on VideoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoModel value)  $default,){
final _that = this;
switch (_that) {
case _VideoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoModel value)?  $default,){
final _that = this;
switch (_that) {
case _VideoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'user_id')  int userId,  String title,  String description, @JsonKey(name: 'cover_url')  String coverUrl, @JsonKey(name: 'video_url')  String videoUrl,  int duration,  int width,  int height, @JsonKey(name: 'file_size')  int fileSize, @JsonKey(name: 'category_id')  int categoryId,  String tags, @JsonKey(name: 'play_count')  int playCount, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'comment_count')  int commentCount, @JsonKey(name: 'share_count')  int shareCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'hot_score')  double hotScore, @JsonKey(name: 'quality_score')  double qualityScore,  int status, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'allow_comment')  bool allowComment, @JsonKey(name: 'is_top')  bool isTop, @JsonKey(name: 'published_at')  DateTime? publishedAt,  VideoUserModel? user, @JsonKey(name: 'is_liked')  bool isLiked, @JsonKey(name: 'is_favorited')  bool isFavorited)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.userId,_that.title,_that.description,_that.coverUrl,_that.videoUrl,_that.duration,_that.width,_that.height,_that.fileSize,_that.categoryId,_that.tags,_that.playCount,_that.likeCount,_that.commentCount,_that.shareCount,_that.favoriteCount,_that.hotScore,_that.qualityScore,_that.status,_that.isPublic,_that.allowComment,_that.isTop,_that.publishedAt,_that.user,_that.isLiked,_that.isFavorited);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'user_id')  int userId,  String title,  String description, @JsonKey(name: 'cover_url')  String coverUrl, @JsonKey(name: 'video_url')  String videoUrl,  int duration,  int width,  int height, @JsonKey(name: 'file_size')  int fileSize, @JsonKey(name: 'category_id')  int categoryId,  String tags, @JsonKey(name: 'play_count')  int playCount, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'comment_count')  int commentCount, @JsonKey(name: 'share_count')  int shareCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'hot_score')  double hotScore, @JsonKey(name: 'quality_score')  double qualityScore,  int status, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'allow_comment')  bool allowComment, @JsonKey(name: 'is_top')  bool isTop, @JsonKey(name: 'published_at')  DateTime? publishedAt,  VideoUserModel? user, @JsonKey(name: 'is_liked')  bool isLiked, @JsonKey(name: 'is_favorited')  bool isFavorited)  $default,) {final _that = this;
switch (_that) {
case _VideoModel():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.userId,_that.title,_that.description,_that.coverUrl,_that.videoUrl,_that.duration,_that.width,_that.height,_that.fileSize,_that.categoryId,_that.tags,_that.playCount,_that.likeCount,_that.commentCount,_that.shareCount,_that.favoriteCount,_that.hotScore,_that.qualityScore,_that.status,_that.isPublic,_that.allowComment,_that.isTop,_that.publishedAt,_that.user,_that.isLiked,_that.isFavorited);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'user_id')  int userId,  String title,  String description, @JsonKey(name: 'cover_url')  String coverUrl, @JsonKey(name: 'video_url')  String videoUrl,  int duration,  int width,  int height, @JsonKey(name: 'file_size')  int fileSize, @JsonKey(name: 'category_id')  int categoryId,  String tags, @JsonKey(name: 'play_count')  int playCount, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'comment_count')  int commentCount, @JsonKey(name: 'share_count')  int shareCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'hot_score')  double hotScore, @JsonKey(name: 'quality_score')  double qualityScore,  int status, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'allow_comment')  bool allowComment, @JsonKey(name: 'is_top')  bool isTop, @JsonKey(name: 'published_at')  DateTime? publishedAt,  VideoUserModel? user, @JsonKey(name: 'is_liked')  bool isLiked, @JsonKey(name: 'is_favorited')  bool isFavorited)?  $default,) {final _that = this;
switch (_that) {
case _VideoModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.userId,_that.title,_that.description,_that.coverUrl,_that.videoUrl,_that.duration,_that.width,_that.height,_that.fileSize,_that.categoryId,_that.tags,_that.playCount,_that.likeCount,_that.commentCount,_that.shareCount,_that.favoriteCount,_that.hotScore,_that.qualityScore,_that.status,_that.isPublic,_that.allowComment,_that.isTop,_that.publishedAt,_that.user,_that.isLiked,_that.isFavorited);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoModel extends VideoModel {
  const _VideoModel({required this.id, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'user_id') required this.userId, this.title = '未命名视频', this.description = '', @JsonKey(name: 'cover_url') this.coverUrl = '', @JsonKey(name: 'video_url') this.videoUrl = '', this.duration = 0, this.width = 0, this.height = 0, @JsonKey(name: 'file_size') this.fileSize = 0, @JsonKey(name: 'category_id') this.categoryId = 0, this.tags = '', @JsonKey(name: 'play_count') this.playCount = 0, @JsonKey(name: 'like_count') this.likeCount = 0, @JsonKey(name: 'comment_count') this.commentCount = 0, @JsonKey(name: 'share_count') this.shareCount = 0, @JsonKey(name: 'favorite_count') this.favoriteCount = 0, @JsonKey(name: 'hot_score') this.hotScore = 0.0, @JsonKey(name: 'quality_score') this.qualityScore = 0.0, this.status = 0, @JsonKey(name: 'is_public') this.isPublic = true, @JsonKey(name: 'allow_comment') this.allowComment = true, @JsonKey(name: 'is_top') this.isTop = false, @JsonKey(name: 'published_at') this.publishedAt, this.user, @JsonKey(name: 'is_liked') this.isLiked = false, @JsonKey(name: 'is_favorited') this.isFavorited = false}): super._();
  factory _VideoModel.fromJson(Map<String, dynamic> json) => _$VideoModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
@override@JsonKey(name: 'user_id') final  int userId;
@override@JsonKey() final  String title;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'cover_url') final  String coverUrl;
@override@JsonKey(name: 'video_url') final  String videoUrl;
@override@JsonKey() final  int duration;
@override@JsonKey() final  int width;
@override@JsonKey() final  int height;
@override@JsonKey(name: 'file_size') final  int fileSize;
@override@JsonKey(name: 'category_id') final  int categoryId;
@override@JsonKey() final  String tags;
@override@JsonKey(name: 'play_count') final  int playCount;
@override@JsonKey(name: 'like_count') final  int likeCount;
@override@JsonKey(name: 'comment_count') final  int commentCount;
@override@JsonKey(name: 'share_count') final  int shareCount;
@override@JsonKey(name: 'favorite_count') final  int favoriteCount;
@override@JsonKey(name: 'hot_score') final  double hotScore;
@override@JsonKey(name: 'quality_score') final  double qualityScore;
@override@JsonKey() final  int status;
@override@JsonKey(name: 'is_public') final  bool isPublic;
@override@JsonKey(name: 'allow_comment') final  bool allowComment;
@override@JsonKey(name: 'is_top') final  bool isTop;
@override@JsonKey(name: 'published_at') final  DateTime? publishedAt;
@override final  VideoUserModel? user;
@override@JsonKey(name: 'is_liked') final  bool isLiked;
@override@JsonKey(name: 'is_favorited') final  bool isFavorited;

/// Create a copy of VideoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoModelCopyWith<_VideoModel> get copyWith => __$VideoModelCopyWithImpl<_VideoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.playCount, playCount) || other.playCount == playCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.shareCount, shareCount) || other.shareCount == shareCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.hotScore, hotScore) || other.hotScore == hotScore)&&(identical(other.qualityScore, qualityScore) || other.qualityScore == qualityScore)&&(identical(other.status, status) || other.status == status)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.isTop, isTop) || other.isTop == isTop)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.user, user) || other.user == user)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isFavorited, isFavorited) || other.isFavorited == isFavorited));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,createdAt,updatedAt,userId,title,description,coverUrl,videoUrl,duration,width,height,fileSize,categoryId,tags,playCount,likeCount,commentCount,shareCount,favoriteCount,hotScore,qualityScore,status,isPublic,allowComment,isTop,publishedAt,user,isLiked,isFavorited]);

@override
String toString() {
  return 'VideoModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, userId: $userId, title: $title, description: $description, coverUrl: $coverUrl, videoUrl: $videoUrl, duration: $duration, width: $width, height: $height, fileSize: $fileSize, categoryId: $categoryId, tags: $tags, playCount: $playCount, likeCount: $likeCount, commentCount: $commentCount, shareCount: $shareCount, favoriteCount: $favoriteCount, hotScore: $hotScore, qualityScore: $qualityScore, status: $status, isPublic: $isPublic, allowComment: $allowComment, isTop: $isTop, publishedAt: $publishedAt, user: $user, isLiked: $isLiked, isFavorited: $isFavorited)';
}


}

/// @nodoc
abstract mixin class _$VideoModelCopyWith<$Res> implements $VideoModelCopyWith<$Res> {
  factory _$VideoModelCopyWith(_VideoModel value, $Res Function(_VideoModel) _then) = __$VideoModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'user_id') int userId, String title, String description,@JsonKey(name: 'cover_url') String coverUrl,@JsonKey(name: 'video_url') String videoUrl, int duration, int width, int height,@JsonKey(name: 'file_size') int fileSize,@JsonKey(name: 'category_id') int categoryId, String tags,@JsonKey(name: 'play_count') int playCount,@JsonKey(name: 'like_count') int likeCount,@JsonKey(name: 'comment_count') int commentCount,@JsonKey(name: 'share_count') int shareCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'hot_score') double hotScore,@JsonKey(name: 'quality_score') double qualityScore, int status,@JsonKey(name: 'is_public') bool isPublic,@JsonKey(name: 'allow_comment') bool allowComment,@JsonKey(name: 'is_top') bool isTop,@JsonKey(name: 'published_at') DateTime? publishedAt, VideoUserModel? user,@JsonKey(name: 'is_liked') bool isLiked,@JsonKey(name: 'is_favorited') bool isFavorited
});


@override $VideoUserModelCopyWith<$Res>? get user;

}
/// @nodoc
class __$VideoModelCopyWithImpl<$Res>
    implements _$VideoModelCopyWith<$Res> {
  __$VideoModelCopyWithImpl(this._self, this._then);

  final _VideoModel _self;
  final $Res Function(_VideoModel) _then;

/// Create a copy of VideoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? userId = null,Object? title = null,Object? description = null,Object? coverUrl = null,Object? videoUrl = null,Object? duration = null,Object? width = null,Object? height = null,Object? fileSize = null,Object? categoryId = null,Object? tags = null,Object? playCount = null,Object? likeCount = null,Object? commentCount = null,Object? shareCount = null,Object? favoriteCount = null,Object? hotScore = null,Object? qualityScore = null,Object? status = null,Object? isPublic = null,Object? allowComment = null,Object? isTop = null,Object? publishedAt = freezed,Object? user = freezed,Object? isLiked = null,Object? isFavorited = null,}) {
  return _then(_VideoModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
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
as int,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,isTop: null == isTop ? _self.isTop : isTop // ignore: cast_nullable_to_non_nullable
as bool,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as VideoUserModel?,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isFavorited: null == isFavorited ? _self.isFavorited : isFavorited // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of VideoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $VideoUserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
