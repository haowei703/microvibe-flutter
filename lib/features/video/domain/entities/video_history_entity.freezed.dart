// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_history_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoHistoryEntity {

 int get id; DateTime get createdAt; DateTime get updatedAt; int get videoId; int get position; int get duration; bool get finished; VideoEntity? get video;
/// Create a copy of VideoHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoHistoryEntityCopyWith<VideoHistoryEntity> get copyWith => _$VideoHistoryEntityCopyWithImpl<VideoHistoryEntity>(this as VideoHistoryEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoHistoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.video, video) || other.video == video));
}


@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,position,duration,finished,video);

@override
String toString() {
  return 'VideoHistoryEntity(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, position: $position, duration: $duration, finished: $finished, video: $video)';
}


}

/// @nodoc
abstract mixin class $VideoHistoryEntityCopyWith<$Res>  {
  factory $VideoHistoryEntityCopyWith(VideoHistoryEntity value, $Res Function(VideoHistoryEntity) _then) = _$VideoHistoryEntityCopyWithImpl;
@useResult
$Res call({
 int id, DateTime createdAt, DateTime updatedAt, int videoId, int position, int duration, bool finished, VideoEntity? video
});


$VideoEntityCopyWith<$Res>? get video;

}
/// @nodoc
class _$VideoHistoryEntityCopyWithImpl<$Res>
    implements $VideoHistoryEntityCopyWith<$Res> {
  _$VideoHistoryEntityCopyWithImpl(this._self, this._then);

  final VideoHistoryEntity _self;
  final $Res Function(VideoHistoryEntity) _then;

/// Create a copy of VideoHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? videoId = null,Object? position = null,Object? duration = null,Object? finished = null,Object? video = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoEntity?,
  ));
}
/// Create a copy of VideoHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoEntityCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoEntityCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}


/// Adds pattern-matching-related methods to [VideoHistoryEntity].
extension VideoHistoryEntityPatterns on VideoHistoryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoHistoryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoHistoryEntity value)  $default,){
final _that = this;
switch (_that) {
case _VideoHistoryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoHistoryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _VideoHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  DateTime createdAt,  DateTime updatedAt,  int videoId,  int position,  int duration,  bool finished,  VideoEntity? video)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoHistoryEntity() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.position,_that.duration,_that.finished,_that.video);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  DateTime createdAt,  DateTime updatedAt,  int videoId,  int position,  int duration,  bool finished,  VideoEntity? video)  $default,) {final _that = this;
switch (_that) {
case _VideoHistoryEntity():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.position,_that.duration,_that.finished,_that.video);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  DateTime createdAt,  DateTime updatedAt,  int videoId,  int position,  int duration,  bool finished,  VideoEntity? video)?  $default,) {final _that = this;
switch (_that) {
case _VideoHistoryEntity() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.position,_that.duration,_that.finished,_that.video);case _:
  return null;

}
}

}

/// @nodoc


class _VideoHistoryEntity implements VideoHistoryEntity {
  const _VideoHistoryEntity({required this.id, required this.createdAt, required this.updatedAt, required this.videoId, required this.position, required this.duration, this.finished = false, this.video});
  

@override final  int id;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int videoId;
@override final  int position;
@override final  int duration;
@override@JsonKey() final  bool finished;
@override final  VideoEntity? video;

/// Create a copy of VideoHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoHistoryEntityCopyWith<_VideoHistoryEntity> get copyWith => __$VideoHistoryEntityCopyWithImpl<_VideoHistoryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoHistoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.video, video) || other.video == video));
}


@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,position,duration,finished,video);

@override
String toString() {
  return 'VideoHistoryEntity(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, position: $position, duration: $duration, finished: $finished, video: $video)';
}


}

/// @nodoc
abstract mixin class _$VideoHistoryEntityCopyWith<$Res> implements $VideoHistoryEntityCopyWith<$Res> {
  factory _$VideoHistoryEntityCopyWith(_VideoHistoryEntity value, $Res Function(_VideoHistoryEntity) _then) = __$VideoHistoryEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, DateTime createdAt, DateTime updatedAt, int videoId, int position, int duration, bool finished, VideoEntity? video
});


@override $VideoEntityCopyWith<$Res>? get video;

}
/// @nodoc
class __$VideoHistoryEntityCopyWithImpl<$Res>
    implements _$VideoHistoryEntityCopyWith<$Res> {
  __$VideoHistoryEntityCopyWithImpl(this._self, this._then);

  final _VideoHistoryEntity _self;
  final $Res Function(_VideoHistoryEntity) _then;

/// Create a copy of VideoHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? videoId = null,Object? position = null,Object? duration = null,Object? finished = null,Object? video = freezed,}) {
  return _then(_VideoHistoryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoEntity?,
  ));
}

/// Create a copy of VideoHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoEntityCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoEntityCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}

// dart format on
