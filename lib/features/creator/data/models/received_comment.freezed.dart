// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'received_comment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReceivedComment {

 int get id;@JsonKey(name: 'video_id') int get videoId;@JsonKey(name: 'video_title') String get videoTitle; UserModel get user; String get content;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'is_pinned') bool get isPinned;
/// Create a copy of ReceivedComment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivedCommentCopyWith<ReceivedComment> get copyWith => _$ReceivedCommentCopyWithImpl<ReceivedComment>(this as ReceivedComment, _$identity);

  /// Serializes this ReceivedComment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivedComment&&(identical(other.id, id) || other.id == id)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.user, user) || other.user == user)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,videoId,videoTitle,user,content,createdAt,isPinned);

@override
String toString() {
  return 'ReceivedComment(id: $id, videoId: $videoId, videoTitle: $videoTitle, user: $user, content: $content, createdAt: $createdAt, isPinned: $isPinned)';
}


}

/// @nodoc
abstract mixin class $ReceivedCommentCopyWith<$Res>  {
  factory $ReceivedCommentCopyWith(ReceivedComment value, $Res Function(ReceivedComment) _then) = _$ReceivedCommentCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'video_id') int videoId,@JsonKey(name: 'video_title') String videoTitle, UserModel user, String content,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'is_pinned') bool isPinned
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$ReceivedCommentCopyWithImpl<$Res>
    implements $ReceivedCommentCopyWith<$Res> {
  _$ReceivedCommentCopyWithImpl(this._self, this._then);

  final ReceivedComment _self;
  final $Res Function(ReceivedComment) _then;

/// Create a copy of ReceivedComment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? videoId = null,Object? videoTitle = null,Object? user = null,Object? content = null,Object? createdAt = null,Object? isPinned = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,videoTitle: null == videoTitle ? _self.videoTitle : videoTitle // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ReceivedComment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReceivedComment].
extension ReceivedCommentPatterns on ReceivedComment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceivedComment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceivedComment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceivedComment value)  $default,){
final _that = this;
switch (_that) {
case _ReceivedComment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceivedComment value)?  $default,){
final _that = this;
switch (_that) {
case _ReceivedComment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'video_id')  int videoId, @JsonKey(name: 'video_title')  String videoTitle,  UserModel user,  String content, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_pinned')  bool isPinned)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceivedComment() when $default != null:
return $default(_that.id,_that.videoId,_that.videoTitle,_that.user,_that.content,_that.createdAt,_that.isPinned);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'video_id')  int videoId, @JsonKey(name: 'video_title')  String videoTitle,  UserModel user,  String content, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_pinned')  bool isPinned)  $default,) {final _that = this;
switch (_that) {
case _ReceivedComment():
return $default(_that.id,_that.videoId,_that.videoTitle,_that.user,_that.content,_that.createdAt,_that.isPinned);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'video_id')  int videoId, @JsonKey(name: 'video_title')  String videoTitle,  UserModel user,  String content, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_pinned')  bool isPinned)?  $default,) {final _that = this;
switch (_that) {
case _ReceivedComment() when $default != null:
return $default(_that.id,_that.videoId,_that.videoTitle,_that.user,_that.content,_that.createdAt,_that.isPinned);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReceivedComment implements ReceivedComment {
  const _ReceivedComment({required this.id, @JsonKey(name: 'video_id') required this.videoId, @JsonKey(name: 'video_title') required this.videoTitle, required this.user, required this.content, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'is_pinned') this.isPinned = false});
  factory _ReceivedComment.fromJson(Map<String, dynamic> json) => _$ReceivedCommentFromJson(json);

@override final  int id;
@override@JsonKey(name: 'video_id') final  int videoId;
@override@JsonKey(name: 'video_title') final  String videoTitle;
@override final  UserModel user;
@override final  String content;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'is_pinned') final  bool isPinned;

/// Create a copy of ReceivedComment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivedCommentCopyWith<_ReceivedComment> get copyWith => __$ReceivedCommentCopyWithImpl<_ReceivedComment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceivedCommentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceivedComment&&(identical(other.id, id) || other.id == id)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.user, user) || other.user == user)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,videoId,videoTitle,user,content,createdAt,isPinned);

@override
String toString() {
  return 'ReceivedComment(id: $id, videoId: $videoId, videoTitle: $videoTitle, user: $user, content: $content, createdAt: $createdAt, isPinned: $isPinned)';
}


}

/// @nodoc
abstract mixin class _$ReceivedCommentCopyWith<$Res> implements $ReceivedCommentCopyWith<$Res> {
  factory _$ReceivedCommentCopyWith(_ReceivedComment value, $Res Function(_ReceivedComment) _then) = __$ReceivedCommentCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'video_id') int videoId,@JsonKey(name: 'video_title') String videoTitle, UserModel user, String content,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'is_pinned') bool isPinned
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$ReceivedCommentCopyWithImpl<$Res>
    implements _$ReceivedCommentCopyWith<$Res> {
  __$ReceivedCommentCopyWithImpl(this._self, this._then);

  final _ReceivedComment _self;
  final $Res Function(_ReceivedComment) _then;

/// Create a copy of ReceivedComment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? videoId = null,Object? videoTitle = null,Object? user = null,Object? content = null,Object? createdAt = null,Object? isPinned = null,}) {
  return _then(_ReceivedComment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,videoTitle: null == videoTitle ? _self.videoTitle : videoTitle // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ReceivedComment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
