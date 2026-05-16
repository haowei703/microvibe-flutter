// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationModel {

 int get id; int get type; UserModel? get sender; VideoModel? get video; String? get content;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'is_read') bool get isRead;@JsonKey(name: 'video_id') int? get videoId;@JsonKey(name: 'video_cover_url') String? get videoCoverUrl;@JsonKey(name: 'video_title') String? get videoTitle;@JsonKey(name: 'comment_id') int? get commentId;@JsonKey(name: 'comment_content') String? get commentContent;@JsonKey(name: 'user_tag') String? get userTag;
/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationModelCopyWith<NotificationModel> get copyWith => _$NotificationModelCopyWithImpl<NotificationModel>(this as NotificationModel, _$identity);

  /// Serializes this NotificationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.video, video) || other.video == video)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoCoverUrl, videoCoverUrl) || other.videoCoverUrl == videoCoverUrl)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.commentContent, commentContent) || other.commentContent == commentContent)&&(identical(other.userTag, userTag) || other.userTag == userTag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,sender,video,content,createdAt,isRead,videoId,videoCoverUrl,videoTitle,commentId,commentContent,userTag);

@override
String toString() {
  return 'NotificationModel(id: $id, type: $type, sender: $sender, video: $video, content: $content, createdAt: $createdAt, isRead: $isRead, videoId: $videoId, videoCoverUrl: $videoCoverUrl, videoTitle: $videoTitle, commentId: $commentId, commentContent: $commentContent, userTag: $userTag)';
}


}

/// @nodoc
abstract mixin class $NotificationModelCopyWith<$Res>  {
  factory $NotificationModelCopyWith(NotificationModel value, $Res Function(NotificationModel) _then) = _$NotificationModelCopyWithImpl;
@useResult
$Res call({
 int id, int type, UserModel? sender, VideoModel? video, String? content,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'video_id') int? videoId,@JsonKey(name: 'video_cover_url') String? videoCoverUrl,@JsonKey(name: 'video_title') String? videoTitle,@JsonKey(name: 'comment_id') int? commentId,@JsonKey(name: 'comment_content') String? commentContent,@JsonKey(name: 'user_tag') String? userTag
});


$UserModelCopyWith<$Res>? get sender;$VideoModelCopyWith<$Res>? get video;

}
/// @nodoc
class _$NotificationModelCopyWithImpl<$Res>
    implements $NotificationModelCopyWith<$Res> {
  _$NotificationModelCopyWithImpl(this._self, this._then);

  final NotificationModel _self;
  final $Res Function(NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? sender = freezed,Object? video = freezed,Object? content = freezed,Object? createdAt = null,Object? isRead = null,Object? videoId = freezed,Object? videoCoverUrl = freezed,Object? videoTitle = freezed,Object? commentId = freezed,Object? commentContent = freezed,Object? userTag = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as UserModel?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoModel?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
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
/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get sender {
    if (_self.sender == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.sender!, (value) {
    return _then(_self.copyWith(sender: value));
  });
}/// Create a copy of NotificationModel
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


/// Adds pattern-matching-related methods to [NotificationModel].
extension NotificationModelPatterns on NotificationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationModel value)  $default,){
final _that = this;
switch (_that) {
case _NotificationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationModel value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int type,  UserModel? sender,  VideoModel? video,  String? content, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'video_id')  int? videoId, @JsonKey(name: 'video_cover_url')  String? videoCoverUrl, @JsonKey(name: 'video_title')  String? videoTitle, @JsonKey(name: 'comment_id')  int? commentId, @JsonKey(name: 'comment_content')  String? commentContent, @JsonKey(name: 'user_tag')  String? userTag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int type,  UserModel? sender,  VideoModel? video,  String? content, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'video_id')  int? videoId, @JsonKey(name: 'video_cover_url')  String? videoCoverUrl, @JsonKey(name: 'video_title')  String? videoTitle, @JsonKey(name: 'comment_id')  int? commentId, @JsonKey(name: 'comment_content')  String? commentContent, @JsonKey(name: 'user_tag')  String? userTag)  $default,) {final _that = this;
switch (_that) {
case _NotificationModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int type,  UserModel? sender,  VideoModel? video,  String? content, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'video_id')  int? videoId, @JsonKey(name: 'video_cover_url')  String? videoCoverUrl, @JsonKey(name: 'video_title')  String? videoTitle, @JsonKey(name: 'comment_id')  int? commentId, @JsonKey(name: 'comment_content')  String? commentContent, @JsonKey(name: 'user_tag')  String? userTag)?  $default,) {final _that = this;
switch (_that) {
case _NotificationModel() when $default != null:
return $default(_that.id,_that.type,_that.sender,_that.video,_that.content,_that.createdAt,_that.isRead,_that.videoId,_that.videoCoverUrl,_that.videoTitle,_that.commentId,_that.commentContent,_that.userTag);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationModel extends NotificationModel {
  const _NotificationModel({required this.id, required this.type, this.sender, this.video, this.content, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'is_read') this.isRead = false, @JsonKey(name: 'video_id') this.videoId, @JsonKey(name: 'video_cover_url') this.videoCoverUrl, @JsonKey(name: 'video_title') this.videoTitle, @JsonKey(name: 'comment_id') this.commentId, @JsonKey(name: 'comment_content') this.commentContent, @JsonKey(name: 'user_tag') this.userTag}): super._();
  factory _NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);

@override final  int id;
@override final  int type;
@override final  UserModel? sender;
@override final  VideoModel? video;
@override final  String? content;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'is_read') final  bool isRead;
@override@JsonKey(name: 'video_id') final  int? videoId;
@override@JsonKey(name: 'video_cover_url') final  String? videoCoverUrl;
@override@JsonKey(name: 'video_title') final  String? videoTitle;
@override@JsonKey(name: 'comment_id') final  int? commentId;
@override@JsonKey(name: 'comment_content') final  String? commentContent;
@override@JsonKey(name: 'user_tag') final  String? userTag;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationModelCopyWith<_NotificationModel> get copyWith => __$NotificationModelCopyWithImpl<_NotificationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.video, video) || other.video == video)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoCoverUrl, videoCoverUrl) || other.videoCoverUrl == videoCoverUrl)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.commentContent, commentContent) || other.commentContent == commentContent)&&(identical(other.userTag, userTag) || other.userTag == userTag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,sender,video,content,createdAt,isRead,videoId,videoCoverUrl,videoTitle,commentId,commentContent,userTag);

@override
String toString() {
  return 'NotificationModel(id: $id, type: $type, sender: $sender, video: $video, content: $content, createdAt: $createdAt, isRead: $isRead, videoId: $videoId, videoCoverUrl: $videoCoverUrl, videoTitle: $videoTitle, commentId: $commentId, commentContent: $commentContent, userTag: $userTag)';
}


}

/// @nodoc
abstract mixin class _$NotificationModelCopyWith<$Res> implements $NotificationModelCopyWith<$Res> {
  factory _$NotificationModelCopyWith(_NotificationModel value, $Res Function(_NotificationModel) _then) = __$NotificationModelCopyWithImpl;
@override @useResult
$Res call({
 int id, int type, UserModel? sender, VideoModel? video, String? content,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'video_id') int? videoId,@JsonKey(name: 'video_cover_url') String? videoCoverUrl,@JsonKey(name: 'video_title') String? videoTitle,@JsonKey(name: 'comment_id') int? commentId,@JsonKey(name: 'comment_content') String? commentContent,@JsonKey(name: 'user_tag') String? userTag
});


@override $UserModelCopyWith<$Res>? get sender;@override $VideoModelCopyWith<$Res>? get video;

}
/// @nodoc
class __$NotificationModelCopyWithImpl<$Res>
    implements _$NotificationModelCopyWith<$Res> {
  __$NotificationModelCopyWithImpl(this._self, this._then);

  final _NotificationModel _self;
  final $Res Function(_NotificationModel) _then;

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? sender = freezed,Object? video = freezed,Object? content = freezed,Object? createdAt = null,Object? isRead = null,Object? videoId = freezed,Object? videoCoverUrl = freezed,Object? videoTitle = freezed,Object? commentId = freezed,Object? commentContent = freezed,Object? userTag = freezed,}) {
  return _then(_NotificationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as UserModel?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoModel?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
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

/// Create a copy of NotificationModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get sender {
    if (_self.sender == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.sender!, (value) {
    return _then(_self.copyWith(sender: value));
  });
}/// Create a copy of NotificationModel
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
