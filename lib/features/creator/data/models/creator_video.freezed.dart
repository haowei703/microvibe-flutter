// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_video.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatorVideo {

 int get id; String get title;@JsonKey(name: 'cover_url') String get coverUrl; int get status;// 1:正常, 2:审核中, 3:违规
@JsonKey(name: 'play_count') int get playCount;@JsonKey(name: 'like_count') int get likeCount;@JsonKey(name: 'allow_comment') bool get allowComment;@JsonKey(name: 'is_public') bool get isPublic;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of CreatorVideo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorVideoCopyWith<CreatorVideo> get copyWith => _$CreatorVideoCopyWithImpl<CreatorVideo>(this as CreatorVideo, _$identity);

  /// Serializes this CreatorVideo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorVideo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.playCount, playCount) || other.playCount == playCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,coverUrl,status,playCount,likeCount,allowComment,isPublic,createdAt);

@override
String toString() {
  return 'CreatorVideo(id: $id, title: $title, coverUrl: $coverUrl, status: $status, playCount: $playCount, likeCount: $likeCount, allowComment: $allowComment, isPublic: $isPublic, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $CreatorVideoCopyWith<$Res>  {
  factory $CreatorVideoCopyWith(CreatorVideo value, $Res Function(CreatorVideo) _then) = _$CreatorVideoCopyWithImpl;
@useResult
$Res call({
 int id, String title,@JsonKey(name: 'cover_url') String coverUrl, int status,@JsonKey(name: 'play_count') int playCount,@JsonKey(name: 'like_count') int likeCount,@JsonKey(name: 'allow_comment') bool allowComment,@JsonKey(name: 'is_public') bool isPublic,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$CreatorVideoCopyWithImpl<$Res>
    implements $CreatorVideoCopyWith<$Res> {
  _$CreatorVideoCopyWithImpl(this._self, this._then);

  final CreatorVideo _self;
  final $Res Function(CreatorVideo) _then;

/// Create a copy of CreatorVideo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? coverUrl = null,Object? status = null,Object? playCount = null,Object? likeCount = null,Object? allowComment = null,Object? isPublic = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,playCount: null == playCount ? _self.playCount : playCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorVideo].
extension CreatorVideoPatterns on CreatorVideo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorVideo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorVideo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorVideo value)  $default,){
final _that = this;
switch (_that) {
case _CreatorVideo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorVideo value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorVideo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'cover_url')  String coverUrl,  int status, @JsonKey(name: 'play_count')  int playCount, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'allow_comment')  bool allowComment, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorVideo() when $default != null:
return $default(_that.id,_that.title,_that.coverUrl,_that.status,_that.playCount,_that.likeCount,_that.allowComment,_that.isPublic,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title, @JsonKey(name: 'cover_url')  String coverUrl,  int status, @JsonKey(name: 'play_count')  int playCount, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'allow_comment')  bool allowComment, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CreatorVideo():
return $default(_that.id,_that.title,_that.coverUrl,_that.status,_that.playCount,_that.likeCount,_that.allowComment,_that.isPublic,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title, @JsonKey(name: 'cover_url')  String coverUrl,  int status, @JsonKey(name: 'play_count')  int playCount, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'allow_comment')  bool allowComment, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CreatorVideo() when $default != null:
return $default(_that.id,_that.title,_that.coverUrl,_that.status,_that.playCount,_that.likeCount,_that.allowComment,_that.isPublic,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatorVideo implements CreatorVideo {
  const _CreatorVideo({required this.id, required this.title, @JsonKey(name: 'cover_url') required this.coverUrl, required this.status, @JsonKey(name: 'play_count') required this.playCount, @JsonKey(name: 'like_count') required this.likeCount, @JsonKey(name: 'allow_comment') required this.allowComment, @JsonKey(name: 'is_public') required this.isPublic, @JsonKey(name: 'created_at') required this.createdAt});
  factory _CreatorVideo.fromJson(Map<String, dynamic> json) => _$CreatorVideoFromJson(json);

@override final  int id;
@override final  String title;
@override@JsonKey(name: 'cover_url') final  String coverUrl;
@override final  int status;
// 1:正常, 2:审核中, 3:违规
@override@JsonKey(name: 'play_count') final  int playCount;
@override@JsonKey(name: 'like_count') final  int likeCount;
@override@JsonKey(name: 'allow_comment') final  bool allowComment;
@override@JsonKey(name: 'is_public') final  bool isPublic;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of CreatorVideo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorVideoCopyWith<_CreatorVideo> get copyWith => __$CreatorVideoCopyWithImpl<_CreatorVideo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorVideoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorVideo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.playCount, playCount) || other.playCount == playCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,coverUrl,status,playCount,likeCount,allowComment,isPublic,createdAt);

@override
String toString() {
  return 'CreatorVideo(id: $id, title: $title, coverUrl: $coverUrl, status: $status, playCount: $playCount, likeCount: $likeCount, allowComment: $allowComment, isPublic: $isPublic, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CreatorVideoCopyWith<$Res> implements $CreatorVideoCopyWith<$Res> {
  factory _$CreatorVideoCopyWith(_CreatorVideo value, $Res Function(_CreatorVideo) _then) = __$CreatorVideoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title,@JsonKey(name: 'cover_url') String coverUrl, int status,@JsonKey(name: 'play_count') int playCount,@JsonKey(name: 'like_count') int likeCount,@JsonKey(name: 'allow_comment') bool allowComment,@JsonKey(name: 'is_public') bool isPublic,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$CreatorVideoCopyWithImpl<$Res>
    implements _$CreatorVideoCopyWith<$Res> {
  __$CreatorVideoCopyWithImpl(this._self, this._then);

  final _CreatorVideo _self;
  final $Res Function(_CreatorVideo) _then;

/// Create a copy of CreatorVideo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? coverUrl = null,Object? status = null,Object? playCount = null,Object? likeCount = null,Object? allowComment = null,Object? isPublic = null,Object? createdAt = null,}) {
  return _then(_CreatorVideo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,coverUrl: null == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,playCount: null == playCount ? _self.playCount : playCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,allowComment: null == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
