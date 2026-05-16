// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_update_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HistoryUpdateResponse {

 bool get finished;
/// Create a copy of HistoryUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryUpdateResponseCopyWith<HistoryUpdateResponse> get copyWith => _$HistoryUpdateResponseCopyWithImpl<HistoryUpdateResponse>(this as HistoryUpdateResponse, _$identity);

  /// Serializes this HistoryUpdateResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryUpdateResponse&&(identical(other.finished, finished) || other.finished == finished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,finished);

@override
String toString() {
  return 'HistoryUpdateResponse(finished: $finished)';
}


}

/// @nodoc
abstract mixin class $HistoryUpdateResponseCopyWith<$Res>  {
  factory $HistoryUpdateResponseCopyWith(HistoryUpdateResponse value, $Res Function(HistoryUpdateResponse) _then) = _$HistoryUpdateResponseCopyWithImpl;
@useResult
$Res call({
 bool finished
});




}
/// @nodoc
class _$HistoryUpdateResponseCopyWithImpl<$Res>
    implements $HistoryUpdateResponseCopyWith<$Res> {
  _$HistoryUpdateResponseCopyWithImpl(this._self, this._then);

  final HistoryUpdateResponse _self;
  final $Res Function(HistoryUpdateResponse) _then;

/// Create a copy of HistoryUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? finished = null,}) {
  return _then(_self.copyWith(
finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryUpdateResponse].
extension HistoryUpdateResponsePatterns on HistoryUpdateResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryUpdateResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryUpdateResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryUpdateResponse value)  $default,){
final _that = this;
switch (_that) {
case _HistoryUpdateResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryUpdateResponse value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryUpdateResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool finished)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryUpdateResponse() when $default != null:
return $default(_that.finished);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool finished)  $default,) {final _that = this;
switch (_that) {
case _HistoryUpdateResponse():
return $default(_that.finished);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool finished)?  $default,) {final _that = this;
switch (_that) {
case _HistoryUpdateResponse() when $default != null:
return $default(_that.finished);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HistoryUpdateResponse implements HistoryUpdateResponse {
  const _HistoryUpdateResponse({this.finished = false});
  factory _HistoryUpdateResponse.fromJson(Map<String, dynamic> json) => _$HistoryUpdateResponseFromJson(json);

@override@JsonKey() final  bool finished;

/// Create a copy of HistoryUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryUpdateResponseCopyWith<_HistoryUpdateResponse> get copyWith => __$HistoryUpdateResponseCopyWithImpl<_HistoryUpdateResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HistoryUpdateResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryUpdateResponse&&(identical(other.finished, finished) || other.finished == finished));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,finished);

@override
String toString() {
  return 'HistoryUpdateResponse(finished: $finished)';
}


}

/// @nodoc
abstract mixin class _$HistoryUpdateResponseCopyWith<$Res> implements $HistoryUpdateResponseCopyWith<$Res> {
  factory _$HistoryUpdateResponseCopyWith(_HistoryUpdateResponse value, $Res Function(_HistoryUpdateResponse) _then) = __$HistoryUpdateResponseCopyWithImpl;
@override @useResult
$Res call({
 bool finished
});




}
/// @nodoc
class __$HistoryUpdateResponseCopyWithImpl<$Res>
    implements _$HistoryUpdateResponseCopyWith<$Res> {
  __$HistoryUpdateResponseCopyWithImpl(this._self, this._then);

  final _HistoryUpdateResponse _self;
  final $Res Function(_HistoryUpdateResponse) _then;

/// Create a copy of HistoryUpdateResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? finished = null,}) {
  return _then(_HistoryUpdateResponse(
finished: null == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
