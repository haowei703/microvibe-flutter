// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommentEntity {

 int get id; DateTime get createdAt; DateTime get updatedAt; int get videoId; int get userId; String get content; int? get parentId; int? get rootId; int? get replyToUserId; int get likeCount; int get replyCount; CommentStatus get status;// 扩展字段（用于显示）
 String? get userName; String? get userAvatar; String? get replyToUserName; bool? get isLiked;
/// Create a copy of CommentEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentEntityCopyWith<CommentEntity> get copyWith => _$CommentEntityCopyWithImpl<CommentEntity>(this as CommentEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommentEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.content, content) || other.content == content)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.rootId, rootId) || other.rootId == rootId)&&(identical(other.replyToUserId, replyToUserId) || other.replyToUserId == replyToUserId)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.replyCount, replyCount) || other.replyCount == replyCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.replyToUserName, replyToUserName) || other.replyToUserName == replyToUserName)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}


@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,userId,content,parentId,rootId,replyToUserId,likeCount,replyCount,status,userName,userAvatar,replyToUserName,isLiked);

@override
String toString() {
  return 'CommentEntity(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, userId: $userId, content: $content, parentId: $parentId, rootId: $rootId, replyToUserId: $replyToUserId, likeCount: $likeCount, replyCount: $replyCount, status: $status, userName: $userName, userAvatar: $userAvatar, replyToUserName: $replyToUserName, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class $CommentEntityCopyWith<$Res>  {
  factory $CommentEntityCopyWith(CommentEntity value, $Res Function(CommentEntity) _then) = _$CommentEntityCopyWithImpl;
@useResult
$Res call({
 int id, DateTime createdAt, DateTime updatedAt, int videoId, int userId, String content, int? parentId, int? rootId, int? replyToUserId, int likeCount, int replyCount, CommentStatus status, String? userName, String? userAvatar, String? replyToUserName, bool? isLiked
});




}
/// @nodoc
class _$CommentEntityCopyWithImpl<$Res>
    implements $CommentEntityCopyWith<$Res> {
  _$CommentEntityCopyWithImpl(this._self, this._then);

  final CommentEntity _self;
  final $Res Function(CommentEntity) _then;

/// Create a copy of CommentEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? videoId = null,Object? userId = null,Object? content = null,Object? parentId = freezed,Object? rootId = freezed,Object? replyToUserId = freezed,Object? likeCount = null,Object? replyCount = null,Object? status = null,Object? userName = freezed,Object? userAvatar = freezed,Object? replyToUserName = freezed,Object? isLiked = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,rootId: freezed == rootId ? _self.rootId : rootId // ignore: cast_nullable_to_non_nullable
as int?,replyToUserId: freezed == replyToUserId ? _self.replyToUserId : replyToUserId // ignore: cast_nullable_to_non_nullable
as int?,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,replyCount: null == replyCount ? _self.replyCount : replyCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommentStatus,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,replyToUserName: freezed == replyToUserName ? _self.replyToUserName : replyToUserName // ignore: cast_nullable_to_non_nullable
as String?,isLiked: freezed == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [CommentEntity].
extension CommentEntityPatterns on CommentEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommentEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommentEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommentEntity value)  $default,){
final _that = this;
switch (_that) {
case _CommentEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommentEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CommentEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  DateTime createdAt,  DateTime updatedAt,  int videoId,  int userId,  String content,  int? parentId,  int? rootId,  int? replyToUserId,  int likeCount,  int replyCount,  CommentStatus status,  String? userName,  String? userAvatar,  String? replyToUserName,  bool? isLiked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommentEntity() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.userId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId,_that.likeCount,_that.replyCount,_that.status,_that.userName,_that.userAvatar,_that.replyToUserName,_that.isLiked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  DateTime createdAt,  DateTime updatedAt,  int videoId,  int userId,  String content,  int? parentId,  int? rootId,  int? replyToUserId,  int likeCount,  int replyCount,  CommentStatus status,  String? userName,  String? userAvatar,  String? replyToUserName,  bool? isLiked)  $default,) {final _that = this;
switch (_that) {
case _CommentEntity():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.userId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId,_that.likeCount,_that.replyCount,_that.status,_that.userName,_that.userAvatar,_that.replyToUserName,_that.isLiked);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  DateTime createdAt,  DateTime updatedAt,  int videoId,  int userId,  String content,  int? parentId,  int? rootId,  int? replyToUserId,  int likeCount,  int replyCount,  CommentStatus status,  String? userName,  String? userAvatar,  String? replyToUserName,  bool? isLiked)?  $default,) {final _that = this;
switch (_that) {
case _CommentEntity() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.userId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId,_that.likeCount,_that.replyCount,_that.status,_that.userName,_that.userAvatar,_that.replyToUserName,_that.isLiked);case _:
  return null;

}
}

}

/// @nodoc


class _CommentEntity implements CommentEntity {
  const _CommentEntity({required this.id, required this.createdAt, required this.updatedAt, required this.videoId, required this.userId, required this.content, this.parentId, this.rootId, this.replyToUserId, required this.likeCount, required this.replyCount, required this.status, this.userName, this.userAvatar, this.replyToUserName, this.isLiked});
  

@override final  int id;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  int videoId;
@override final  int userId;
@override final  String content;
@override final  int? parentId;
@override final  int? rootId;
@override final  int? replyToUserId;
@override final  int likeCount;
@override final  int replyCount;
@override final  CommentStatus status;
// 扩展字段（用于显示）
@override final  String? userName;
@override final  String? userAvatar;
@override final  String? replyToUserName;
@override final  bool? isLiked;

/// Create a copy of CommentEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentEntityCopyWith<_CommentEntity> get copyWith => __$CommentEntityCopyWithImpl<_CommentEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommentEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.content, content) || other.content == content)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.rootId, rootId) || other.rootId == rootId)&&(identical(other.replyToUserId, replyToUserId) || other.replyToUserId == replyToUserId)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.replyCount, replyCount) || other.replyCount == replyCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.replyToUserName, replyToUserName) || other.replyToUserName == replyToUserName)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}


@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,userId,content,parentId,rootId,replyToUserId,likeCount,replyCount,status,userName,userAvatar,replyToUserName,isLiked);

@override
String toString() {
  return 'CommentEntity(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, userId: $userId, content: $content, parentId: $parentId, rootId: $rootId, replyToUserId: $replyToUserId, likeCount: $likeCount, replyCount: $replyCount, status: $status, userName: $userName, userAvatar: $userAvatar, replyToUserName: $replyToUserName, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class _$CommentEntityCopyWith<$Res> implements $CommentEntityCopyWith<$Res> {
  factory _$CommentEntityCopyWith(_CommentEntity value, $Res Function(_CommentEntity) _then) = __$CommentEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, DateTime createdAt, DateTime updatedAt, int videoId, int userId, String content, int? parentId, int? rootId, int? replyToUserId, int likeCount, int replyCount, CommentStatus status, String? userName, String? userAvatar, String? replyToUserName, bool? isLiked
});




}
/// @nodoc
class __$CommentEntityCopyWithImpl<$Res>
    implements _$CommentEntityCopyWith<$Res> {
  __$CommentEntityCopyWithImpl(this._self, this._then);

  final _CommentEntity _self;
  final $Res Function(_CommentEntity) _then;

/// Create a copy of CommentEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? videoId = null,Object? userId = null,Object? content = null,Object? parentId = freezed,Object? rootId = freezed,Object? replyToUserId = freezed,Object? likeCount = null,Object? replyCount = null,Object? status = null,Object? userName = freezed,Object? userAvatar = freezed,Object? replyToUserName = freezed,Object? isLiked = freezed,}) {
  return _then(_CommentEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,rootId: freezed == rootId ? _self.rootId : rootId // ignore: cast_nullable_to_non_nullable
as int?,replyToUserId: freezed == replyToUserId ? _self.replyToUserId : replyToUserId // ignore: cast_nullable_to_non_nullable
as int?,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,replyCount: null == replyCount ? _self.replyCount : replyCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommentStatus,userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,replyToUserName: freezed == replyToUserName ? _self.replyToUserName : replyToUserName // ignore: cast_nullable_to_non_nullable
as String?,isLiked: freezed == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
