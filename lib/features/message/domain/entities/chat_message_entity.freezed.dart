// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatMessageEntity {

 int get id; int get senderId; int get receiverId; int get conversationId; ChatMessageType get type; String get content; DateTime get createdAt; bool get isMine; bool get isRead; DateTime? get readAt; String? get senderNickname; String? get senderAvatar; String? get imageUrl; String? get videoUrl; String? get audioUrl; int? get videoId; String? get videoCoverUrl; String? get videoTitle; bool get isUploading; double get uploadProgress;
/// Create a copy of ChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageEntityCopyWith<ChatMessageEntity> get copyWith => _$ChatMessageEntityCopyWithImpl<ChatMessageEntity>(this as ChatMessageEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.senderNickname, senderNickname) || other.senderNickname == senderNickname)&&(identical(other.senderAvatar, senderAvatar) || other.senderAvatar == senderAvatar)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoCoverUrl, videoCoverUrl) || other.videoCoverUrl == videoCoverUrl)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.isUploading, isUploading) || other.isUploading == isUploading)&&(identical(other.uploadProgress, uploadProgress) || other.uploadProgress == uploadProgress));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,senderId,receiverId,conversationId,type,content,createdAt,isMine,isRead,readAt,senderNickname,senderAvatar,imageUrl,videoUrl,audioUrl,videoId,videoCoverUrl,videoTitle,isUploading,uploadProgress]);

@override
String toString() {
  return 'ChatMessageEntity(id: $id, senderId: $senderId, receiverId: $receiverId, conversationId: $conversationId, type: $type, content: $content, createdAt: $createdAt, isMine: $isMine, isRead: $isRead, readAt: $readAt, senderNickname: $senderNickname, senderAvatar: $senderAvatar, imageUrl: $imageUrl, videoUrl: $videoUrl, audioUrl: $audioUrl, videoId: $videoId, videoCoverUrl: $videoCoverUrl, videoTitle: $videoTitle, isUploading: $isUploading, uploadProgress: $uploadProgress)';
}


}

/// @nodoc
abstract mixin class $ChatMessageEntityCopyWith<$Res>  {
  factory $ChatMessageEntityCopyWith(ChatMessageEntity value, $Res Function(ChatMessageEntity) _then) = _$ChatMessageEntityCopyWithImpl;
@useResult
$Res call({
 int id, int senderId, int receiverId, int conversationId, ChatMessageType type, String content, DateTime createdAt, bool isMine, bool isRead, DateTime? readAt, String? senderNickname, String? senderAvatar, String? imageUrl, String? videoUrl, String? audioUrl, int? videoId, String? videoCoverUrl, String? videoTitle, bool isUploading, double uploadProgress
});




}
/// @nodoc
class _$ChatMessageEntityCopyWithImpl<$Res>
    implements $ChatMessageEntityCopyWith<$Res> {
  _$ChatMessageEntityCopyWithImpl(this._self, this._then);

  final ChatMessageEntity _self;
  final $Res Function(ChatMessageEntity) _then;

/// Create a copy of ChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? senderId = null,Object? receiverId = null,Object? conversationId = null,Object? type = null,Object? content = null,Object? createdAt = null,Object? isMine = null,Object? isRead = null,Object? readAt = freezed,Object? senderNickname = freezed,Object? senderAvatar = freezed,Object? imageUrl = freezed,Object? videoUrl = freezed,Object? audioUrl = freezed,Object? videoId = freezed,Object? videoCoverUrl = freezed,Object? videoTitle = freezed,Object? isUploading = null,Object? uploadProgress = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,receiverId: null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as int,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ChatMessageType,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderAvatar: freezed == senderAvatar ? _self.senderAvatar : senderAvatar // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,videoId: freezed == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int?,videoCoverUrl: freezed == videoCoverUrl ? _self.videoCoverUrl : videoCoverUrl // ignore: cast_nullable_to_non_nullable
as String?,videoTitle: freezed == videoTitle ? _self.videoTitle : videoTitle // ignore: cast_nullable_to_non_nullable
as String?,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,uploadProgress: null == uploadProgress ? _self.uploadProgress : uploadProgress // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatMessageEntity].
extension ChatMessageEntityPatterns on ChatMessageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessageEntity value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int senderId,  int receiverId,  int conversationId,  ChatMessageType type,  String content,  DateTime createdAt,  bool isMine,  bool isRead,  DateTime? readAt,  String? senderNickname,  String? senderAvatar,  String? imageUrl,  String? videoUrl,  String? audioUrl,  int? videoId,  String? videoCoverUrl,  String? videoTitle,  bool isUploading,  double uploadProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessageEntity() when $default != null:
return $default(_that.id,_that.senderId,_that.receiverId,_that.conversationId,_that.type,_that.content,_that.createdAt,_that.isMine,_that.isRead,_that.readAt,_that.senderNickname,_that.senderAvatar,_that.imageUrl,_that.videoUrl,_that.audioUrl,_that.videoId,_that.videoCoverUrl,_that.videoTitle,_that.isUploading,_that.uploadProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int senderId,  int receiverId,  int conversationId,  ChatMessageType type,  String content,  DateTime createdAt,  bool isMine,  bool isRead,  DateTime? readAt,  String? senderNickname,  String? senderAvatar,  String? imageUrl,  String? videoUrl,  String? audioUrl,  int? videoId,  String? videoCoverUrl,  String? videoTitle,  bool isUploading,  double uploadProgress)  $default,) {final _that = this;
switch (_that) {
case _ChatMessageEntity():
return $default(_that.id,_that.senderId,_that.receiverId,_that.conversationId,_that.type,_that.content,_that.createdAt,_that.isMine,_that.isRead,_that.readAt,_that.senderNickname,_that.senderAvatar,_that.imageUrl,_that.videoUrl,_that.audioUrl,_that.videoId,_that.videoCoverUrl,_that.videoTitle,_that.isUploading,_that.uploadProgress);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int senderId,  int receiverId,  int conversationId,  ChatMessageType type,  String content,  DateTime createdAt,  bool isMine,  bool isRead,  DateTime? readAt,  String? senderNickname,  String? senderAvatar,  String? imageUrl,  String? videoUrl,  String? audioUrl,  int? videoId,  String? videoCoverUrl,  String? videoTitle,  bool isUploading,  double uploadProgress)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessageEntity() when $default != null:
return $default(_that.id,_that.senderId,_that.receiverId,_that.conversationId,_that.type,_that.content,_that.createdAt,_that.isMine,_that.isRead,_that.readAt,_that.senderNickname,_that.senderAvatar,_that.imageUrl,_that.videoUrl,_that.audioUrl,_that.videoId,_that.videoCoverUrl,_that.videoTitle,_that.isUploading,_that.uploadProgress);case _:
  return null;

}
}

}

/// @nodoc


class _ChatMessageEntity implements ChatMessageEntity {
  const _ChatMessageEntity({required this.id, required this.senderId, required this.receiverId, required this.conversationId, required this.type, required this.content, required this.createdAt, required this.isMine, required this.isRead, this.readAt, this.senderNickname, this.senderAvatar, this.imageUrl, this.videoUrl, this.audioUrl, this.videoId, this.videoCoverUrl, this.videoTitle, this.isUploading = false, this.uploadProgress = 0.0});
  

@override final  int id;
@override final  int senderId;
@override final  int receiverId;
@override final  int conversationId;
@override final  ChatMessageType type;
@override final  String content;
@override final  DateTime createdAt;
@override final  bool isMine;
@override final  bool isRead;
@override final  DateTime? readAt;
@override final  String? senderNickname;
@override final  String? senderAvatar;
@override final  String? imageUrl;
@override final  String? videoUrl;
@override final  String? audioUrl;
@override final  int? videoId;
@override final  String? videoCoverUrl;
@override final  String? videoTitle;
@override@JsonKey() final  bool isUploading;
@override@JsonKey() final  double uploadProgress;

/// Create a copy of ChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageEntityCopyWith<_ChatMessageEntity> get copyWith => __$ChatMessageEntityCopyWithImpl<_ChatMessageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.content, content) || other.content == content)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.senderNickname, senderNickname) || other.senderNickname == senderNickname)&&(identical(other.senderAvatar, senderAvatar) || other.senderAvatar == senderAvatar)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.videoCoverUrl, videoCoverUrl) || other.videoCoverUrl == videoCoverUrl)&&(identical(other.videoTitle, videoTitle) || other.videoTitle == videoTitle)&&(identical(other.isUploading, isUploading) || other.isUploading == isUploading)&&(identical(other.uploadProgress, uploadProgress) || other.uploadProgress == uploadProgress));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,senderId,receiverId,conversationId,type,content,createdAt,isMine,isRead,readAt,senderNickname,senderAvatar,imageUrl,videoUrl,audioUrl,videoId,videoCoverUrl,videoTitle,isUploading,uploadProgress]);

@override
String toString() {
  return 'ChatMessageEntity(id: $id, senderId: $senderId, receiverId: $receiverId, conversationId: $conversationId, type: $type, content: $content, createdAt: $createdAt, isMine: $isMine, isRead: $isRead, readAt: $readAt, senderNickname: $senderNickname, senderAvatar: $senderAvatar, imageUrl: $imageUrl, videoUrl: $videoUrl, audioUrl: $audioUrl, videoId: $videoId, videoCoverUrl: $videoCoverUrl, videoTitle: $videoTitle, isUploading: $isUploading, uploadProgress: $uploadProgress)';
}


}

/// @nodoc
abstract mixin class _$ChatMessageEntityCopyWith<$Res> implements $ChatMessageEntityCopyWith<$Res> {
  factory _$ChatMessageEntityCopyWith(_ChatMessageEntity value, $Res Function(_ChatMessageEntity) _then) = __$ChatMessageEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int senderId, int receiverId, int conversationId, ChatMessageType type, String content, DateTime createdAt, bool isMine, bool isRead, DateTime? readAt, String? senderNickname, String? senderAvatar, String? imageUrl, String? videoUrl, String? audioUrl, int? videoId, String? videoCoverUrl, String? videoTitle, bool isUploading, double uploadProgress
});




}
/// @nodoc
class __$ChatMessageEntityCopyWithImpl<$Res>
    implements _$ChatMessageEntityCopyWith<$Res> {
  __$ChatMessageEntityCopyWithImpl(this._self, this._then);

  final _ChatMessageEntity _self;
  final $Res Function(_ChatMessageEntity) _then;

/// Create a copy of ChatMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? senderId = null,Object? receiverId = null,Object? conversationId = null,Object? type = null,Object? content = null,Object? createdAt = null,Object? isMine = null,Object? isRead = null,Object? readAt = freezed,Object? senderNickname = freezed,Object? senderAvatar = freezed,Object? imageUrl = freezed,Object? videoUrl = freezed,Object? audioUrl = freezed,Object? videoId = freezed,Object? videoCoverUrl = freezed,Object? videoTitle = freezed,Object? isUploading = null,Object? uploadProgress = null,}) {
  return _then(_ChatMessageEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,receiverId: null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as int,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ChatMessageType,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,senderNickname: freezed == senderNickname ? _self.senderNickname : senderNickname // ignore: cast_nullable_to_non_nullable
as String?,senderAvatar: freezed == senderAvatar ? _self.senderAvatar : senderAvatar // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,videoId: freezed == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int?,videoCoverUrl: freezed == videoCoverUrl ? _self.videoCoverUrl : videoCoverUrl // ignore: cast_nullable_to_non_nullable
as String?,videoTitle: freezed == videoTitle ? _self.videoTitle : videoTitle // ignore: cast_nullable_to_non_nullable
as String?,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,uploadProgress: null == uploadProgress ? _self.uploadProgress : uploadProgress // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
