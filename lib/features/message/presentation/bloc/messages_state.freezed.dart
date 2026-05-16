// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'messages_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MessagesState {

 MessagesStatus get status; List<StoryEntity> get stories; List<ConversationEntity> get conversations; List<NotificationEntity> get notifications; int get unreadMessageCount; int get unreadNotificationCount; String? get errorMessage;
/// Create a copy of MessagesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessagesStateCopyWith<MessagesState> get copyWith => _$MessagesStateCopyWithImpl<MessagesState>(this as MessagesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.stories, stories)&&const DeepCollectionEquality().equals(other.conversations, conversations)&&const DeepCollectionEquality().equals(other.notifications, notifications)&&(identical(other.unreadMessageCount, unreadMessageCount) || other.unreadMessageCount == unreadMessageCount)&&(identical(other.unreadNotificationCount, unreadNotificationCount) || other.unreadNotificationCount == unreadNotificationCount)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(stories),const DeepCollectionEquality().hash(conversations),const DeepCollectionEquality().hash(notifications),unreadMessageCount,unreadNotificationCount,errorMessage);

@override
String toString() {
  return 'MessagesState(status: $status, stories: $stories, conversations: $conversations, notifications: $notifications, unreadMessageCount: $unreadMessageCount, unreadNotificationCount: $unreadNotificationCount, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $MessagesStateCopyWith<$Res>  {
  factory $MessagesStateCopyWith(MessagesState value, $Res Function(MessagesState) _then) = _$MessagesStateCopyWithImpl;
@useResult
$Res call({
 MessagesStatus status, List<StoryEntity> stories, List<ConversationEntity> conversations, List<NotificationEntity> notifications, int unreadMessageCount, int unreadNotificationCount, String? errorMessage
});




}
/// @nodoc
class _$MessagesStateCopyWithImpl<$Res>
    implements $MessagesStateCopyWith<$Res> {
  _$MessagesStateCopyWithImpl(this._self, this._then);

  final MessagesState _self;
  final $Res Function(MessagesState) _then;

/// Create a copy of MessagesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? stories = null,Object? conversations = null,Object? notifications = null,Object? unreadMessageCount = null,Object? unreadNotificationCount = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MessagesStatus,stories: null == stories ? _self.stories : stories // ignore: cast_nullable_to_non_nullable
as List<StoryEntity>,conversations: null == conversations ? _self.conversations : conversations // ignore: cast_nullable_to_non_nullable
as List<ConversationEntity>,notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationEntity>,unreadMessageCount: null == unreadMessageCount ? _self.unreadMessageCount : unreadMessageCount // ignore: cast_nullable_to_non_nullable
as int,unreadNotificationCount: null == unreadNotificationCount ? _self.unreadNotificationCount : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MessagesState].
extension MessagesStatePatterns on MessagesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessagesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessagesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessagesState value)  $default,){
final _that = this;
switch (_that) {
case _MessagesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessagesState value)?  $default,){
final _that = this;
switch (_that) {
case _MessagesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MessagesStatus status,  List<StoryEntity> stories,  List<ConversationEntity> conversations,  List<NotificationEntity> notifications,  int unreadMessageCount,  int unreadNotificationCount,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessagesState() when $default != null:
return $default(_that.status,_that.stories,_that.conversations,_that.notifications,_that.unreadMessageCount,_that.unreadNotificationCount,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MessagesStatus status,  List<StoryEntity> stories,  List<ConversationEntity> conversations,  List<NotificationEntity> notifications,  int unreadMessageCount,  int unreadNotificationCount,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _MessagesState():
return $default(_that.status,_that.stories,_that.conversations,_that.notifications,_that.unreadMessageCount,_that.unreadNotificationCount,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MessagesStatus status,  List<StoryEntity> stories,  List<ConversationEntity> conversations,  List<NotificationEntity> notifications,  int unreadMessageCount,  int unreadNotificationCount,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MessagesState() when $default != null:
return $default(_that.status,_that.stories,_that.conversations,_that.notifications,_that.unreadMessageCount,_that.unreadNotificationCount,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _MessagesState implements MessagesState {
  const _MessagesState({this.status = MessagesStatus.initial, final  List<StoryEntity> stories = const [], final  List<ConversationEntity> conversations = const [], final  List<NotificationEntity> notifications = const [], this.unreadMessageCount = 0, this.unreadNotificationCount = 0, this.errorMessage}): _stories = stories,_conversations = conversations,_notifications = notifications;
  

@override@JsonKey() final  MessagesStatus status;
 final  List<StoryEntity> _stories;
@override@JsonKey() List<StoryEntity> get stories {
  if (_stories is EqualUnmodifiableListView) return _stories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stories);
}

 final  List<ConversationEntity> _conversations;
@override@JsonKey() List<ConversationEntity> get conversations {
  if (_conversations is EqualUnmodifiableListView) return _conversations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conversations);
}

 final  List<NotificationEntity> _notifications;
@override@JsonKey() List<NotificationEntity> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notifications);
}

@override@JsonKey() final  int unreadMessageCount;
@override@JsonKey() final  int unreadNotificationCount;
@override final  String? errorMessage;

/// Create a copy of MessagesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessagesStateCopyWith<_MessagesState> get copyWith => __$MessagesStateCopyWithImpl<_MessagesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessagesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._stories, _stories)&&const DeepCollectionEquality().equals(other._conversations, _conversations)&&const DeepCollectionEquality().equals(other._notifications, _notifications)&&(identical(other.unreadMessageCount, unreadMessageCount) || other.unreadMessageCount == unreadMessageCount)&&(identical(other.unreadNotificationCount, unreadNotificationCount) || other.unreadNotificationCount == unreadNotificationCount)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_stories),const DeepCollectionEquality().hash(_conversations),const DeepCollectionEquality().hash(_notifications),unreadMessageCount,unreadNotificationCount,errorMessage);

@override
String toString() {
  return 'MessagesState(status: $status, stories: $stories, conversations: $conversations, notifications: $notifications, unreadMessageCount: $unreadMessageCount, unreadNotificationCount: $unreadNotificationCount, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$MessagesStateCopyWith<$Res> implements $MessagesStateCopyWith<$Res> {
  factory _$MessagesStateCopyWith(_MessagesState value, $Res Function(_MessagesState) _then) = __$MessagesStateCopyWithImpl;
@override @useResult
$Res call({
 MessagesStatus status, List<StoryEntity> stories, List<ConversationEntity> conversations, List<NotificationEntity> notifications, int unreadMessageCount, int unreadNotificationCount, String? errorMessage
});




}
/// @nodoc
class __$MessagesStateCopyWithImpl<$Res>
    implements _$MessagesStateCopyWith<$Res> {
  __$MessagesStateCopyWithImpl(this._self, this._then);

  final _MessagesState _self;
  final $Res Function(_MessagesState) _then;

/// Create a copy of MessagesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? stories = null,Object? conversations = null,Object? notifications = null,Object? unreadMessageCount = null,Object? unreadNotificationCount = null,Object? errorMessage = freezed,}) {
  return _then(_MessagesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MessagesStatus,stories: null == stories ? _self._stories : stories // ignore: cast_nullable_to_non_nullable
as List<StoryEntity>,conversations: null == conversations ? _self._conversations : conversations // ignore: cast_nullable_to_non_nullable
as List<ConversationEntity>,notifications: null == notifications ? _self._notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<NotificationEntity>,unreadMessageCount: null == unreadMessageCount ? _self.unreadMessageCount : unreadMessageCount // ignore: cast_nullable_to_non_nullable
as int,unreadNotificationCount: null == unreadNotificationCount ? _self.unreadNotificationCount : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
