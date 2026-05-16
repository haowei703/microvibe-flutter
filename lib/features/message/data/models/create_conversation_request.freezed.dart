// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_conversation_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateConversationRequest {

@JsonKey(name: 'target_user_id') int get targetUserId;
/// Create a copy of CreateConversationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateConversationRequestCopyWith<CreateConversationRequest> get copyWith => _$CreateConversationRequestCopyWithImpl<CreateConversationRequest>(this as CreateConversationRequest, _$identity);

  /// Serializes this CreateConversationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateConversationRequest&&(identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,targetUserId);

@override
String toString() {
  return 'CreateConversationRequest(targetUserId: $targetUserId)';
}


}

/// @nodoc
abstract mixin class $CreateConversationRequestCopyWith<$Res>  {
  factory $CreateConversationRequestCopyWith(CreateConversationRequest value, $Res Function(CreateConversationRequest) _then) = _$CreateConversationRequestCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'target_user_id') int targetUserId
});




}
/// @nodoc
class _$CreateConversationRequestCopyWithImpl<$Res>
    implements $CreateConversationRequestCopyWith<$Res> {
  _$CreateConversationRequestCopyWithImpl(this._self, this._then);

  final CreateConversationRequest _self;
  final $Res Function(CreateConversationRequest) _then;

/// Create a copy of CreateConversationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetUserId = null,}) {
  return _then(_self.copyWith(
targetUserId: null == targetUserId ? _self.targetUserId : targetUserId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateConversationRequest].
extension CreateConversationRequestPatterns on CreateConversationRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateConversationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateConversationRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateConversationRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateConversationRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateConversationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateConversationRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'target_user_id')  int targetUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateConversationRequest() when $default != null:
return $default(_that.targetUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'target_user_id')  int targetUserId)  $default,) {final _that = this;
switch (_that) {
case _CreateConversationRequest():
return $default(_that.targetUserId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'target_user_id')  int targetUserId)?  $default,) {final _that = this;
switch (_that) {
case _CreateConversationRequest() when $default != null:
return $default(_that.targetUserId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateConversationRequest implements CreateConversationRequest {
  const _CreateConversationRequest({@JsonKey(name: 'target_user_id') required this.targetUserId});
  factory _CreateConversationRequest.fromJson(Map<String, dynamic> json) => _$CreateConversationRequestFromJson(json);

@override@JsonKey(name: 'target_user_id') final  int targetUserId;

/// Create a copy of CreateConversationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateConversationRequestCopyWith<_CreateConversationRequest> get copyWith => __$CreateConversationRequestCopyWithImpl<_CreateConversationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateConversationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateConversationRequest&&(identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,targetUserId);

@override
String toString() {
  return 'CreateConversationRequest(targetUserId: $targetUserId)';
}


}

/// @nodoc
abstract mixin class _$CreateConversationRequestCopyWith<$Res> implements $CreateConversationRequestCopyWith<$Res> {
  factory _$CreateConversationRequestCopyWith(_CreateConversationRequest value, $Res Function(_CreateConversationRequest) _then) = __$CreateConversationRequestCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'target_user_id') int targetUserId
});




}
/// @nodoc
class __$CreateConversationRequestCopyWithImpl<$Res>
    implements _$CreateConversationRequestCopyWith<$Res> {
  __$CreateConversationRequestCopyWithImpl(this._self, this._then);

  final _CreateConversationRequest _self;
  final $Res Function(_CreateConversationRequest) _then;

/// Create a copy of CreateConversationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetUserId = null,}) {
  return _then(_CreateConversationRequest(
targetUserId: null == targetUserId ? _self.targetUserId : targetUserId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
