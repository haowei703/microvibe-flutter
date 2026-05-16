// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_action_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoActionEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoActionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoActionEvent()';
}


}

/// @nodoc
class $VideoActionEventCopyWith<$Res>  {
$VideoActionEventCopyWith(VideoActionEvent _, $Res Function(VideoActionEvent) __);
}


/// Adds pattern-matching-related methods to [VideoActionEvent].
extension VideoActionEventPatterns on VideoActionEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LikeVideo value)?  likeVideo,TResult Function( _FollowUser value)?  followUser,TResult Function( _FavoriteVideo value)?  favoriteVideo,TResult Function( _InternalExecuteLike value)?  internalExecuteLike,TResult Function( _InternalExecuteFollow value)?  internalExecuteFollow,TResult Function( _InternalExecuteFavorite value)?  internalExecuteFavorite,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that);case _FollowUser() when followUser != null:
return followUser(_that);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that);case _InternalExecuteLike() when internalExecuteLike != null:
return internalExecuteLike(_that);case _InternalExecuteFollow() when internalExecuteFollow != null:
return internalExecuteFollow(_that);case _InternalExecuteFavorite() when internalExecuteFavorite != null:
return internalExecuteFavorite(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LikeVideo value)  likeVideo,required TResult Function( _FollowUser value)  followUser,required TResult Function( _FavoriteVideo value)  favoriteVideo,required TResult Function( _InternalExecuteLike value)  internalExecuteLike,required TResult Function( _InternalExecuteFollow value)  internalExecuteFollow,required TResult Function( _InternalExecuteFavorite value)  internalExecuteFavorite,}){
final _that = this;
switch (_that) {
case _LikeVideo():
return likeVideo(_that);case _FollowUser():
return followUser(_that);case _FavoriteVideo():
return favoriteVideo(_that);case _InternalExecuteLike():
return internalExecuteLike(_that);case _InternalExecuteFollow():
return internalExecuteFollow(_that);case _InternalExecuteFavorite():
return internalExecuteFavorite(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LikeVideo value)?  likeVideo,TResult? Function( _FollowUser value)?  followUser,TResult? Function( _FavoriteVideo value)?  favoriteVideo,TResult? Function( _InternalExecuteLike value)?  internalExecuteLike,TResult? Function( _InternalExecuteFollow value)?  internalExecuteFollow,TResult? Function( _InternalExecuteFavorite value)?  internalExecuteFavorite,}){
final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that);case _FollowUser() when followUser != null:
return followUser(_that);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that);case _InternalExecuteLike() when internalExecuteLike != null:
return internalExecuteLike(_that);case _InternalExecuteFollow() when internalExecuteFollow != null:
return internalExecuteFollow(_that);case _InternalExecuteFavorite() when internalExecuteFavorite != null:
return internalExecuteFavorite(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int videoId,  VideoFeedType feedType)?  likeVideo,TResult Function( int userId,  VideoFeedType feedType)?  followUser,TResult Function( int videoId,  VideoFeedType feedType)?  favoriteVideo,TResult Function( int videoId,  bool isLike,  int likeCount)?  internalExecuteLike,TResult Function( int userId,  bool isFollow)?  internalExecuteFollow,TResult Function( int videoId,  bool isFavorite,  int favoriteCount)?  internalExecuteFavorite,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that.videoId,_that.feedType);case _FollowUser() when followUser != null:
return followUser(_that.userId,_that.feedType);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that.videoId,_that.feedType);case _InternalExecuteLike() when internalExecuteLike != null:
return internalExecuteLike(_that.videoId,_that.isLike,_that.likeCount);case _InternalExecuteFollow() when internalExecuteFollow != null:
return internalExecuteFollow(_that.userId,_that.isFollow);case _InternalExecuteFavorite() when internalExecuteFavorite != null:
return internalExecuteFavorite(_that.videoId,_that.isFavorite,_that.favoriteCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int videoId,  VideoFeedType feedType)  likeVideo,required TResult Function( int userId,  VideoFeedType feedType)  followUser,required TResult Function( int videoId,  VideoFeedType feedType)  favoriteVideo,required TResult Function( int videoId,  bool isLike,  int likeCount)  internalExecuteLike,required TResult Function( int userId,  bool isFollow)  internalExecuteFollow,required TResult Function( int videoId,  bool isFavorite,  int favoriteCount)  internalExecuteFavorite,}) {final _that = this;
switch (_that) {
case _LikeVideo():
return likeVideo(_that.videoId,_that.feedType);case _FollowUser():
return followUser(_that.userId,_that.feedType);case _FavoriteVideo():
return favoriteVideo(_that.videoId,_that.feedType);case _InternalExecuteLike():
return internalExecuteLike(_that.videoId,_that.isLike,_that.likeCount);case _InternalExecuteFollow():
return internalExecuteFollow(_that.userId,_that.isFollow);case _InternalExecuteFavorite():
return internalExecuteFavorite(_that.videoId,_that.isFavorite,_that.favoriteCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int videoId,  VideoFeedType feedType)?  likeVideo,TResult? Function( int userId,  VideoFeedType feedType)?  followUser,TResult? Function( int videoId,  VideoFeedType feedType)?  favoriteVideo,TResult? Function( int videoId,  bool isLike,  int likeCount)?  internalExecuteLike,TResult? Function( int userId,  bool isFollow)?  internalExecuteFollow,TResult? Function( int videoId,  bool isFavorite,  int favoriteCount)?  internalExecuteFavorite,}) {final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that.videoId,_that.feedType);case _FollowUser() when followUser != null:
return followUser(_that.userId,_that.feedType);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that.videoId,_that.feedType);case _InternalExecuteLike() when internalExecuteLike != null:
return internalExecuteLike(_that.videoId,_that.isLike,_that.likeCount);case _InternalExecuteFollow() when internalExecuteFollow != null:
return internalExecuteFollow(_that.userId,_that.isFollow);case _InternalExecuteFavorite() when internalExecuteFavorite != null:
return internalExecuteFavorite(_that.videoId,_that.isFavorite,_that.favoriteCount);case _:
  return null;

}
}

}

/// @nodoc


class _LikeVideo implements VideoActionEvent {
  const _LikeVideo(this.videoId, {required this.feedType});
  

 final  int videoId;
 final  VideoFeedType feedType;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LikeVideoCopyWith<_LikeVideo> get copyWith => __$LikeVideoCopyWithImpl<_LikeVideo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LikeVideo&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.feedType, feedType) || other.feedType == feedType));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,feedType);

@override
String toString() {
  return 'VideoActionEvent.likeVideo(videoId: $videoId, feedType: $feedType)';
}


}

/// @nodoc
abstract mixin class _$LikeVideoCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$LikeVideoCopyWith(_LikeVideo value, $Res Function(_LikeVideo) _then) = __$LikeVideoCopyWithImpl;
@useResult
$Res call({
 int videoId, VideoFeedType feedType
});




}
/// @nodoc
class __$LikeVideoCopyWithImpl<$Res>
    implements _$LikeVideoCopyWith<$Res> {
  __$LikeVideoCopyWithImpl(this._self, this._then);

  final _LikeVideo _self;
  final $Res Function(_LikeVideo) _then;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? feedType = null,}) {
  return _then(_LikeVideo(
null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,feedType: null == feedType ? _self.feedType : feedType // ignore: cast_nullable_to_non_nullable
as VideoFeedType,
  ));
}


}

/// @nodoc


class _FollowUser implements VideoActionEvent {
  const _FollowUser(this.userId, {required this.feedType});
  

 final  int userId;
 final  VideoFeedType feedType;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowUserCopyWith<_FollowUser> get copyWith => __$FollowUserCopyWithImpl<_FollowUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowUser&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.feedType, feedType) || other.feedType == feedType));
}


@override
int get hashCode => Object.hash(runtimeType,userId,feedType);

@override
String toString() {
  return 'VideoActionEvent.followUser(userId: $userId, feedType: $feedType)';
}


}

/// @nodoc
abstract mixin class _$FollowUserCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$FollowUserCopyWith(_FollowUser value, $Res Function(_FollowUser) _then) = __$FollowUserCopyWithImpl;
@useResult
$Res call({
 int userId, VideoFeedType feedType
});




}
/// @nodoc
class __$FollowUserCopyWithImpl<$Res>
    implements _$FollowUserCopyWith<$Res> {
  __$FollowUserCopyWithImpl(this._self, this._then);

  final _FollowUser _self;
  final $Res Function(_FollowUser) _then;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? feedType = null,}) {
  return _then(_FollowUser(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,feedType: null == feedType ? _self.feedType : feedType // ignore: cast_nullable_to_non_nullable
as VideoFeedType,
  ));
}


}

/// @nodoc


class _FavoriteVideo implements VideoActionEvent {
  const _FavoriteVideo(this.videoId, {required this.feedType});
  

 final  int videoId;
 final  VideoFeedType feedType;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteVideoCopyWith<_FavoriteVideo> get copyWith => __$FavoriteVideoCopyWithImpl<_FavoriteVideo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteVideo&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.feedType, feedType) || other.feedType == feedType));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,feedType);

@override
String toString() {
  return 'VideoActionEvent.favoriteVideo(videoId: $videoId, feedType: $feedType)';
}


}

/// @nodoc
abstract mixin class _$FavoriteVideoCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$FavoriteVideoCopyWith(_FavoriteVideo value, $Res Function(_FavoriteVideo) _then) = __$FavoriteVideoCopyWithImpl;
@useResult
$Res call({
 int videoId, VideoFeedType feedType
});




}
/// @nodoc
class __$FavoriteVideoCopyWithImpl<$Res>
    implements _$FavoriteVideoCopyWith<$Res> {
  __$FavoriteVideoCopyWithImpl(this._self, this._then);

  final _FavoriteVideo _self;
  final $Res Function(_FavoriteVideo) _then;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? feedType = null,}) {
  return _then(_FavoriteVideo(
null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,feedType: null == feedType ? _self.feedType : feedType // ignore: cast_nullable_to_non_nullable
as VideoFeedType,
  ));
}


}

/// @nodoc

@internal
class _InternalExecuteLike implements VideoActionEvent {
  const _InternalExecuteLike({required this.videoId, required this.isLike, required this.likeCount});
  

 final  int videoId;
 final  bool isLike;
 final  int likeCount;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternalExecuteLikeCopyWith<_InternalExecuteLike> get copyWith => __$InternalExecuteLikeCopyWithImpl<_InternalExecuteLike>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternalExecuteLike&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.isLike, isLike) || other.isLike == isLike)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,isLike,likeCount);

@override
String toString() {
  return 'VideoActionEvent.internalExecuteLike(videoId: $videoId, isLike: $isLike, likeCount: $likeCount)';
}


}

/// @nodoc
abstract mixin class _$InternalExecuteLikeCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$InternalExecuteLikeCopyWith(_InternalExecuteLike value, $Res Function(_InternalExecuteLike) _then) = __$InternalExecuteLikeCopyWithImpl;
@useResult
$Res call({
 int videoId, bool isLike, int likeCount
});




}
/// @nodoc
class __$InternalExecuteLikeCopyWithImpl<$Res>
    implements _$InternalExecuteLikeCopyWith<$Res> {
  __$InternalExecuteLikeCopyWithImpl(this._self, this._then);

  final _InternalExecuteLike _self;
  final $Res Function(_InternalExecuteLike) _then;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? isLike = null,Object? likeCount = null,}) {
  return _then(_InternalExecuteLike(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,isLike: null == isLike ? _self.isLike : isLike // ignore: cast_nullable_to_non_nullable
as bool,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc

@internal
class _InternalExecuteFollow implements VideoActionEvent {
  const _InternalExecuteFollow({required this.userId, required this.isFollow});
  

 final  int userId;
 final  bool isFollow;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternalExecuteFollowCopyWith<_InternalExecuteFollow> get copyWith => __$InternalExecuteFollowCopyWithImpl<_InternalExecuteFollow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternalExecuteFollow&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isFollow, isFollow) || other.isFollow == isFollow));
}


@override
int get hashCode => Object.hash(runtimeType,userId,isFollow);

@override
String toString() {
  return 'VideoActionEvent.internalExecuteFollow(userId: $userId, isFollow: $isFollow)';
}


}

/// @nodoc
abstract mixin class _$InternalExecuteFollowCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$InternalExecuteFollowCopyWith(_InternalExecuteFollow value, $Res Function(_InternalExecuteFollow) _then) = __$InternalExecuteFollowCopyWithImpl;
@useResult
$Res call({
 int userId, bool isFollow
});




}
/// @nodoc
class __$InternalExecuteFollowCopyWithImpl<$Res>
    implements _$InternalExecuteFollowCopyWith<$Res> {
  __$InternalExecuteFollowCopyWithImpl(this._self, this._then);

  final _InternalExecuteFollow _self;
  final $Res Function(_InternalExecuteFollow) _then;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? isFollow = null,}) {
  return _then(_InternalExecuteFollow(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,isFollow: null == isFollow ? _self.isFollow : isFollow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc

@internal
class _InternalExecuteFavorite implements VideoActionEvent {
  const _InternalExecuteFavorite({required this.videoId, required this.isFavorite, required this.favoriteCount});
  

 final  int videoId;
 final  bool isFavorite;
 final  int favoriteCount;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternalExecuteFavoriteCopyWith<_InternalExecuteFavorite> get copyWith => __$InternalExecuteFavoriteCopyWithImpl<_InternalExecuteFavorite>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternalExecuteFavorite&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,isFavorite,favoriteCount);

@override
String toString() {
  return 'VideoActionEvent.internalExecuteFavorite(videoId: $videoId, isFavorite: $isFavorite, favoriteCount: $favoriteCount)';
}


}

/// @nodoc
abstract mixin class _$InternalExecuteFavoriteCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$InternalExecuteFavoriteCopyWith(_InternalExecuteFavorite value, $Res Function(_InternalExecuteFavorite) _then) = __$InternalExecuteFavoriteCopyWithImpl;
@useResult
$Res call({
 int videoId, bool isFavorite, int favoriteCount
});




}
/// @nodoc
class __$InternalExecuteFavoriteCopyWithImpl<$Res>
    implements _$InternalExecuteFavoriteCopyWith<$Res> {
  __$InternalExecuteFavoriteCopyWithImpl(this._self, this._then);

  final _InternalExecuteFavorite _self;
  final $Res Function(_InternalExecuteFavorite) _then;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? isFavorite = null,Object? favoriteCount = null,}) {
  return _then(_InternalExecuteFavorite(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$VideoActionState {

 bool get isLoading; String? get errorMessage;
/// Create a copy of VideoActionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoActionStateCopyWith<VideoActionState> get copyWith => _$VideoActionStateCopyWithImpl<VideoActionState>(this as VideoActionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoActionState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,errorMessage);

@override
String toString() {
  return 'VideoActionState(isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $VideoActionStateCopyWith<$Res>  {
  factory $VideoActionStateCopyWith(VideoActionState value, $Res Function(VideoActionState) _then) = _$VideoActionStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, String? errorMessage
});




}
/// @nodoc
class _$VideoActionStateCopyWithImpl<$Res>
    implements $VideoActionStateCopyWith<$Res> {
  _$VideoActionStateCopyWithImpl(this._self, this._then);

  final VideoActionState _self;
  final $Res Function(VideoActionState) _then;

/// Create a copy of VideoActionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoActionState].
extension VideoActionStatePatterns on VideoActionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoActionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoActionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoActionState value)  $default,){
final _that = this;
switch (_that) {
case _VideoActionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoActionState value)?  $default,){
final _that = this;
switch (_that) {
case _VideoActionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoActionState() when $default != null:
return $default(_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _VideoActionState():
return $default(_that.isLoading,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _VideoActionState() when $default != null:
return $default(_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _VideoActionState implements VideoActionState {
  const _VideoActionState({this.isLoading = false, this.errorMessage});
  

@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of VideoActionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoActionStateCopyWith<_VideoActionState> get copyWith => __$VideoActionStateCopyWithImpl<_VideoActionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoActionState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,errorMessage);

@override
String toString() {
  return 'VideoActionState(isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$VideoActionStateCopyWith<$Res> implements $VideoActionStateCopyWith<$Res> {
  factory _$VideoActionStateCopyWith(_VideoActionState value, $Res Function(_VideoActionState) _then) = __$VideoActionStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, String? errorMessage
});




}
/// @nodoc
class __$VideoActionStateCopyWithImpl<$Res>
    implements _$VideoActionStateCopyWith<$Res> {
  __$VideoActionStateCopyWithImpl(this._self, this._then);

  final _VideoActionState _self;
  final $Res Function(_VideoActionState) _then;

/// Create a copy of VideoActionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_VideoActionState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
