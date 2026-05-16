// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'follow_list_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FollowListEvent {

 int get userId;
/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FollowListEventCopyWith<FollowListEvent> get copyWith => _$FollowListEventCopyWithImpl<FollowListEvent>(this as FollowListEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FollowListEvent&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'FollowListEvent(userId: $userId)';
}


}

/// @nodoc
abstract mixin class $FollowListEventCopyWith<$Res>  {
  factory $FollowListEventCopyWith(FollowListEvent value, $Res Function(FollowListEvent) _then) = _$FollowListEventCopyWithImpl;
@useResult
$Res call({
 int userId
});




}
/// @nodoc
class _$FollowListEventCopyWithImpl<$Res>
    implements $FollowListEventCopyWith<$Res> {
  _$FollowListEventCopyWithImpl(this._self, this._then);

  final FollowListEvent _self;
  final $Res Function(FollowListEvent) _then;

/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FollowListEvent].
extension FollowListEventPatterns on FollowListEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadList value)?  loadList,TResult Function( _ToggleFollow value)?  toggleFollow,TResult Function( _ExternalFollowChanged value)?  externalFollowChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadList() when loadList != null:
return loadList(_that);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that);case _ExternalFollowChanged() when externalFollowChanged != null:
return externalFollowChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadList value)  loadList,required TResult Function( _ToggleFollow value)  toggleFollow,required TResult Function( _ExternalFollowChanged value)  externalFollowChanged,}){
final _that = this;
switch (_that) {
case _LoadList():
return loadList(_that);case _ToggleFollow():
return toggleFollow(_that);case _ExternalFollowChanged():
return externalFollowChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadList value)?  loadList,TResult? Function( _ToggleFollow value)?  toggleFollow,TResult? Function( _ExternalFollowChanged value)?  externalFollowChanged,}){
final _that = this;
switch (_that) {
case _LoadList() when loadList != null:
return loadList(_that);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that);case _ExternalFollowChanged() when externalFollowChanged != null:
return externalFollowChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int userId,  FollowListType type,  int page)?  loadList,TResult Function( int userId,  bool isFollow)?  toggleFollow,TResult Function( int userId,  bool isFollowed)?  externalFollowChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadList() when loadList != null:
return loadList(_that.userId,_that.type,_that.page);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that.userId,_that.isFollow);case _ExternalFollowChanged() when externalFollowChanged != null:
return externalFollowChanged(_that.userId,_that.isFollowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int userId,  FollowListType type,  int page)  loadList,required TResult Function( int userId,  bool isFollow)  toggleFollow,required TResult Function( int userId,  bool isFollowed)  externalFollowChanged,}) {final _that = this;
switch (_that) {
case _LoadList():
return loadList(_that.userId,_that.type,_that.page);case _ToggleFollow():
return toggleFollow(_that.userId,_that.isFollow);case _ExternalFollowChanged():
return externalFollowChanged(_that.userId,_that.isFollowed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int userId,  FollowListType type,  int page)?  loadList,TResult? Function( int userId,  bool isFollow)?  toggleFollow,TResult? Function( int userId,  bool isFollowed)?  externalFollowChanged,}) {final _that = this;
switch (_that) {
case _LoadList() when loadList != null:
return loadList(_that.userId,_that.type,_that.page);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that.userId,_that.isFollow);case _ExternalFollowChanged() when externalFollowChanged != null:
return externalFollowChanged(_that.userId,_that.isFollowed);case _:
  return null;

}
}

}

/// @nodoc


class _LoadList implements FollowListEvent {
  const _LoadList({required this.userId, required this.type, this.page = 1});
  

@override final  int userId;
 final  FollowListType type;
@JsonKey() final  int page;

/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadListCopyWith<_LoadList> get copyWith => __$LoadListCopyWithImpl<_LoadList>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadList&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.type, type) || other.type == type)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,userId,type,page);

@override
String toString() {
  return 'FollowListEvent.loadList(userId: $userId, type: $type, page: $page)';
}


}

/// @nodoc
abstract mixin class _$LoadListCopyWith<$Res> implements $FollowListEventCopyWith<$Res> {
  factory _$LoadListCopyWith(_LoadList value, $Res Function(_LoadList) _then) = __$LoadListCopyWithImpl;
@override @useResult
$Res call({
 int userId, FollowListType type, int page
});




}
/// @nodoc
class __$LoadListCopyWithImpl<$Res>
    implements _$LoadListCopyWith<$Res> {
  __$LoadListCopyWithImpl(this._self, this._then);

  final _LoadList _self;
  final $Res Function(_LoadList) _then;

/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? type = null,Object? page = null,}) {
  return _then(_LoadList(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FollowListType,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ToggleFollow implements FollowListEvent {
  const _ToggleFollow({required this.userId, required this.isFollow});
  

@override final  int userId;
 final  bool isFollow;

/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleFollowCopyWith<_ToggleFollow> get copyWith => __$ToggleFollowCopyWithImpl<_ToggleFollow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleFollow&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isFollow, isFollow) || other.isFollow == isFollow));
}


@override
int get hashCode => Object.hash(runtimeType,userId,isFollow);

@override
String toString() {
  return 'FollowListEvent.toggleFollow(userId: $userId, isFollow: $isFollow)';
}


}

/// @nodoc
abstract mixin class _$ToggleFollowCopyWith<$Res> implements $FollowListEventCopyWith<$Res> {
  factory _$ToggleFollowCopyWith(_ToggleFollow value, $Res Function(_ToggleFollow) _then) = __$ToggleFollowCopyWithImpl;
@override @useResult
$Res call({
 int userId, bool isFollow
});




}
/// @nodoc
class __$ToggleFollowCopyWithImpl<$Res>
    implements _$ToggleFollowCopyWith<$Res> {
  __$ToggleFollowCopyWithImpl(this._self, this._then);

  final _ToggleFollow _self;
  final $Res Function(_ToggleFollow) _then;

/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? isFollow = null,}) {
  return _then(_ToggleFollow(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,isFollow: null == isFollow ? _self.isFollow : isFollow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ExternalFollowChanged implements FollowListEvent {
  const _ExternalFollowChanged({required this.userId, required this.isFollowed});
  

@override final  int userId;
 final  bool isFollowed;

/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExternalFollowChangedCopyWith<_ExternalFollowChanged> get copyWith => __$ExternalFollowChangedCopyWithImpl<_ExternalFollowChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExternalFollowChanged&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}


@override
int get hashCode => Object.hash(runtimeType,userId,isFollowed);

@override
String toString() {
  return 'FollowListEvent.externalFollowChanged(userId: $userId, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class _$ExternalFollowChangedCopyWith<$Res> implements $FollowListEventCopyWith<$Res> {
  factory _$ExternalFollowChangedCopyWith(_ExternalFollowChanged value, $Res Function(_ExternalFollowChanged) _then) = __$ExternalFollowChangedCopyWithImpl;
@override @useResult
$Res call({
 int userId, bool isFollowed
});




}
/// @nodoc
class __$ExternalFollowChangedCopyWithImpl<$Res>
    implements _$ExternalFollowChangedCopyWith<$Res> {
  __$ExternalFollowChangedCopyWithImpl(this._self, this._then);

  final _ExternalFollowChanged _self;
  final $Res Function(_ExternalFollowChanged) _then;

/// Create a copy of FollowListEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? isFollowed = null,}) {
  return _then(_ExternalFollowChanged(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$FollowListState {

 PagingState<int, UserFollowEntity> get pagingState; String? get errorMessage;
/// Create a copy of FollowListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FollowListStateCopyWith<FollowListState> get copyWith => _$FollowListStateCopyWithImpl<FollowListState>(this as FollowListState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FollowListState&&(identical(other.pagingState, pagingState) || other.pagingState == pagingState)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,pagingState,errorMessage);

@override
String toString() {
  return 'FollowListState(pagingState: $pagingState, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $FollowListStateCopyWith<$Res>  {
  factory $FollowListStateCopyWith(FollowListState value, $Res Function(FollowListState) _then) = _$FollowListStateCopyWithImpl;
@useResult
$Res call({
 PagingState<int, UserFollowEntity> pagingState, String? errorMessage
});




}
/// @nodoc
class _$FollowListStateCopyWithImpl<$Res>
    implements $FollowListStateCopyWith<$Res> {
  _$FollowListStateCopyWithImpl(this._self, this._then);

  final FollowListState _self;
  final $Res Function(FollowListState) _then;

/// Create a copy of FollowListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pagingState = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
pagingState: null == pagingState ? _self.pagingState : pagingState // ignore: cast_nullable_to_non_nullable
as PagingState<int, UserFollowEntity>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FollowListState].
extension FollowListStatePatterns on FollowListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FollowListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FollowListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FollowListState value)  $default,){
final _that = this;
switch (_that) {
case _FollowListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FollowListState value)?  $default,){
final _that = this;
switch (_that) {
case _FollowListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PagingState<int, UserFollowEntity> pagingState,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FollowListState() when $default != null:
return $default(_that.pagingState,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PagingState<int, UserFollowEntity> pagingState,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _FollowListState():
return $default(_that.pagingState,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PagingState<int, UserFollowEntity> pagingState,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _FollowListState() when $default != null:
return $default(_that.pagingState,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _FollowListState implements FollowListState {
  const _FollowListState({required this.pagingState, this.errorMessage});
  

@override final  PagingState<int, UserFollowEntity> pagingState;
@override final  String? errorMessage;

/// Create a copy of FollowListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FollowListStateCopyWith<_FollowListState> get copyWith => __$FollowListStateCopyWithImpl<_FollowListState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FollowListState&&(identical(other.pagingState, pagingState) || other.pagingState == pagingState)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,pagingState,errorMessage);

@override
String toString() {
  return 'FollowListState(pagingState: $pagingState, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$FollowListStateCopyWith<$Res> implements $FollowListStateCopyWith<$Res> {
  factory _$FollowListStateCopyWith(_FollowListState value, $Res Function(_FollowListState) _then) = __$FollowListStateCopyWithImpl;
@override @useResult
$Res call({
 PagingState<int, UserFollowEntity> pagingState, String? errorMessage
});




}
/// @nodoc
class __$FollowListStateCopyWithImpl<$Res>
    implements _$FollowListStateCopyWith<$Res> {
  __$FollowListStateCopyWithImpl(this._self, this._then);

  final _FollowListState _self;
  final $Res Function(_FollowListState) _then;

/// Create a copy of FollowListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pagingState = null,Object? errorMessage = freezed,}) {
  return _then(_FollowListState(
pagingState: null == pagingState ? _self.pagingState : pagingState // ignore: cast_nullable_to_non_nullable
as PagingState<int, UserFollowEntity>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
