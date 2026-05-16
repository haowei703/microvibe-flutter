// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoHistoryModel {

 int get id;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'video_id') int get videoId; int get position; int get duration; bool get finished; VideoModel? get video;
/// Create a copy of VideoHistoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoHistoryModelCopyWith<VideoHistoryModel> get copyWith => _$VideoHistoryModelCopyWithImpl<VideoHistoryModel>(this as VideoHistoryModel, _$identity);

  /// Serializes this VideoHistoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoHistoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.video, video) || other.video == video));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,position,duration,finished,video);

@override
String toString() {
  return 'VideoHistoryModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, position: $position, duration: $duration, finished: $finished, video: $video)';
}


}

/// @nodoc
abstract mixin class $VideoHistoryModelCopyWith<$Res>  {
  factory $VideoHistoryModelCopyWith(VideoHistoryModel value, $Res Function(VideoHistoryModel) _then) = _$VideoHistoryModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'video_id') int videoId, int position, int duration, bool finished, VideoModel? video
});


$VideoModelCopyWith<$Res>? get video;

}
/// @nodoc
class _$VideoHistoryModelCopyWithImpl<$Res>
    implements $VideoHistoryModelCopyWith<$Res> {
  _$VideoHistoryModelCopyWithImpl(this._self, this._then);

  final VideoHistoryModel _self;
  final $Res Function(VideoHistoryModel) _then;

/// Create a copy of VideoHistoryModel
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
as VideoModel?,
  ));
}
/// Create a copy of VideoHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoModelCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoModelCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}


/// Adds pattern-matching-related methods to [VideoHistoryModel].
extension VideoHistoryModelPatterns on VideoHistoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoHistoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoHistoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoHistoryModel value)  $default,){
final _that = this;
switch (_that) {
case _VideoHistoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoHistoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _VideoHistoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'video_id')  int videoId,  int position,  int duration,  bool finished,  VideoModel? video)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoHistoryModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'video_id')  int videoId,  int position,  int duration,  bool finished,  VideoModel? video)  $default,) {final _that = this;
switch (_that) {
case _VideoHistoryModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'video_id')  int videoId,  int position,  int duration,  bool finished,  VideoModel? video)?  $default,) {final _that = this;
switch (_that) {
case _VideoHistoryModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.position,_that.duration,_that.finished,_that.video);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoHistoryModel extends VideoHistoryModel {
  const _VideoHistoryModel({required this.id, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'video_id') required this.videoId, required this.position, required this.duration, this.finished = false, this.video}): super._();
  factory _VideoHistoryModel.fromJson(Map<String, dynamic> json) => _$VideoHistoryModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'video_id') final  int videoId;
@override final  int position;
@override final  int duration;
@override@JsonKey() final  bool finished;
@override final  VideoModel? video;

/// Create a copy of VideoHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoHistoryModelCopyWith<_VideoHistoryModel> get copyWith => __$VideoHistoryModelCopyWithImpl<_VideoHistoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoHistoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoHistoryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.position, position) || other.position == position)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.finished, finished) || other.finished == finished)&&(identical(other.video, video) || other.video == video));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,position,duration,finished,video);

@override
String toString() {
  return 'VideoHistoryModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, position: $position, duration: $duration, finished: $finished, video: $video)';
}


}

/// @nodoc
abstract mixin class _$VideoHistoryModelCopyWith<$Res> implements $VideoHistoryModelCopyWith<$Res> {
  factory _$VideoHistoryModelCopyWith(_VideoHistoryModel value, $Res Function(_VideoHistoryModel) _then) = __$VideoHistoryModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'video_id') int videoId, int position, int duration, bool finished, VideoModel? video
});


@override $VideoModelCopyWith<$Res>? get video;

}
/// @nodoc
class __$VideoHistoryModelCopyWithImpl<$Res>
    implements _$VideoHistoryModelCopyWith<$Res> {
  __$VideoHistoryModelCopyWithImpl(this._self, this._then);

  final _VideoHistoryModel _self;
  final $Res Function(_VideoHistoryModel) _then;

/// Create a copy of VideoHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? videoId = null,Object? position = null,Object? duration = null,Object? finished = null,Object? video = freezed,}) {
  return _then(_VideoHistoryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoModel?,
  ));
}

/// Create a copy of VideoHistoryModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoModelCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $VideoModelCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}

// dart format on
