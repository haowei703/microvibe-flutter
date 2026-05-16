// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationEntity {

 int get id; NotificationType get type; UserEntity get sender; VideoEntity? get video; String? get content; DateTime get createdAt; bool get isRead; int? get videoId; String? get videoCoverUrl; String? get videoTitle; int? get commentId; String? get commentContent; String? get userTag;
/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationEntityCopyWith<NotificationEntity> get copyWith => _$NotificationEntityCopyWithImpl<NotificationEntity>(this as NotificationEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.video, video) || other.video == video)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoCoverUrl, videoCoverUrl) || other.videoCoverUrl == videoCoverUrl)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.commentContent, commentContent) || other.commentContent == commentContent)&&(identical(other.userTag, userTag) || other.userTag == userTag));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,sender,video,content,createdAt,isRead,videoId,videoCoverUrl,videoTitle,commentId,commentContent,userTag);

@override
String toString() {
  return 'NotificationEntity(id: $id, type: $type, sender: $sender, video: $video, content: $content, createdAt: $createdAt, isRead: $isRead, videoId: $videoId, videoCoverUrl: $videoCoverUrl, videoTitle: $videoTitle, commentId: $commentId, commentContent: $commentContent, userTag: $userTag)';
}


}

/// @nodoc
abstract mixin class $NotificationEntityCopyWith<$Res>  {
  factory $NotificationEntityCopyWith(NotificationEntity value, $Res Function(NotificationEntity) _then) = _$NotificationEntityCopyWithImpl;
@useResult
$Res call({
 int id, NotificationType type, UserEntity sender, VideoEntity? video, String? content, DateTime createdAt, bool isRead, int? videoId, String? videoCoverUrl, String? videoTitle, int? commentId, String? commentContent, String? userTag
});


$UserEntityCopyWith<$Res> get sender;$VideoEntityCopyWith<$Res>? get video;

}
/// @nodoc
class _$NotificationEntityCopyWithImpl<$Res>
    implements $NotificationEntityCopyWith<$Res> {
  _$NotificationEntityCopyWithImpl(this._self, this._then);

  final NotificationEntity _self;
  final $Res Function(NotificationEntity) _then;

/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? sender = null,Object? video = freezed,Object? content = freezed,Object? createdAt = null,Object? isRead = null,Object? videoId = freezed,Object? videoCoverUrl = freezed,Object? videoTitle = freezed,Object? commentId = freezed,Object? commentContent = freezed,Object? userTag = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as UserEntity,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoEntity?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,videoId: freezed == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int?,videoCoverUrl: freezed == videoCoverUrl ? _self.videoCoverUrl : videoCoverUrl // ignore: cast_nullable_to_non_nullable
as String?,videoTitle: freezed == videoTitle ? _self.videoTitle : videoTitle // ignore: cast_nullable_to_non_nullable
as String?,commentId: freezed == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as int?,commentContent: freezed == commentContent ? _self.commentContent : commentContent // ignore: cast_nullable_to_non_nullable
as String?,userTag: freezed == userTag ? _self.userTag : userTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get sender {
  
  return $UserEntityCopyWith<$Res>(_self.sender, (value) {
    return _then(_self.copyWith(sender: value));
  });
}/// Create a copy of NotificationEntity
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


/// Adds pattern-matching-related methods to [NotificationEntity].
extension NotificationEntityPatterns on NotificationEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationEntity value)  $default,){
final _that = this;
switch (_that) {
case _NotificationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationEntity value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  NotificationType type,  UserEntity sender,  VideoEntity? video,  String? content,  DateTime createdAt,  bool isRead,  int? videoId,  String? videoCoverUrl,  String? videoTitle,  int? commentId,  String? commentContent,  String? userTag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
return $default(_that.id,_that.type,_that.sender,_that.video,_that.content,_that.createdAt,_that.isRead,_that.videoId,_that.videoCoverUrl,_that.videoTitle,_that.commentId,_that.commentContent,_that.userTag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  NotificationType type,  UserEntity sender,  VideoEntity? video,  String? content,  DateTime createdAt,  bool isRead,  int? videoId,  String? videoCoverUrl,  String? videoTitle,  int? commentId,  String? commentContent,  String? userTag)  $default,) {final _that = this;
switch (_that) {
case _NotificationEntity():
return $default(_that.id,_that.type,_that.sender,_that.video,_that.content,_that.createdAt,_that.isRead,_that.videoId,_that.videoCoverUrl,_that.videoTitle,_that.commentId,_that.commentContent,_that.userTag);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  NotificationType type,  UserEntity sender,  VideoEntity? video,  String? content,  DateTime createdAt,  bool isRead,  int? videoId,  String? videoCoverUrl,  String? videoTitle,  int? commentId,  String? commentContent,  String? userTag)?  $default,) {final _that = this;
switch (_that) {
case _NotificationEntity() when $default != null:
return $default(_that.id,_that.type,_that.sender,_that.video,_that.content,_that.createdAt,_that.isRead,_that.videoId,_that.videoCoverUrl,_that.videoTitle,_that.commentId,_that.commentContent,_that.userTag);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationEntity implements NotificationEntity {
  const _NotificationEntity({required this.id, required this.type, required this.sender, this.video, this.content, required this.createdAt, this.isRead = false, this.videoId, this.videoCoverUrl, this.videoTitle, this.commentId, this.commentContent, this.userTag});
  

@override final  int id;
@override final  NotificationType type;
@override final  UserEntity sender;
@override final  VideoEntity? video;
@override final  String? content;
@override final  DateTime createdAt;
@override@JsonKey() final  bool isRead;
@override final  int? videoId;
@override final  String? videoCoverUrl;
@override final  String? videoTitle;
@override final  int? commentId;
@override final  String? commentContent;
@override final  String? userTag;

/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationEntityCopyWith<_NotificationEntity> get copyWith => __$NotificationEntityCopyWithImpl<_NotificationEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.video, video) || other.video == video)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoCoverUrl, videoCoverUrl) || other.videoCoverUrl == videoCoverUrl)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.commentContent, commentContent) || other.commentContent == commentContent)&&(identical(other.userTag, userTag) || other.userTag == userTag));
}


@override
int get hashCode => Object.hash(runtimeType,id,type,sender,video,content,createdAt,isRead,videoId,videoCoverUrl,videoTitle,commentId,commentContent,userTag);

@override
String toString() {
  return 'NotificationEntity(id: $id, type: $type, sender: $sender, video: $video, content: $content, createdAt: $createdAt, isRead: $isRead, videoId: $videoId, videoCoverUrl: $videoCoverUrl, videoTitle: $videoTitle, commentId: $commentId, commentContent: $commentContent, userTag: $userTag)';
}


}

/// @nodoc
abstract mixin class _$NotificationEntityCopyWith<$Res> implements $NotificationEntityCopyWith<$Res> {
  factory _$NotificationEntityCopyWith(_NotificationEntity value, $Res Function(_NotificationEntity) _then) = __$NotificationEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, NotificationType type, UserEntity sender, VideoEntity? video, String? content, DateTime createdAt, bool isRead, int? videoId, String? videoCoverUrl, String? videoTitle, int? commentId, String? commentContent, String? userTag
});


@override $UserEntityCopyWith<$Res> get sender;@override $VideoEntityCopyWith<$Res>? get video;

}
/// @nodoc
class __$NotificationEntityCopyWithImpl<$Res>
    implements _$NotificationEntityCopyWith<$Res> {
  __$NotificationEntityCopyWithImpl(this._self, this._then);

  final _NotificationEntity _self;
  final $Res Function(_NotificationEntity) _then;

/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? sender = null,Object? video = freezed,Object? content = freezed,Object? createdAt = null,Object? isRead = null,Object? videoId = freezed,Object? videoCoverUrl = freezed,Object? videoTitle = freezed,Object? commentId = freezed,Object? commentContent = freezed,Object? userTag = freezed,}) {
  return _then(_NotificationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NotificationType,sender: null == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as UserEntity,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoEntity?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,videoId: freezed == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int?,videoCoverUrl: freezed == videoCoverUrl ? _self.videoCoverUrl : videoCoverUrl // ignore: cast_nullable_to_non_nullable
as String?,videoTitle: freezed == videoTitle ? _self.videoTitle : videoTitle // ignore: cast_nullable_to_non_nullable
as String?,commentId: freezed == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as int?,commentContent: freezed == commentContent ? _self.commentContent : commentContent // ignore: cast_nullable_to_non_nullable
as String?,userTag: freezed == userTag ? _self.userTag : userTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of NotificationEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get sender {
  
  return $UserEntityCopyWith<$Res>(_self.sender, (value) {
    return _then(_self.copyWith(sender: value));
  });
}/// Create a copy of NotificationEntity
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
