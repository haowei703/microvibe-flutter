// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommentModel {

 int get id;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'video_id') int get videoId;@JsonKey(name: 'user_id') int get userId; String get content;@JsonKey(name: 'parent_id') int? get parentId;@JsonKey(name: 'root_id') int? get rootId;@JsonKey(name: 'reply_to_user_id') int? get replyToUserId;@JsonKey(name: 'like_count') int get likeCount;@JsonKey(name: 'reply_count') int get replyCount; CommentStatus get status;// 扩展字段（用于显示）
@JsonKey(name: 'user_name') String? get userName;@JsonKey(name: 'user_avatar') String? get userAvatar;@JsonKey(name: 'is_liked') bool? get isLiked; UserModel? get user;@JsonKey(name: 'reply_to_user') UserModel? get replyToUser;
/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentModelCopyWith<CommentModel> get copyWith => _$CommentModelCopyWithImpl<CommentModel>(this as CommentModel, _$identity);

  /// Serializes this CommentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.content, content) || other.content == content)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.rootId, rootId) || other.rootId == rootId)&&(identical(other.replyToUserId, replyToUserId) || other.replyToUserId == replyToUserId)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.replyCount, replyCount) || other.replyCount == replyCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.user, user) || other.user == user)&&(identical(other.replyToUser, replyToUser) || other.replyToUser == replyToUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,userId,content,parentId,rootId,replyToUserId,likeCount,replyCount,status,userName,userAvatar,isLiked,user,replyToUser);

@override
String toString() {
  return 'CommentModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, userId: $userId, content: $content, parentId: $parentId, rootId: $rootId, replyToUserId: $replyToUserId, likeCount: $likeCount, replyCount: $replyCount, status: $status, userName: $userName, userAvatar: $userAvatar, isLiked: $isLiked, user: $user, replyToUser: $replyToUser)';
}


}

/// @nodoc
abstract mixin class $CommentModelCopyWith<$Res>  {
  factory $CommentModelCopyWith(CommentModel value, $Res Function(CommentModel) _then) = _$CommentModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'video_id') int videoId,@JsonKey(name: 'user_id') int userId, String content,@JsonKey(name: 'parent_id') int? parentId,@JsonKey(name: 'root_id') int? rootId,@JsonKey(name: 'reply_to_user_id') int? replyToUserId,@JsonKey(name: 'like_count') int likeCount,@JsonKey(name: 'reply_count') int replyCount, CommentStatus status,@JsonKey(name: 'user_name') String? userName,@JsonKey(name: 'user_avatar') String? userAvatar,@JsonKey(name: 'is_liked') bool? isLiked, UserModel? user,@JsonKey(name: 'reply_to_user') UserModel? replyToUser
});


$UserModelCopyWith<$Res>? get user;$UserModelCopyWith<$Res>? get replyToUser;

}
/// @nodoc
class _$CommentModelCopyWithImpl<$Res>
    implements $CommentModelCopyWith<$Res> {
  _$CommentModelCopyWithImpl(this._self, this._then);

  final CommentModel _self;
  final $Res Function(CommentModel) _then;

/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? videoId = null,Object? userId = null,Object? content = null,Object? parentId = freezed,Object? rootId = freezed,Object? replyToUserId = freezed,Object? likeCount = null,Object? replyCount = null,Object? status = null,Object? userName = freezed,Object? userAvatar = freezed,Object? isLiked = freezed,Object? user = freezed,Object? replyToUser = freezed,}) {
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
as String?,isLiked: freezed == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,replyToUser: freezed == replyToUser ? _self.replyToUser : replyToUser // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}
/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get replyToUser {
    if (_self.replyToUser == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.replyToUser!, (value) {
    return _then(_self.copyWith(replyToUser: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommentModel].
extension CommentModelPatterns on CommentModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommentModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommentModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommentModel value)  $default,){
final _that = this;
switch (_that) {
case _CommentModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommentModel value)?  $default,){
final _that = this;
switch (_that) {
case _CommentModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'video_id')  int videoId, @JsonKey(name: 'user_id')  int userId,  String content, @JsonKey(name: 'parent_id')  int? parentId, @JsonKey(name: 'root_id')  int? rootId, @JsonKey(name: 'reply_to_user_id')  int? replyToUserId, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'reply_count')  int replyCount,  CommentStatus status, @JsonKey(name: 'user_name')  String? userName, @JsonKey(name: 'user_avatar')  String? userAvatar, @JsonKey(name: 'is_liked')  bool? isLiked,  UserModel? user, @JsonKey(name: 'reply_to_user')  UserModel? replyToUser)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommentModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.userId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId,_that.likeCount,_that.replyCount,_that.status,_that.userName,_that.userAvatar,_that.isLiked,_that.user,_that.replyToUser);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'video_id')  int videoId, @JsonKey(name: 'user_id')  int userId,  String content, @JsonKey(name: 'parent_id')  int? parentId, @JsonKey(name: 'root_id')  int? rootId, @JsonKey(name: 'reply_to_user_id')  int? replyToUserId, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'reply_count')  int replyCount,  CommentStatus status, @JsonKey(name: 'user_name')  String? userName, @JsonKey(name: 'user_avatar')  String? userAvatar, @JsonKey(name: 'is_liked')  bool? isLiked,  UserModel? user, @JsonKey(name: 'reply_to_user')  UserModel? replyToUser)  $default,) {final _that = this;
switch (_that) {
case _CommentModel():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.userId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId,_that.likeCount,_that.replyCount,_that.status,_that.userName,_that.userAvatar,_that.isLiked,_that.user,_that.replyToUser);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'video_id')  int videoId, @JsonKey(name: 'user_id')  int userId,  String content, @JsonKey(name: 'parent_id')  int? parentId, @JsonKey(name: 'root_id')  int? rootId, @JsonKey(name: 'reply_to_user_id')  int? replyToUserId, @JsonKey(name: 'like_count')  int likeCount, @JsonKey(name: 'reply_count')  int replyCount,  CommentStatus status, @JsonKey(name: 'user_name')  String? userName, @JsonKey(name: 'user_avatar')  String? userAvatar, @JsonKey(name: 'is_liked')  bool? isLiked,  UserModel? user, @JsonKey(name: 'reply_to_user')  UserModel? replyToUser)?  $default,) {final _that = this;
switch (_that) {
case _CommentModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.videoId,_that.userId,_that.content,_that.parentId,_that.rootId,_that.replyToUserId,_that.likeCount,_that.replyCount,_that.status,_that.userName,_that.userAvatar,_that.isLiked,_that.user,_that.replyToUser);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommentModel extends CommentModel {
  const _CommentModel({required this.id, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'video_id') required this.videoId, @JsonKey(name: 'user_id') required this.userId, required this.content, @JsonKey(name: 'parent_id') this.parentId, @JsonKey(name: 'root_id') this.rootId, @JsonKey(name: 'reply_to_user_id') this.replyToUserId, @JsonKey(name: 'like_count') required this.likeCount, @JsonKey(name: 'reply_count') required this.replyCount, required this.status, @JsonKey(name: 'user_name') this.userName, @JsonKey(name: 'user_avatar') this.userAvatar, @JsonKey(name: 'is_liked') this.isLiked, this.user, @JsonKey(name: 'reply_to_user') this.replyToUser}): super._();
  factory _CommentModel.fromJson(Map<String, dynamic> json) => _$CommentModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'video_id') final  int videoId;
@override@JsonKey(name: 'user_id') final  int userId;
@override final  String content;
@override@JsonKey(name: 'parent_id') final  int? parentId;
@override@JsonKey(name: 'root_id') final  int? rootId;
@override@JsonKey(name: 'reply_to_user_id') final  int? replyToUserId;
@override@JsonKey(name: 'like_count') final  int likeCount;
@override@JsonKey(name: 'reply_count') final  int replyCount;
@override final  CommentStatus status;
// 扩展字段（用于显示）
@override@JsonKey(name: 'user_name') final  String? userName;
@override@JsonKey(name: 'user_avatar') final  String? userAvatar;
@override@JsonKey(name: 'is_liked') final  bool? isLiked;
@override final  UserModel? user;
@override@JsonKey(name: 'reply_to_user') final  UserModel? replyToUser;

/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentModelCopyWith<_CommentModel> get copyWith => __$CommentModelCopyWithImpl<_CommentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommentModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.content, content) || other.content == content)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.rootId, rootId) || other.rootId == rootId)&&(identical(other.replyToUserId, replyToUserId) || other.replyToUserId == replyToUserId)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.replyCount, replyCount) || other.replyCount == replyCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.user, user) || other.user == user)&&(identical(other.replyToUser, replyToUser) || other.replyToUser == replyToUser));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,videoId,userId,content,parentId,rootId,replyToUserId,likeCount,replyCount,status,userName,userAvatar,isLiked,user,replyToUser);

@override
String toString() {
  return 'CommentModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, videoId: $videoId, userId: $userId, content: $content, parentId: $parentId, rootId: $rootId, replyToUserId: $replyToUserId, likeCount: $likeCount, replyCount: $replyCount, status: $status, userName: $userName, userAvatar: $userAvatar, isLiked: $isLiked, user: $user, replyToUser: $replyToUser)';
}


}

/// @nodoc
abstract mixin class _$CommentModelCopyWith<$Res> implements $CommentModelCopyWith<$Res> {
  factory _$CommentModelCopyWith(_CommentModel value, $Res Function(_CommentModel) _then) = __$CommentModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'video_id') int videoId,@JsonKey(name: 'user_id') int userId, String content,@JsonKey(name: 'parent_id') int? parentId,@JsonKey(name: 'root_id') int? rootId,@JsonKey(name: 'reply_to_user_id') int? replyToUserId,@JsonKey(name: 'like_count') int likeCount,@JsonKey(name: 'reply_count') int replyCount, CommentStatus status,@JsonKey(name: 'user_name') String? userName,@JsonKey(name: 'user_avatar') String? userAvatar,@JsonKey(name: 'is_liked') bool? isLiked, UserModel? user,@JsonKey(name: 'reply_to_user') UserModel? replyToUser
});


@override $UserModelCopyWith<$Res>? get user;@override $UserModelCopyWith<$Res>? get replyToUser;

}
/// @nodoc
class __$CommentModelCopyWithImpl<$Res>
    implements _$CommentModelCopyWith<$Res> {
  __$CommentModelCopyWithImpl(this._self, this._then);

  final _CommentModel _self;
  final $Res Function(_CommentModel) _then;

/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = null,Object? videoId = null,Object? userId = null,Object? content = null,Object? parentId = freezed,Object? rootId = freezed,Object? replyToUserId = freezed,Object? likeCount = null,Object? replyCount = null,Object? status = null,Object? userName = freezed,Object? userAvatar = freezed,Object? isLiked = freezed,Object? user = freezed,Object? replyToUser = freezed,}) {
  return _then(_CommentModel(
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
as String?,isLiked: freezed == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool?,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel?,replyToUser: freezed == replyToUser ? _self.replyToUser : replyToUser // ignore: cast_nullable_to_non_nullable
as UserModel?,
  ));
}

/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of CommentModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get replyToUser {
    if (_self.replyToUser == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.replyToUser!, (value) {
    return _then(_self.copyWith(replyToUser: value));
  });
}
}

// dart format on
