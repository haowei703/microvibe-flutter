// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent()';
}


}

/// @nodoc
class $NotificationEventCopyWith<$Res>  {
$NotificationEventCopyWith(NotificationEvent _, $Res Function(NotificationEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationEvent].
extension NotificationEventPatterns on NotificationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RefreshUnreadCounts value)?  refreshUnreadCounts,TResult Function( _ResetMessageCount value)?  resetMessageCount,TResult Function( _ResetNotificationCount value)?  resetNotificationCount,TResult Function( _StartWatching value)?  startWatching,TResult Function( _StopWatching value)?  stopWatching,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RefreshUnreadCounts() when refreshUnreadCounts != null:
return refreshUnreadCounts(_that);case _ResetMessageCount() when resetMessageCount != null:
return resetMessageCount(_that);case _ResetNotificationCount() when resetNotificationCount != null:
return resetNotificationCount(_that);case _StartWatching() when startWatching != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RefreshUnreadCounts value)  refreshUnreadCounts,required TResult Function( _ResetMessageCount value)  resetMessageCount,required TResult Function( _ResetNotificationCount value)  resetNotificationCount,required TResult Function( _StartWatching value)  startWatching,required TResult Function( _StopWatching value)  stopWatching,}){
final _that = this;
switch (_that) {
case _RefreshUnreadCounts():
return refreshUnreadCounts(_that);case _ResetMessageCount():
return resetMessageCount(_that);case _ResetNotificationCount():
return resetNotificationCount(_that);case _StartWatching():
return startWatching(_that);case _StopWatching():
return stopWatching(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RefreshUnreadCounts value)?  refreshUnreadCounts,TResult? Function( _ResetMessageCount value)?  resetMessageCount,TResult? Function( _ResetNotificationCount value)?  resetNotificationCount,TResult? Function( _StartWatching value)?  startWatching,TResult? Function( _StopWatching value)?  stopWatching,}){
final _that = this;
switch (_that) {
case _RefreshUnreadCounts() when refreshUnreadCounts != null:
return refreshUnreadCounts(_that);case _ResetMessageCount() when resetMessageCount != null:
return resetMessageCount(_that);case _ResetNotificationCount() when resetNotificationCount != null:
return resetNotificationCount(_that);case _StartWatching() when startWatching != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  refreshUnreadCounts,TResult Function()?  resetMessageCount,TResult Function()?  resetNotificationCount,TResult Function()?  startWatching,TResult Function()?  stopWatching,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RefreshUnreadCounts() when refreshUnreadCounts != null:
return refreshUnreadCounts();case _ResetMessageCount() when resetMessageCount != null:
return resetMessageCount();case _ResetNotificationCount() when resetNotificationCount != null:
return resetNotificationCount();case _StartWatching() when startWatching != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  refreshUnreadCounts,required TResult Function()  resetMessageCount,required TResult Function()  resetNotificationCount,required TResult Function()  startWatching,required TResult Function()  stopWatching,}) {final _that = this;
switch (_that) {
case _RefreshUnreadCounts():
return refreshUnreadCounts();case _ResetMessageCount():
return resetMessageCount();case _ResetNotificationCount():
return resetNotificationCount();case _StartWatching():
return startWatching();case _StopWatching():
return stopWatching();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  refreshUnreadCounts,TResult? Function()?  resetMessageCount,TResult? Function()?  resetNotificationCount,TResult? Function()?  startWatching,TResult? Function()?  stopWatching,}) {final _that = this;
switch (_that) {
case _RefreshUnreadCounts() when refreshUnreadCounts != null:
return refreshUnreadCounts();case _ResetMessageCount() when resetMessageCount != null:
return resetMessageCount();case _ResetNotificationCount() when resetNotificationCount != null:
return resetNotificationCount();case _StartWatching() when startWatching != null:
return startWatching();case _StopWatching() when stopWatching != null:
return stopWatching();case _:
  return null;

}
}

}

/// @nodoc


class _RefreshUnreadCounts implements NotificationEvent {
  const _RefreshUnreadCounts();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshUnreadCounts);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.refreshUnreadCounts()';
}


}




/// @nodoc


class _ResetMessageCount implements NotificationEvent {
  const _ResetMessageCount();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetMessageCount);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.resetMessageCount()';
}


}




/// @nodoc


class _ResetNotificationCount implements NotificationEvent {
  const _ResetNotificationCount();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetNotificationCount);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.resetNotificationCount()';
}


}




/// @nodoc


class _StartWatching implements NotificationEvent {
  const _StartWatching();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartWatching);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.startWatching()';
}


}




/// @nodoc


class _StopWatching implements NotificationEvent {
  const _StopWatching();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StopWatching);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationEvent.stopWatching()';
}


}




/// @nodoc
mixin _$NotificationState {

 int get unreadMessageCount; int get unreadNotificationCount;
/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationStateCopyWith<NotificationState> get copyWith => _$NotificationStateCopyWithImpl<NotificationState>(this as NotificationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationState&&(identical(other.unreadMessageCount, unreadMessageCount) || other.unreadMessageCount == unreadMessageCount)&&(identical(other.unreadNotificationCount, unreadNotificationCount) || other.unreadNotificationCount == unreadNotificationCount));
}


@override
int get hashCode => Object.hash(runtimeType,unreadMessageCount,unreadNotificationCount);

@override
String toString() {
  return 'NotificationState(unreadMessageCount: $unreadMessageCount, unreadNotificationCount: $unreadNotificationCount)';
}


}

/// @nodoc
abstract mixin class $NotificationStateCopyWith<$Res>  {
  factory $NotificationStateCopyWith(NotificationState value, $Res Function(NotificationState) _then) = _$NotificationStateCopyWithImpl;
@useResult
$Res call({
 int unreadMessageCount, int unreadNotificationCount
});




}
/// @nodoc
class _$NotificationStateCopyWithImpl<$Res>
    implements $NotificationStateCopyWith<$Res> {
  _$NotificationStateCopyWithImpl(this._self, this._then);

  final NotificationState _self;
  final $Res Function(NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? unreadMessageCount = null,Object? unreadNotificationCount = null,}) {
  return _then(_self.copyWith(
unreadMessageCount: null == unreadMessageCount ? _self.unreadMessageCount : unreadMessageCount // ignore: cast_nullable_to_non_nullable
as int,unreadNotificationCount: null == unreadNotificationCount ? _self.unreadNotificationCount : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationState].
extension NotificationStatePatterns on NotificationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int unreadMessageCount,  int unreadNotificationCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.unreadMessageCount,_that.unreadNotificationCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int unreadMessageCount,  int unreadNotificationCount)  $default,) {final _that = this;
switch (_that) {
case _NotificationState():
return $default(_that.unreadMessageCount,_that.unreadNotificationCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int unreadMessageCount,  int unreadNotificationCount)?  $default,) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.unreadMessageCount,_that.unreadNotificationCount);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationState extends NotificationState {
  const _NotificationState({this.unreadMessageCount = 0, this.unreadNotificationCount = 0}): super._();
  

@override@JsonKey() final  int unreadMessageCount;
@override@JsonKey() final  int unreadNotificationCount;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationStateCopyWith<_NotificationState> get copyWith => __$NotificationStateCopyWithImpl<_NotificationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationState&&(identical(other.unreadMessageCount, unreadMessageCount) || other.unreadMessageCount == unreadMessageCount)&&(identical(other.unreadNotificationCount, unreadNotificationCount) || other.unreadNotificationCount == unreadNotificationCount));
}


@override
int get hashCode => Object.hash(runtimeType,unreadMessageCount,unreadNotificationCount);

@override
String toString() {
  return 'NotificationState(unreadMessageCount: $unreadMessageCount, unreadNotificationCount: $unreadNotificationCount)';
}


}

/// @nodoc
abstract mixin class _$NotificationStateCopyWith<$Res> implements $NotificationStateCopyWith<$Res> {
  factory _$NotificationStateCopyWith(_NotificationState value, $Res Function(_NotificationState) _then) = __$NotificationStateCopyWithImpl;
@override @useResult
$Res call({
 int unreadMessageCount, int unreadNotificationCount
});




}
/// @nodoc
class __$NotificationStateCopyWithImpl<$Res>
    implements _$NotificationStateCopyWith<$Res> {
  __$NotificationStateCopyWithImpl(this._self, this._then);

  final _NotificationState _self;
  final $Res Function(_NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? unreadMessageCount = null,Object? unreadNotificationCount = null,}) {
  return _then(_NotificationState(
unreadMessageCount: null == unreadMessageCount ? _self.unreadMessageCount : unreadMessageCount // ignore: cast_nullable_to_non_nullable
as int,unreadNotificationCount: null == unreadNotificationCount ? _self.unreadNotificationCount : unreadNotificationCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
