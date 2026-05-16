// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_comment_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateCommentRequest {

@JsonKey(name: 'video_id') int get videoId; String get content;@JsonKey(name: 'parent_id', includeIfNull: false) int? get parentId;@JsonKey(name: 'root_id', includeIfNull: false) int? get rootId;@JsonKey(name: 'reply_to_user_id', includeIfNull: false) int? get replyToUserId;
/// Create a copy of CreateCommentRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCommentRequestCopyWith<CreateCommentRequest> get copyWith => _$CreateCommentRequestCopyWithImpl<CreateCommentRequest>(this as CreateCommentRequest, _$identity);

  /// Serializes this CreateCommentRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCommentRequest&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.content, content) || other.content == content)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.rootId, rootId) || other.rootId == rootId)&&(identical(other.replyToUserId, replyToUserId) || other.replyToUserId == replyToUserId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,videoId,content,parentId,rootId,replyToUserId);

@override
String toString() {
  return 'CreateCommentRequest(videoId: $videoId, content: $content, parentId: $parentId, rootId: $rootId, replyToUserId: $replyToUserId)';
}


}

/// @nodoc
abstract mixin class $CreateCommentRequestCopyWith<$Res>  {
  factory $CreateCommentRequestCopyWith(CreateCommentRequest value, $Res Function(CreateCommentRequest) _then) = _$CreateCommentRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'video_id') int videoId, String content,@JsonKey(name: 'parent_id', includeIfNull: false) int? parentId,@JsonKey(name: 'root_id', includeIfNull: false) int? rootId,@JsonKey(name: 'reply_to_user_id', includeIfNull: false) int? replyToUserId
});




}
/// @nodoc
class _$CreateCommentRequestCopyWithImpl<$Res>
    implements $CreateCommentRequestCopyWith<$Res> {
  _$CreateCommentRequestCopyWithImpl(this._self, this._then);

  final CreateCommentRequest _self;
  final $Res Function(CreateCommentRequest) _then;

/// Create a copy of CreateCommentRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? videoId = null,Object? content = null,Object? parentId = freezed,Object? rootId = freezed,Object? replyToUserId = freezed,}) {
  return _then(_self.copyWith(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,rootId: freezed == rootId ? _self.rootId : rootId // ignore: cast_nullable_to_non_nullable
as int?,replyToUserId: freezed == replyToUserId ? _self.replyToUserId : replyToUserId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateCommentRequest].
extension CreateCommentRequestPatterns on CreateCommentRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateCommentRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateCommentRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateCommentRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateCommentRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateCommentRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateCommentRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'video_id')  int videoId,  String content, @JsonKey(name: 'parent_id', includeIfNull: false)  int? parentId, @JsonKey(name: 'root_id', includeIfNull: false)  int? rootId, @JsonKey(name: 'reply_to_user_id', includeIfNull: false)  int? replyToUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateCommentRequest() when $default != null:
return $default(_that.videoId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'video_id')  int videoId,  String content, @JsonKey(name: 'parent_id', includeIfNull: false)  int? parentId, @JsonKey(name: 'root_id', includeIfNull: false)  int? rootId, @JsonKey(name: 'reply_to_user_id', includeIfNull: false)  int? replyToUserId)  $default,) {final _that = this;
switch (_that) {
case _CreateCommentRequest():
return $default(_that.videoId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'video_id')  int videoId,  String content, @JsonKey(name: 'parent_id', includeIfNull: false)  int? parentId, @JsonKey(name: 'root_id', includeIfNull: false)  int? rootId, @JsonKey(name: 'reply_to_user_id', includeIfNull: false)  int? replyToUserId)?  $default,) {final _that = this;
switch (_that) {
case _CreateCommentRequest() when $default != null:
return $default(_that.videoId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateCommentRequest extends CreateCommentRequest {
  const _CreateCommentRequest({@JsonKey(name: 'video_id') required this.videoId, required this.content, @JsonKey(name: 'parent_id', includeIfNull: false) this.parentId, @JsonKey(name: 'root_id', includeIfNull: false) this.rootId, @JsonKey(name: 'reply_to_user_id', includeIfNull: false) this.replyToUserId}): super._();
  factory _CreateCommentRequest.fromJson(Map<String, dynamic> json) => _$CreateCommentRequestFromJson(json);

@override@JsonKey(name: 'video_id') final  int videoId;
@override final  String content;
@override@JsonKey(name: 'parent_id', includeIfNull: false) final  int? parentId;
@override@JsonKey(name: 'root_id', includeIfNull: false) final  int? rootId;
@override@JsonKey(name: 'reply_to_user_id', includeIfNull: false) final  int? replyToUserId;

/// Create a copy of CreateCommentRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateCommentRequestCopyWith<_CreateCommentRequest> get copyWith => __$CreateCommentRequestCopyWithImpl<_CreateCommentRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateCommentRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateCommentRequest&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.content, content) || other.content == content)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.rootId, rootId) || other.rootId == rootId)&&(identical(other.replyToUserId, replyToUserId) || other.replyToUserId == replyToUserId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,videoId,content,parentId,rootId,replyToUserId);

@override
String toString() {
  return 'CreateCommentRequest(videoId: $videoId, content: $content, parentId: $parentId, rootId: $rootId, replyToUserId: $replyToUserId)';
}


}

/// @nodoc
abstract mixin class _$CreateCommentRequestCopyWith<$Res> implements $CreateCommentRequestCopyWith<$Res> {
  factory _$CreateCommentRequestCopyWith(_CreateCommentRequest value, $Res Function(_CreateCommentRequest) _then) = __$CreateCommentRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'video_id') int videoId, String content,@JsonKey(name: 'parent_id', includeIfNull: false) int? parentId,@JsonKey(name: 'root_id', includeIfNull: false) int? rootId,@JsonKey(name: 'reply_to_user_id', includeIfNull: false) int? replyToUserId
});




}
/// @nodoc
class __$CreateCommentRequestCopyWithImpl<$Res>
    implements _$CreateCommentRequestCopyWith<$Res> {
  __$CreateCommentRequestCopyWithImpl(this._self, this._then);

  final _CreateCommentRequest _self;
  final $Res Function(_CreateCommentRequest) _then;

/// Create a copy of CreateCommentRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? content = null,Object? parentId = freezed,Object? rootId = freezed,Object? replyToUserId = freezed,}) {
  return _then(_CreateCommentRequest(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,rootId: freezed == rootId ? _self.rootId : rootId // ignore: cast_nullable_to_non_nullable
as int?,replyToUserId: freezed == replyToUserId ? _self.replyToUserId : replyToUserId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
