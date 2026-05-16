// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ChatEvent()';
}


}

/// @nodoc
class $ChatEventCopyWith<$Res>  {
$ChatEventCopyWith(ChatEvent _, $Res Function(ChatEvent) __);
}


/// Adds pattern-matching-related methods to [ChatEvent].
extension ChatEventPatterns on ChatEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadMessages value)?  loadMessages,TResult Function( SendMessage value)?  sendMessage,TResult Function( ReceiveMessage value)?  receiveMessage,TResult Function( DeleteMessage value)?  deleteMessage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadMessages() when loadMessages != null:
return loadMessages(_that);case SendMessage() when sendMessage != null:
return sendMessage(_that);case ReceiveMessage() when receiveMessage != null:
return receiveMessage(_that);case DeleteMessage() when deleteMessage != null:
return deleteMessage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadMessages value)  loadMessages,required TResult Function( SendMessage value)  sendMessage,required TResult Function( ReceiveMessage value)  receiveMessage,required TResult Function( DeleteMessage value)  deleteMessage,}){
final _that = this;
switch (_that) {
case LoadMessages():
return loadMessages(_that);case SendMessage():
return sendMessage(_that);case ReceiveMessage():
return receiveMessage(_that);case DeleteMessage():
return deleteMessage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadMessages value)?  loadMessages,TResult? Function( SendMessage value)?  sendMessage,TResult? Function( ReceiveMessage value)?  receiveMessage,TResult? Function( DeleteMessage value)?  deleteMessage,}){
final _that = this;
switch (_that) {
case LoadMessages() when loadMessages != null:
return loadMessages(_that);case SendMessage() when sendMessage != null:
return sendMessage(_that);case ReceiveMessage() when receiveMessage != null:
return receiveMessage(_that);case DeleteMessage() when deleteMessage != null:
return deleteMessage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int? conversationId,  int? targetUserId,  String? username,  String? avatarUrl)?  loadMessages,TResult Function( String content,  ChatMessageType type,  String? localFilePath,  String? mediaUrl,  int? videoId)?  sendMessage,TResult Function( ChatMessageEntity message)?  receiveMessage,TResult Function( int messageId)?  deleteMessage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadMessages() when loadMessages != null:
return loadMessages(_that.conversationId,_that.targetUserId,_that.username,_that.avatarUrl);case SendMessage() when sendMessage != null:
return sendMessage(_that.content,_that.type,_that.localFilePath,_that.mediaUrl,_that.videoId);case ReceiveMessage() when receiveMessage != null:
return receiveMessage(_that.message);case DeleteMessage() when deleteMessage != null:
return deleteMessage(_that.messageId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int? conversationId,  int? targetUserId,  String? username,  String? avatarUrl)  loadMessages,required TResult Function( String content,  ChatMessageType type,  String? localFilePath,  String? mediaUrl,  int? videoId)  sendMessage,required TResult Function( ChatMessageEntity message)  receiveMessage,required TResult Function( int messageId)  deleteMessage,}) {final _that = this;
switch (_that) {
case LoadMessages():
return loadMessages(_that.conversationId,_that.targetUserId,_that.username,_that.avatarUrl);case SendMessage():
return sendMessage(_that.content,_that.type,_that.localFilePath,_that.mediaUrl,_that.videoId);case ReceiveMessage():
return receiveMessage(_that.message);case DeleteMessage():
return deleteMessage(_that.messageId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int? conversationId,  int? targetUserId,  String? username,  String? avatarUrl)?  loadMessages,TResult? Function( String content,  ChatMessageType type,  String? localFilePath,  String? mediaUrl,  int? videoId)?  sendMessage,TResult? Function( ChatMessageEntity message)?  receiveMessage,TResult? Function( int messageId)?  deleteMessage,}) {final _that = this;
switch (_that) {
case LoadMessages() when loadMessages != null:
return loadMessages(_that.conversationId,_that.targetUserId,_that.username,_that.avatarUrl);case SendMessage() when sendMessage != null:
return sendMessage(_that.content,_that.type,_that.localFilePath,_that.mediaUrl,_that.videoId);case ReceiveMessage() when receiveMessage != null:
return receiveMessage(_that.message);case DeleteMessage() when deleteMessage != null:
return deleteMessage(_that.messageId);case _:
  return null;

}
}

}

/// @nodoc


class LoadMessages implements ChatEvent {
  const LoadMessages({this.conversationId, this.targetUserId, this.username, this.avatarUrl});
  

 final  int? conversationId;
 final  int? targetUserId;
 final  String? username;
 final  String? avatarUrl;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadMessagesCopyWith<LoadMessages> get copyWith => _$LoadMessagesCopyWithImpl<LoadMessages>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMessages&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId)&&(identical(other.username, username) || other.username == username)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl));
}


@override
int get hashCode => Object.hash(runtimeType,conversationId,targetUserId,username,avatarUrl);

@override
String toString() {
  return 'ChatEvent.loadMessages(conversationId: $conversationId, targetUserId: $targetUserId, username: $username, avatarUrl: $avatarUrl)';
}


}

/// @nodoc
abstract mixin class $LoadMessagesCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $LoadMessagesCopyWith(LoadMessages value, $Res Function(LoadMessages) _then) = _$LoadMessagesCopyWithImpl;
@useResult
$Res call({
 int? conversationId, int? targetUserId, String? username, String? avatarUrl
});




}
/// @nodoc
class _$LoadMessagesCopyWithImpl<$Res>
    implements $LoadMessagesCopyWith<$Res> {
  _$LoadMessagesCopyWithImpl(this._self, this._then);

  final LoadMessages _self;
  final $Res Function(LoadMessages) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? conversationId = freezed,Object? targetUserId = freezed,Object? username = freezed,Object? avatarUrl = freezed,}) {
  return _then(LoadMessages(
conversationId: freezed == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int?,targetUserId: freezed == targetUserId ? _self.targetUserId : targetUserId // ignore: cast_nullable_to_non_nullable
as int?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SendMessage implements ChatEvent {
  const SendMessage({required this.content, required this.type, this.localFilePath, this.mediaUrl, this.videoId});
  

 final  String content;
 final  ChatMessageType type;
 final  String? localFilePath;
 final  String? mediaUrl;
 final  int? videoId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendMessageCopyWith<SendMessage> get copyWith => _$SendMessageCopyWithImpl<SendMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendMessage&&(identical(other.content, content) || other.content == content)&&(identical(other.type, type) || other.type == type)&&(identical(other.localFilePath, localFilePath) || other.localFilePath == localFilePath)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.videoId, videoId) || other.videoId == videoId));
}


@override
int get hashCode => Object.hash(runtimeType,content,type,localFilePath,mediaUrl,videoId);

@override
String toString() {
  return 'ChatEvent.sendMessage(content: $content, type: $type, localFilePath: $localFilePath, mediaUrl: $mediaUrl, videoId: $videoId)';
}


}

/// @nodoc
abstract mixin class $SendMessageCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $SendMessageCopyWith(SendMessage value, $Res Function(SendMessage) _then) = _$SendMessageCopyWithImpl;
@useResult
$Res call({
 String content, ChatMessageType type, String? localFilePath, String? mediaUrl, int? videoId
});




}
/// @nodoc
class _$SendMessageCopyWithImpl<$Res>
    implements $SendMessageCopyWith<$Res> {
  _$SendMessageCopyWithImpl(this._self, this._then);

  final SendMessage _self;
  final $Res Function(SendMessage) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,Object? type = null,Object? localFilePath = freezed,Object? mediaUrl = freezed,Object? videoId = freezed,}) {
  return _then(SendMessage(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ChatMessageType,localFilePath: freezed == localFilePath ? _self.localFilePath : localFilePath // ignore: cast_nullable_to_non_nullable
as String?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,videoId: freezed == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class ReceiveMessage implements ChatEvent {
  const ReceiveMessage({required this.message});
  

 final  ChatMessageEntity message;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiveMessageCopyWith<ReceiveMessage> get copyWith => _$ReceiveMessageCopyWithImpl<ReceiveMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceiveMessage&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ChatEvent.receiveMessage(message: $message)';
}


}

/// @nodoc
abstract mixin class $ReceiveMessageCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $ReceiveMessageCopyWith(ReceiveMessage value, $Res Function(ReceiveMessage) _then) = _$ReceiveMessageCopyWithImpl;
@useResult
$Res call({
 ChatMessageEntity message
});


$ChatMessageEntityCopyWith<$Res> get message;

}
/// @nodoc
class _$ReceiveMessageCopyWithImpl<$Res>
    implements $ReceiveMessageCopyWith<$Res> {
  _$ReceiveMessageCopyWithImpl(this._self, this._then);

  final ReceiveMessage _self;
  final $Res Function(ReceiveMessage) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ReceiveMessage(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as ChatMessageEntity,
  ));
}

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatMessageEntityCopyWith<$Res> get message {
  
  return $ChatMessageEntityCopyWith<$Res>(_self.message, (value) {
    return _then(_self.copyWith(message: value));
  });
}
}

/// @nodoc


class DeleteMessage implements ChatEvent {
  const DeleteMessage(this.messageId);
  

 final  int messageId;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteMessageCopyWith<DeleteMessage> get copyWith => _$DeleteMessageCopyWithImpl<DeleteMessage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteMessage&&(identical(other.messageId, messageId) || other.messageId == messageId));
}


@override
int get hashCode => Object.hash(runtimeType,messageId);

@override
String toString() {
  return 'ChatEvent.deleteMessage(messageId: $messageId)';
}


}

/// @nodoc
abstract mixin class $DeleteMessageCopyWith<$Res> implements $ChatEventCopyWith<$Res> {
  factory $DeleteMessageCopyWith(DeleteMessage value, $Res Function(DeleteMessage) _then) = _$DeleteMessageCopyWithImpl;
@useResult
$Res call({
 int messageId
});




}
/// @nodoc
class _$DeleteMessageCopyWithImpl<$Res>
    implements $DeleteMessageCopyWith<$Res> {
  _$DeleteMessageCopyWithImpl(this._self, this._then);

  final DeleteMessage _self;
  final $Res Function(DeleteMessage) _then;

/// Create a copy of ChatEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageId = null,}) {
  return _then(DeleteMessage(
null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ChatState {

 ChatStatus get status; ConversationEntity? get conversation; List<ChatMessageEntity> get messages; String? get errorMessage;
/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatStateCopyWith<ChatState> get copyWith => _$ChatStateCopyWithImpl<ChatState>(this as ChatState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatState&&(identical(other.status, status) || other.status == status)&&(identical(other.conversation, conversation) || other.conversation == conversation)&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,conversation,const DeepCollectionEquality().hash(messages),errorMessage);

@override
String toString() {
  return 'ChatState(status: $status, conversation: $conversation, messages: $messages, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ChatStateCopyWith<$Res>  {
  factory $ChatStateCopyWith(ChatState value, $Res Function(ChatState) _then) = _$ChatStateCopyWithImpl;
@useResult
$Res call({
 ChatStatus status, ConversationEntity? conversation, List<ChatMessageEntity> messages, String? errorMessage
});


$ConversationEntityCopyWith<$Res>? get conversation;

}
/// @nodoc
class _$ChatStateCopyWithImpl<$Res>
    implements $ChatStateCopyWith<$Res> {
  _$ChatStateCopyWithImpl(this._self, this._then);

  final ChatState _self;
  final $Res Function(ChatState) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? conversation = freezed,Object? messages = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChatStatus,conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as ConversationEntity?,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessageEntity>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationEntityCopyWith<$Res>? get conversation {
    if (_self.conversation == null) {
    return null;
  }

  return $ConversationEntityCopyWith<$Res>(_self.conversation!, (value) {
    return _then(_self.copyWith(conversation: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatState].
extension ChatStatePatterns on ChatState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatState value)  $default,){
final _that = this;
switch (_that) {
case _ChatState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatState value)?  $default,){
final _that = this;
switch (_that) {
case _ChatState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChatStatus status,  ConversationEntity? conversation,  List<ChatMessageEntity> messages,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatState() when $default != null:
return $default(_that.status,_that.conversation,_that.messages,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChatStatus status,  ConversationEntity? conversation,  List<ChatMessageEntity> messages,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ChatState():
return $default(_that.status,_that.conversation,_that.messages,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChatStatus status,  ConversationEntity? conversation,  List<ChatMessageEntity> messages,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ChatState() when $default != null:
return $default(_that.status,_that.conversation,_that.messages,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ChatState implements ChatState {
  const _ChatState({this.status = ChatStatus.initial, this.conversation, final  List<ChatMessageEntity> messages = const [], this.errorMessage}): _messages = messages;
  

@override@JsonKey() final  ChatStatus status;
@override final  ConversationEntity? conversation;
 final  List<ChatMessageEntity> _messages;
@override@JsonKey() List<ChatMessageEntity> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override final  String? errorMessage;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatStateCopyWith<_ChatState> get copyWith => __$ChatStateCopyWithImpl<_ChatState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatState&&(identical(other.status, status) || other.status == status)&&(identical(other.conversation, conversation) || other.conversation == conversation)&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,conversation,const DeepCollectionEquality().hash(_messages),errorMessage);

@override
String toString() {
  return 'ChatState(status: $status, conversation: $conversation, messages: $messages, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ChatStateCopyWith<$Res> implements $ChatStateCopyWith<$Res> {
  factory _$ChatStateCopyWith(_ChatState value, $Res Function(_ChatState) _then) = __$ChatStateCopyWithImpl;
@override @useResult
$Res call({
 ChatStatus status, ConversationEntity? conversation, List<ChatMessageEntity> messages, String? errorMessage
});


@override $ConversationEntityCopyWith<$Res>? get conversation;

}
/// @nodoc
class __$ChatStateCopyWithImpl<$Res>
    implements _$ChatStateCopyWith<$Res> {
  __$ChatStateCopyWithImpl(this._self, this._then);

  final _ChatState _self;
  final $Res Function(_ChatState) _then;

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? conversation = freezed,Object? messages = null,Object? errorMessage = freezed,}) {
  return _then(_ChatState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ChatStatus,conversation: freezed == conversation ? _self.conversation : conversation // ignore: cast_nullable_to_non_nullable
as ConversationEntity?,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessageEntity>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ChatState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConversationEntityCopyWith<$Res>? get conversation {
    if (_self.conversation == null) {
    return null;
  }

  return $ConversationEntityCopyWith<$Res>(_self.conversation!, (value) {
    return _then(_self.copyWith(conversation: value));
  });
}
}

// dart format on
