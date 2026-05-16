// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageVideoInfo {

@JsonKey(name: 'cover_url') String? get coverUrl; String? get title;
/// Create a copy of MessageVideoInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageVideoInfoCopyWith<MessageVideoInfo> get copyWith => _$MessageVideoInfoCopyWithImpl<MessageVideoInfo>(this as MessageVideoInfo, _$identity);

  /// Serializes this MessageVideoInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageVideoInfo&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coverUrl,title);

@override
String toString() {
  return 'MessageVideoInfo(coverUrl: $coverUrl, title: $title)';
}


}

/// @nodoc
abstract mixin class $MessageVideoInfoCopyWith<$Res>  {
  factory $MessageVideoInfoCopyWith(MessageVideoInfo value, $Res Function(MessageVideoInfo) _then) = _$MessageVideoInfoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'cover_url') String? coverUrl, String? title
});




}
/// @nodoc
class _$MessageVideoInfoCopyWithImpl<$Res>
    implements $MessageVideoInfoCopyWith<$Res> {
  _$MessageVideoInfoCopyWithImpl(this._self, this._then);

  final MessageVideoInfo _self;
  final $Res Function(MessageVideoInfo) _then;

/// Create a copy of MessageVideoInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coverUrl = freezed,Object? title = freezed,}) {
  return _then(_self.copyWith(
coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageVideoInfo].
extension MessageVideoInfoPatterns on MessageVideoInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageVideoInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageVideoInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageVideoInfo value)  $default,){
final _that = this;
switch (_that) {
case _MessageVideoInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageVideoInfo value)?  $default,){
final _that = this;
switch (_that) {
case _MessageVideoInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'cover_url')  String? coverUrl,  String? title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageVideoInfo() when $default != null:
return $default(_that.coverUrl,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'cover_url')  String? coverUrl,  String? title)  $default,) {final _that = this;
switch (_that) {
case _MessageVideoInfo():
return $default(_that.coverUrl,_that.title);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'cover_url')  String? coverUrl,  String? title)?  $default,) {final _that = this;
switch (_that) {
case _MessageVideoInfo() when $default != null:
return $default(_that.coverUrl,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageVideoInfo implements MessageVideoInfo {
  const _MessageVideoInfo({@JsonKey(name: 'cover_url') this.coverUrl, this.title});
  factory _MessageVideoInfo.fromJson(Map<String, dynamic> json) => _$MessageVideoInfoFromJson(json);

@override@JsonKey(name: 'cover_url') final  String? coverUrl;
@override final  String? title;

/// Create a copy of MessageVideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageVideoInfoCopyWith<_MessageVideoInfo> get copyWith => __$MessageVideoInfoCopyWithImpl<_MessageVideoInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageVideoInfoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageVideoInfo&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coverUrl,title);

@override
String toString() {
  return 'MessageVideoInfo(coverUrl: $coverUrl, title: $title)';
}


}

/// @nodoc
abstract mixin class _$MessageVideoInfoCopyWith<$Res> implements $MessageVideoInfoCopyWith<$Res> {
  factory _$MessageVideoInfoCopyWith(_MessageVideoInfo value, $Res Function(_MessageVideoInfo) _then) = __$MessageVideoInfoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'cover_url') String? coverUrl, String? title
});




}
/// @nodoc
class __$MessageVideoInfoCopyWithImpl<$Res>
    implements _$MessageVideoInfoCopyWith<$Res> {
  __$MessageVideoInfoCopyWithImpl(this._self, this._then);

  final _MessageVideoInfo _self;
  final $Res Function(_MessageVideoInfo) _then;

/// Create a copy of MessageVideoInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coverUrl = freezed,Object? title = freezed,}) {
  return _then(_MessageVideoInfo(
coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChatMessageModel {

 int get id;@JsonKey(name: 'sender_id') int get senderId;@JsonKey(name: 'receiver_id') int get receiverId;@JsonKey(name: 'conversation_id') int get conversationId; int get type; String get content;@JsonKey(name: 'is_mine') bool get isMine;@JsonKey(name: 'is_read') bool get isRead;@JsonKey(name: 'read_at') DateTime? get readAt;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;@JsonKey(name: 'media_url') String? get mediaUrl;@JsonKey(name: 'video_id') int? get videoId; UserModel? get sender; UserModel? get receiver; MessageVideoInfo? get video;
/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageModelCopyWith<ChatMessageModel> get copyWith => _$ChatMessageModelCopyWithImpl<ChatMessageModel>(this as ChatMessageModel, _$identity);

  /// Serializes this ChatMessageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.content, content) || other.content == content)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.receiver, receiver) || other.receiver == receiver)&&(identical(other.video, video) || other.video == video));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,senderId,receiverId,conversationId,type,content,isMine,isRead,readAt,createdAt,updatedAt,mediaUrl,videoId,sender,receiver,video);

@override
String toString() {
  return 'ChatMessageModel(id: $id, senderId: $senderId, receiverId: $receiverId, conversationId: $conversationId, type: $type, content: $content, isMine: $isMine, isRead: $isRead, readAt: $readAt, createdAt: $createdAt, updatedAt: $updatedAt, mediaUrl: $mediaUrl, videoId: $videoId, sender: $sender, receiver: $receiver, video: $video)';
}


}

/// @nodoc
abstract mixin class $ChatMessageModelCopyWith<$Res>  {
  factory $ChatMessageModelCopyWith(ChatMessageModel value, $Res Function(ChatMessageModel) _then) = _$ChatMessageModelCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'sender_id') int senderId,@JsonKey(name: 'receiver_id') int receiverId,@JsonKey(name: 'conversation_id') int conversationId, int type, String content,@JsonKey(name: 'is_mine') bool isMine,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'read_at') DateTime? readAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'video_id') int? videoId, UserModel? sender, UserModel? receiver, MessageVideoInfo? video
});


$UserModelCopyWith<$Res>? get sender;$UserModelCopyWith<$Res>? get receiver;$MessageVideoInfoCopyWith<$Res>? get video;

}
/// @nodoc
class _$ChatMessageModelCopyWithImpl<$Res>
    implements $ChatMessageModelCopyWith<$Res> {
  _$ChatMessageModelCopyWithImpl(this._self, this._then);

  final ChatMessageModel _self;
  final $Res Function(ChatMessageModel) _then;

/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? senderId = null,Object? receiverId = null,Object? conversationId = null,Object? type = null,Object? content = null,Object? isMine = null,Object? isRead = null,Object? readAt = freezed,Object? createdAt = null,Object? updatedAt = freezed,Object? mediaUrl = freezed,Object? videoId = freezed,Object? sender = freezed,Object? receiver = freezed,Object? video = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,receiverId: null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as int,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,videoId: freezed == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int?,sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as UserModel?,receiver: freezed == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as UserModel?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as MessageVideoInfo?,
  ));
}
/// Create a copy of ChatMessageModel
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
}/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get receiver {
    if (_self.receiver == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.receiver!, (value) {
    return _then(_self.copyWith(receiver: value));
  });
}/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageVideoInfoCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $MessageVideoInfoCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatMessageModel].
extension ChatMessageModelPatterns on ChatMessageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessageModel value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessageModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'sender_id')  int senderId, @JsonKey(name: 'receiver_id')  int receiverId, @JsonKey(name: 'conversation_id')  int conversationId,  int type,  String content, @JsonKey(name: 'is_mine')  bool isMine, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'read_at')  DateTime? readAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'video_id')  int? videoId,  UserModel? sender,  UserModel? receiver,  MessageVideoInfo? video)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessageModel() when $default != null:
return $default(_that.id,_that.senderId,_that.receiverId,_that.conversationId,_that.type,_that.content,_that.isMine,_that.isRead,_that.readAt,_that.createdAt,_that.updatedAt,_that.mediaUrl,_that.videoId,_that.sender,_that.receiver,_that.video);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'sender_id')  int senderId, @JsonKey(name: 'receiver_id')  int receiverId, @JsonKey(name: 'conversation_id')  int conversationId,  int type,  String content, @JsonKey(name: 'is_mine')  bool isMine, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'read_at')  DateTime? readAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'video_id')  int? videoId,  UserModel? sender,  UserModel? receiver,  MessageVideoInfo? video)  $default,) {final _that = this;
switch (_that) {
case _ChatMessageModel():
return $default(_that.id,_that.senderId,_that.receiverId,_that.conversationId,_that.type,_that.content,_that.isMine,_that.isRead,_that.readAt,_that.createdAt,_that.updatedAt,_that.mediaUrl,_that.videoId,_that.sender,_that.receiver,_that.video);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'sender_id')  int senderId, @JsonKey(name: 'receiver_id')  int receiverId, @JsonKey(name: 'conversation_id')  int conversationId,  int type,  String content, @JsonKey(name: 'is_mine')  bool isMine, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'read_at')  DateTime? readAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'video_id')  int? videoId,  UserModel? sender,  UserModel? receiver,  MessageVideoInfo? video)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessageModel() when $default != null:
return $default(_that.id,_that.senderId,_that.receiverId,_that.conversationId,_that.type,_that.content,_that.isMine,_that.isRead,_that.readAt,_that.createdAt,_that.updatedAt,_that.mediaUrl,_that.videoId,_that.sender,_that.receiver,_that.video);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatMessageModel extends ChatMessageModel {
  const _ChatMessageModel({required this.id, @JsonKey(name: 'sender_id') required this.senderId, @JsonKey(name: 'receiver_id') required this.receiverId, @JsonKey(name: 'conversation_id') required this.conversationId, this.type = 1, this.content = '', @JsonKey(name: 'is_mine') this.isMine = false, @JsonKey(name: 'is_read') this.isRead = false, @JsonKey(name: 'read_at') this.readAt, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'media_url') this.mediaUrl, @JsonKey(name: 'video_id') this.videoId, this.sender, this.receiver, this.video}): super._();
  factory _ChatMessageModel.fromJson(Map<String, dynamic> json) => _$ChatMessageModelFromJson(json);

@override final  int id;
@override@JsonKey(name: 'sender_id') final  int senderId;
@override@JsonKey(name: 'receiver_id') final  int receiverId;
@override@JsonKey(name: 'conversation_id') final  int conversationId;
@override@JsonKey() final  int type;
@override@JsonKey() final  String content;
@override@JsonKey(name: 'is_mine') final  bool isMine;
@override@JsonKey(name: 'is_read') final  bool isRead;
@override@JsonKey(name: 'read_at') final  DateTime? readAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;
@override@JsonKey(name: 'media_url') final  String? mediaUrl;
@override@JsonKey(name: 'video_id') final  int? videoId;
@override final  UserModel? sender;
@override final  UserModel? receiver;
@override final  MessageVideoInfo? video;

/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageModelCopyWith<_ChatMessageModel> get copyWith => __$ChatMessageModelCopyWithImpl<_ChatMessageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatMessageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.senderId, senderId) || other.senderId == senderId)&&(identical(other.receiverId, receiverId) || other.receiverId == receiverId)&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.type, type) || other.type == type)&&(identical(other.content, content) || other.content == content)&&(identical(other.isMine, isMine) || other.isMine == isMine)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.sender, sender) || other.sender == sender)&&(identical(other.receiver, receiver) || other.receiver == receiver)&&(identical(other.video, video) || other.video == video));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,senderId,receiverId,conversationId,type,content,isMine,isRead,readAt,createdAt,updatedAt,mediaUrl,videoId,sender,receiver,video);

@override
String toString() {
  return 'ChatMessageModel(id: $id, senderId: $senderId, receiverId: $receiverId, conversationId: $conversationId, type: $type, content: $content, isMine: $isMine, isRead: $isRead, readAt: $readAt, createdAt: $createdAt, updatedAt: $updatedAt, mediaUrl: $mediaUrl, videoId: $videoId, sender: $sender, receiver: $receiver, video: $video)';
}


}

/// @nodoc
abstract mixin class _$ChatMessageModelCopyWith<$Res> implements $ChatMessageModelCopyWith<$Res> {
  factory _$ChatMessageModelCopyWith(_ChatMessageModel value, $Res Function(_ChatMessageModel) _then) = __$ChatMessageModelCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'sender_id') int senderId,@JsonKey(name: 'receiver_id') int receiverId,@JsonKey(name: 'conversation_id') int conversationId, int type, String content,@JsonKey(name: 'is_mine') bool isMine,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'read_at') DateTime? readAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'video_id') int? videoId, UserModel? sender, UserModel? receiver, MessageVideoInfo? video
});


@override $UserModelCopyWith<$Res>? get sender;@override $UserModelCopyWith<$Res>? get receiver;@override $MessageVideoInfoCopyWith<$Res>? get video;

}
/// @nodoc
class __$ChatMessageModelCopyWithImpl<$Res>
    implements _$ChatMessageModelCopyWith<$Res> {
  __$ChatMessageModelCopyWithImpl(this._self, this._then);

  final _ChatMessageModel _self;
  final $Res Function(_ChatMessageModel) _then;

/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? senderId = null,Object? receiverId = null,Object? conversationId = null,Object? type = null,Object? content = null,Object? isMine = null,Object? isRead = null,Object? readAt = freezed,Object? createdAt = null,Object? updatedAt = freezed,Object? mediaUrl = freezed,Object? videoId = freezed,Object? sender = freezed,Object? receiver = freezed,Object? video = freezed,}) {
  return _then(_ChatMessageModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,senderId: null == senderId ? _self.senderId : senderId // ignore: cast_nullable_to_non_nullable
as int,receiverId: null == receiverId ? _self.receiverId : receiverId // ignore: cast_nullable_to_non_nullable
as int,conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,isMine: null == isMine ? _self.isMine : isMine // ignore: cast_nullable_to_non_nullable
as bool,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,videoId: freezed == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int?,sender: freezed == sender ? _self.sender : sender // ignore: cast_nullable_to_non_nullable
as UserModel?,receiver: freezed == receiver ? _self.receiver : receiver // ignore: cast_nullable_to_non_nullable
as UserModel?,video: freezed == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as MessageVideoInfo?,
  ));
}

/// Create a copy of ChatMessageModel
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
}/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res>? get receiver {
    if (_self.receiver == null) {
    return null;
  }

  return $UserModelCopyWith<$Res>(_self.receiver!, (value) {
    return _then(_self.copyWith(receiver: value));
  });
}/// Create a copy of ChatMessageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageVideoInfoCopyWith<$Res>? get video {
    if (_self.video == null) {
    return null;
  }

  return $MessageVideoInfoCopyWith<$Res>(_self.video!, (value) {
    return _then(_self.copyWith(video: value));
  });
}
}

// dart format on
