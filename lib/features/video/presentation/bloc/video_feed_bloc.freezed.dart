// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_feed_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoFeedEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoFeedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoFeedEvent()';
}


}

/// @nodoc
class $VideoFeedEventCopyWith<$Res>  {
$VideoFeedEventCopyWith(VideoFeedEvent _, $Res Function(VideoFeedEvent) __);
}


/// Adds pattern-matching-related methods to [VideoFeedEvent].
extension VideoFeedEventPatterns on VideoFeedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadVideos value)?  loadVideos,TResult Function( _LoadSingleVideo value)?  loadSingleVideo,TResult Function( _LoadWithVideos value)?  loadWithVideos,TResult Function( _VideoActionFired value)?  videoActionFired,TResult Function( _InitialStateRequest value)?  initialStateRequest,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadVideos() when loadVideos != null:
return loadVideos(_that);case _LoadSingleVideo() when loadSingleVideo != null:
return loadSingleVideo(_that);case _LoadWithVideos() when loadWithVideos != null:
return loadWithVideos(_that);case _VideoActionFired() when videoActionFired != null:
return videoActionFired(_that);case _InitialStateRequest() when initialStateRequest != null:
return initialStateRequest(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadVideos value)  loadVideos,required TResult Function( _LoadSingleVideo value)  loadSingleVideo,required TResult Function( _LoadWithVideos value)  loadWithVideos,required TResult Function( _VideoActionFired value)  videoActionFired,required TResult Function( _InitialStateRequest value)  initialStateRequest,}){
final _that = this;
switch (_that) {
case _LoadVideos():
return loadVideos(_that);case _LoadSingleVideo():
return loadSingleVideo(_that);case _LoadWithVideos():
return loadWithVideos(_that);case _VideoActionFired():
return videoActionFired(_that);case _InitialStateRequest():
return initialStateRequest(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadVideos value)?  loadVideos,TResult? Function( _LoadSingleVideo value)?  loadSingleVideo,TResult? Function( _LoadWithVideos value)?  loadWithVideos,TResult? Function( _VideoActionFired value)?  videoActionFired,TResult? Function( _InitialStateRequest value)?  initialStateRequest,}){
final _that = this;
switch (_that) {
case _LoadVideos() when loadVideos != null:
return loadVideos(_that);case _LoadSingleVideo() when loadSingleVideo != null:
return loadSingleVideo(_that);case _LoadWithVideos() when loadWithVideos != null:
return loadWithVideos(_that);case _VideoActionFired() when videoActionFired != null:
return videoActionFired(_that);case _InitialStateRequest() when initialStateRequest != null:
return initialStateRequest(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( RefreshType refreshType,  VideoFeedType type,  int userId,  String? keyword)?  loadVideos,TResult Function( int videoId)?  loadSingleVideo,TResult Function( List<VideoEntity> videos)?  loadWithVideos,TResult Function( VideoActionSignal signal)?  videoActionFired,TResult Function( VideoActionSignal signal)?  initialStateRequest,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadVideos() when loadVideos != null:
return loadVideos(_that.refreshType,_that.type,_that.userId,_that.keyword);case _LoadSingleVideo() when loadSingleVideo != null:
return loadSingleVideo(_that.videoId);case _LoadWithVideos() when loadWithVideos != null:
return loadWithVideos(_that.videos);case _VideoActionFired() when videoActionFired != null:
return videoActionFired(_that.signal);case _InitialStateRequest() when initialStateRequest != null:
return initialStateRequest(_that.signal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( RefreshType refreshType,  VideoFeedType type,  int userId,  String? keyword)  loadVideos,required TResult Function( int videoId)  loadSingleVideo,required TResult Function( List<VideoEntity> videos)  loadWithVideos,required TResult Function( VideoActionSignal signal)  videoActionFired,required TResult Function( VideoActionSignal signal)  initialStateRequest,}) {final _that = this;
switch (_that) {
case _LoadVideos():
return loadVideos(_that.refreshType,_that.type,_that.userId,_that.keyword);case _LoadSingleVideo():
return loadSingleVideo(_that.videoId);case _LoadWithVideos():
return loadWithVideos(_that.videos);case _VideoActionFired():
return videoActionFired(_that.signal);case _InitialStateRequest():
return initialStateRequest(_that.signal);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( RefreshType refreshType,  VideoFeedType type,  int userId,  String? keyword)?  loadVideos,TResult? Function( int videoId)?  loadSingleVideo,TResult? Function( List<VideoEntity> videos)?  loadWithVideos,TResult? Function( VideoActionSignal signal)?  videoActionFired,TResult? Function( VideoActionSignal signal)?  initialStateRequest,}) {final _that = this;
switch (_that) {
case _LoadVideos() when loadVideos != null:
return loadVideos(_that.refreshType,_that.type,_that.userId,_that.keyword);case _LoadSingleVideo() when loadSingleVideo != null:
return loadSingleVideo(_that.videoId);case _LoadWithVideos() when loadWithVideos != null:
return loadWithVideos(_that.videos);case _VideoActionFired() when videoActionFired != null:
return videoActionFired(_that.signal);case _InitialStateRequest() when initialStateRequest != null:
return initialStateRequest(_that.signal);case _:
  return null;

}
}

}

/// @nodoc


class _LoadVideos implements VideoFeedEvent {
  const _LoadVideos({this.refreshType = RefreshType.none, this.type = VideoFeedType.recommended, this.userId = 0, this.keyword});
  

@JsonKey() final  RefreshType refreshType;
@JsonKey() final  VideoFeedType type;
@JsonKey() final  int userId;
 final  String? keyword;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadVideosCopyWith<_LoadVideos> get copyWith => __$LoadVideosCopyWithImpl<_LoadVideos>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadVideos&&(identical(other.refreshType, refreshType) || other.refreshType == refreshType)&&(identical(other.type, type) || other.type == type)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.keyword, keyword) || other.keyword == keyword));
}


@override
int get hashCode => Object.hash(runtimeType,refreshType,type,userId,keyword);

@override
String toString() {
  return 'VideoFeedEvent.loadVideos(refreshType: $refreshType, type: $type, userId: $userId, keyword: $keyword)';
}


}

/// @nodoc
abstract mixin class _$LoadVideosCopyWith<$Res> implements $VideoFeedEventCopyWith<$Res> {
  factory _$LoadVideosCopyWith(_LoadVideos value, $Res Function(_LoadVideos) _then) = __$LoadVideosCopyWithImpl;
@useResult
$Res call({
 RefreshType refreshType, VideoFeedType type, int userId, String? keyword
});




}
/// @nodoc
class __$LoadVideosCopyWithImpl<$Res>
    implements _$LoadVideosCopyWith<$Res> {
  __$LoadVideosCopyWithImpl(this._self, this._then);

  final _LoadVideos _self;
  final $Res Function(_LoadVideos) _then;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? refreshType = null,Object? type = null,Object? userId = null,Object? keyword = freezed,}) {
  return _then(_LoadVideos(
refreshType: null == refreshType ? _self.refreshType : refreshType // ignore: cast_nullable_to_non_nullable
as RefreshType,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as VideoFeedType,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,keyword: freezed == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _LoadSingleVideo implements VideoFeedEvent {
  const _LoadSingleVideo({required this.videoId});
  

 final  int videoId;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadSingleVideoCopyWith<_LoadSingleVideo> get copyWith => __$LoadSingleVideoCopyWithImpl<_LoadSingleVideo>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadSingleVideo&&(identical(other.videoId, videoId) || other.videoId == videoId));
}


@override
int get hashCode => Object.hash(runtimeType,videoId);

@override
String toString() {
  return 'VideoFeedEvent.loadSingleVideo(videoId: $videoId)';
}


}

/// @nodoc
abstract mixin class _$LoadSingleVideoCopyWith<$Res> implements $VideoFeedEventCopyWith<$Res> {
  factory _$LoadSingleVideoCopyWith(_LoadSingleVideo value, $Res Function(_LoadSingleVideo) _then) = __$LoadSingleVideoCopyWithImpl;
@useResult
$Res call({
 int videoId
});




}
/// @nodoc
class __$LoadSingleVideoCopyWithImpl<$Res>
    implements _$LoadSingleVideoCopyWith<$Res> {
  __$LoadSingleVideoCopyWithImpl(this._self, this._then);

  final _LoadSingleVideo _self;
  final $Res Function(_LoadSingleVideo) _then;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,}) {
  return _then(_LoadSingleVideo(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _LoadWithVideos implements VideoFeedEvent {
  const _LoadWithVideos({required final  List<VideoEntity> videos}): _videos = videos;
  

 final  List<VideoEntity> _videos;
 List<VideoEntity> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}


/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadWithVideosCopyWith<_LoadWithVideos> get copyWith => __$LoadWithVideosCopyWithImpl<_LoadWithVideos>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadWithVideos&&const DeepCollectionEquality().equals(other._videos, _videos));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_videos));

@override
String toString() {
  return 'VideoFeedEvent.loadWithVideos(videos: $videos)';
}


}

/// @nodoc
abstract mixin class _$LoadWithVideosCopyWith<$Res> implements $VideoFeedEventCopyWith<$Res> {
  factory _$LoadWithVideosCopyWith(_LoadWithVideos value, $Res Function(_LoadWithVideos) _then) = __$LoadWithVideosCopyWithImpl;
@useResult
$Res call({
 List<VideoEntity> videos
});




}
/// @nodoc
class __$LoadWithVideosCopyWithImpl<$Res>
    implements _$LoadWithVideosCopyWith<$Res> {
  __$LoadWithVideosCopyWithImpl(this._self, this._then);

  final _LoadWithVideos _self;
  final $Res Function(_LoadWithVideos) _then;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videos = null,}) {
  return _then(_LoadWithVideos(
videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,
  ));
}


}

/// @nodoc


class _VideoActionFired implements VideoFeedEvent {
  const _VideoActionFired(this.signal);
  

 final  VideoActionSignal signal;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoActionFiredCopyWith<_VideoActionFired> get copyWith => __$VideoActionFiredCopyWithImpl<_VideoActionFired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoActionFired&&(identical(other.signal, signal) || other.signal == signal));
}


@override
int get hashCode => Object.hash(runtimeType,signal);

@override
String toString() {
  return 'VideoFeedEvent.videoActionFired(signal: $signal)';
}


}

/// @nodoc
abstract mixin class _$VideoActionFiredCopyWith<$Res> implements $VideoFeedEventCopyWith<$Res> {
  factory _$VideoActionFiredCopyWith(_VideoActionFired value, $Res Function(_VideoActionFired) _then) = __$VideoActionFiredCopyWithImpl;
@useResult
$Res call({
 VideoActionSignal signal
});




}
/// @nodoc
class __$VideoActionFiredCopyWithImpl<$Res>
    implements _$VideoActionFiredCopyWith<$Res> {
  __$VideoActionFiredCopyWithImpl(this._self, this._then);

  final _VideoActionFired _self;
  final $Res Function(_VideoActionFired) _then;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? signal = null,}) {
  return _then(_VideoActionFired(
null == signal ? _self.signal : signal // ignore: cast_nullable_to_non_nullable
as VideoActionSignal,
  ));
}


}

/// @nodoc


class _InitialStateRequest implements VideoFeedEvent {
  const _InitialStateRequest(this.signal);
  

 final  VideoActionSignal signal;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialStateRequestCopyWith<_InitialStateRequest> get copyWith => __$InitialStateRequestCopyWithImpl<_InitialStateRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitialStateRequest&&(identical(other.signal, signal) || other.signal == signal));
}


@override
int get hashCode => Object.hash(runtimeType,signal);

@override
String toString() {
  return 'VideoFeedEvent.initialStateRequest(signal: $signal)';
}


}

/// @nodoc
abstract mixin class _$InitialStateRequestCopyWith<$Res> implements $VideoFeedEventCopyWith<$Res> {
  factory _$InitialStateRequestCopyWith(_InitialStateRequest value, $Res Function(_InitialStateRequest) _then) = __$InitialStateRequestCopyWithImpl;
@useResult
$Res call({
 VideoActionSignal signal
});




}
/// @nodoc
class __$InitialStateRequestCopyWithImpl<$Res>
    implements _$InitialStateRequestCopyWith<$Res> {
  __$InitialStateRequestCopyWithImpl(this._self, this._then);

  final _InitialStateRequest _self;
  final $Res Function(_InitialStateRequest) _then;

/// Create a copy of VideoFeedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? signal = null,}) {
  return _then(_InitialStateRequest(
null == signal ? _self.signal : signal // ignore: cast_nullable_to_non_nullable
as VideoActionSignal,
  ));
}


}

// dart format on
