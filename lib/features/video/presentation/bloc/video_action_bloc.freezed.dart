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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LikeVideo value)?  likeVideo,TResult Function( _FollowUser value)?  followUser,TResult Function( _FavoriteVideo value)?  favoriteVideo,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that);case _FollowUser() when followUser != null:
return followUser(_that);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LikeVideo value)  likeVideo,required TResult Function( _FollowUser value)  followUser,required TResult Function( _FavoriteVideo value)  favoriteVideo,}){
final _that = this;
switch (_that) {
case _LikeVideo():
return likeVideo(_that);case _FollowUser():
return followUser(_that);case _FavoriteVideo():
return favoriteVideo(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LikeVideo value)?  likeVideo,TResult? Function( _FollowUser value)?  followUser,TResult? Function( _FavoriteVideo value)?  favoriteVideo,}){
final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that);case _FollowUser() when followUser != null:
return followUser(_that);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int videoId,  bool isLiked,  int likeCount)?  likeVideo,TResult Function( int userId,  bool isFollowing)?  followUser,TResult Function( int videoId,  bool isFavorited,  int favoriteCount)?  favoriteVideo,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that.videoId,_that.isLiked,_that.likeCount);case _FollowUser() when followUser != null:
return followUser(_that.userId,_that.isFollowing);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that.videoId,_that.isFavorited,_that.favoriteCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int videoId,  bool isLiked,  int likeCount)  likeVideo,required TResult Function( int userId,  bool isFollowing)  followUser,required TResult Function( int videoId,  bool isFavorited,  int favoriteCount)  favoriteVideo,}) {final _that = this;
switch (_that) {
case _LikeVideo():
return likeVideo(_that.videoId,_that.isLiked,_that.likeCount);case _FollowUser():
return followUser(_that.userId,_that.isFollowing);case _FavoriteVideo():
return favoriteVideo(_that.videoId,_that.isFavorited,_that.favoriteCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int videoId,  bool isLiked,  int likeCount)?  likeVideo,TResult? Function( int userId,  bool isFollowing)?  followUser,TResult? Function( int videoId,  bool isFavorited,  int favoriteCount)?  favoriteVideo,}) {final _that = this;
switch (_that) {
case _LikeVideo() when likeVideo != null:
return likeVideo(_that.videoId,_that.isLiked,_that.likeCount);case _FollowUser() when followUser != null:
return followUser(_that.userId,_that.isFollowing);case _FavoriteVideo() when favoriteVideo != null:
return favoriteVideo(_that.videoId,_that.isFavorited,_that.favoriteCount);case _:
  return null;

}
}

}

/// @nodoc


class _LikeVideo implements VideoActionEvent {
  const _LikeVideo(this.videoId, {required this.isLiked, required this.likeCount});
  

 final  int videoId;
 final  bool isLiked;
 final  int likeCount;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LikeVideoCopyWith<_LikeVideo> get copyWith => __$LikeVideoCopyWithImpl<_LikeVideo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LikeVideo&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,isLiked,likeCount);

@override
String toString() {
  return 'VideoActionEvent.likeVideo(videoId: $videoId, isLiked: $isLiked, likeCount: $likeCount)';
}


}

/// @nodoc
abstract mixin class _$LikeVideoCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$LikeVideoCopyWith(_LikeVideo value, $Res Function(_LikeVideo) _then) = __$LikeVideoCopyWithImpl;
@useResult
$Res call({
 int videoId, bool isLiked, int likeCount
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
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? isLiked = null,Object? likeCount = null,}) {
  return _then(_LikeVideo(
null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _FollowUser implements VideoActionEvent {
  const _FollowUser(this.userId, {required this.isFollowing});
  

 final  int userId;
 final  bool isFollowing;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowUserCopyWith<_FollowUser> get copyWith => __$FollowUserCopyWithImpl<_FollowUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowUser&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing));
}


@override
int get hashCode => Object.hash(runtimeType,userId,isFollowing);

@override
String toString() {
  return 'VideoActionEvent.followUser(userId: $userId, isFollowing: $isFollowing)';
}


}

/// @nodoc
abstract mixin class _$FollowUserCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$FollowUserCopyWith(_FollowUser value, $Res Function(_FollowUser) _then) = __$FollowUserCopyWithImpl;
@useResult
$Res call({
 int userId, bool isFollowing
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
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? isFollowing = null,}) {
  return _then(_FollowUser(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,isFollowing: null == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _FavoriteVideo implements VideoActionEvent {
  const _FavoriteVideo(this.videoId, {required this.isFavorited, required this.favoriteCount});
  

 final  int videoId;
 final  bool isFavorited;
 final  int favoriteCount;

/// Create a copy of VideoActionEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteVideoCopyWith<_FavoriteVideo> get copyWith => __$FavoriteVideoCopyWithImpl<_FavoriteVideo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteVideo&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.isFavorited, isFavorited) || other.isFavorited == isFavorited)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,isFavorited,favoriteCount);

@override
String toString() {
  return 'VideoActionEvent.favoriteVideo(videoId: $videoId, isFavorited: $isFavorited, favoriteCount: $favoriteCount)';
}


}

/// @nodoc
abstract mixin class _$FavoriteVideoCopyWith<$Res> implements $VideoActionEventCopyWith<$Res> {
  factory _$FavoriteVideoCopyWith(_FavoriteVideo value, $Res Function(_FavoriteVideo) _then) = __$FavoriteVideoCopyWithImpl;
@useResult
$Res call({
 int videoId, bool isFavorited, int favoriteCount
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
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? isFavorited = null,Object? favoriteCount = null,}) {
  return _then(_FavoriteVideo(
null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,isFavorited: null == isFavorited ? _self.isFavorited : isFavorited // ignore: cast_nullable_to_non_nullable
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
