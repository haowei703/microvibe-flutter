// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'messages_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MessagesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessagesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MessagesEvent()';
}


}

/// @nodoc
class $MessagesEventCopyWith<$Res>  {
$MessagesEventCopyWith(MessagesEvent _, $Res Function(MessagesEvent) __);
}


/// Adds pattern-matching-related methods to [MessagesEvent].
extension MessagesEventPatterns on MessagesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadMessages value)?  loadMessages,TResult Function( _Refresh value)?  refresh,TResult Function( _DeleteSession value)?  deleteSession,TResult Function( _StartWatching value)?  startWatching,TResult Function( _StopWatching value)?  stopWatching,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages(_that);case _Refresh() when refresh != null:
return refresh(_that);case _DeleteSession() when deleteSession != null:
return deleteSession(_that);case _StartWatching() when startWatching != null:
return startWatching(_that);case _StopWatching() when stopWatching != null:
return stopWatching(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadMessages value)  loadMessages,required TResult Function( _Refresh value)  refresh,required TResult Function( _DeleteSession value)  deleteSession,required TResult Function( _StartWatching value)  startWatching,required TResult Function( _StopWatching value)  stopWatching,}){
final _that = this;
switch (_that) {
case _LoadMessages():
return loadMessages(_that);case _Refresh():
return refresh(_that);case _DeleteSession():
return deleteSession(_that);case _StartWatching():
return startWatching(_that);case _StopWatching():
return stopWatching(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadMessages value)?  loadMessages,TResult? Function( _Refresh value)?  refresh,TResult? Function( _DeleteSession value)?  deleteSession,TResult? Function( _StartWatching value)?  startWatching,TResult? Function( _StopWatching value)?  stopWatching,}){
final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages(_that);case _Refresh() when refresh != null:
return refresh(_that);case _DeleteSession() when deleteSession != null:
return deleteSession(_that);case _StartWatching() when startWatching != null:
return startWatching(_that);case _StopWatching() when stopWatching != null:
return stopWatching(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadMessages,TResult Function()?  refresh,TResult Function( int conversationId)?  deleteSession,TResult Function()?  startWatching,TResult Function()?  stopWatching,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages();case _Refresh() when refresh != null:
return refresh();case _DeleteSession() when deleteSession != null:
return deleteSession(_that.conversationId);case _StartWatching() when startWatching != null:
return startWatching();case _StopWatching() when stopWatching != null:
return stopWatching();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadMessages,required TResult Function()  refresh,required TResult Function( int conversationId)  deleteSession,required TResult Function()  startWatching,required TResult Function()  stopWatching,}) {final _that = this;
switch (_that) {
case _LoadMessages():
return loadMessages();case _Refresh():
return refresh();case _DeleteSession():
return deleteSession(_that.conversationId);case _StartWatching():
return startWatching();case _StopWatching():
return stopWatching();case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadMessages,TResult? Function()?  refresh,TResult? Function( int conversationId)?  deleteSession,TResult? Function()?  startWatching,TResult? Function()?  stopWatching,}) {final _that = this;
switch (_that) {
case _LoadMessages() when loadMessages != null:
return loadMessages();case _Refresh() when refresh != null:
return refresh();case _DeleteSession() when deleteSession != null:
return deleteSession(_that.conversationId);case _StartWatching() when startWatching != null:
return startWatching();case _StopWatching() when stopWatching != null:
return stopWatching();case _:
  return null;

}
}

}

/// @nodoc


class _LoadMessages implements MessagesEvent {
  const _LoadMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MessagesEvent.loadMessages()';
}


}




/// @nodoc


class _Refresh implements MessagesEvent {
  const _Refresh();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MessagesEvent.refresh()';
}


}




/// @nodoc


class _DeleteSession implements MessagesEvent {
  const _DeleteSession(this.conversationId);
  

 final  int conversationId;

/// Create a copy of MessagesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteSessionCopyWith<_DeleteSession> get copyWith => __$DeleteSessionCopyWithImpl<_DeleteSession>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteSession&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId));
}


@override
int get hashCode => Object.hash(runtimeType,conversationId);

@override
String toString() {
  return 'MessagesEvent.deleteSession(conversationId: $conversationId)';
}


}

/// @nodoc
abstract mixin class _$DeleteSessionCopyWith<$Res> implements $MessagesEventCopyWith<$Res> {
  factory _$DeleteSessionCopyWith(_DeleteSession value, $Res Function(_DeleteSession) _then) = __$DeleteSessionCopyWithImpl;
@useResult
$Res call({
 int conversationId
});




}
/// @nodoc
class __$DeleteSessionCopyWithImpl<$Res>
    implements _$DeleteSessionCopyWith<$Res> {
  __$DeleteSessionCopyWithImpl(this._self, this._then);

  final _DeleteSession _self;
  final $Res Function(_DeleteSession) _then;

/// Create a copy of MessagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? conversationId = null,}) {
  return _then(_DeleteSession(
null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _StartWatching implements MessagesEvent {
  const _StartWatching();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartWatching);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MessagesEvent.startWatching()';
}


}




/// @nodoc


class _StopWatching implements MessagesEvent {
  const _StopWatching();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopWatching);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MessagesEvent.stopWatching()';
}


}




// dart format on
