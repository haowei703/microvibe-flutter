// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visitor_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VisitorModel {

 int get id; String get nickname; String? get avatar;@JsonKey(name: 'visit_time') String? get visitTime;@JsonKey(name: 'is_followed') bool get isFollowed;
/// Create a copy of VisitorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitorModelCopyWith<VisitorModel> get copyWith => _$VisitorModelCopyWithImpl<VisitorModel>(this as VisitorModel, _$identity);

  /// Serializes this VisitorModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.visitTime, visitTime) || other.visitTime == visitTime)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nickname,avatar,visitTime,isFollowed);

@override
String toString() {
  return 'VisitorModel(id: $id, nickname: $nickname, avatar: $avatar, visitTime: $visitTime, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class $VisitorModelCopyWith<$Res>  {
  factory $VisitorModelCopyWith(VisitorModel value, $Res Function(VisitorModel) _then) = _$VisitorModelCopyWithImpl;
@useResult
$Res call({
 int id, String nickname, String? avatar,@JsonKey(name: 'visit_time') String? visitTime,@JsonKey(name: 'is_followed') bool isFollowed
});




}
/// @nodoc
class _$VisitorModelCopyWithImpl<$Res>
    implements $VisitorModelCopyWith<$Res> {
  _$VisitorModelCopyWithImpl(this._self, this._then);

  final VisitorModel _self;
  final $Res Function(VisitorModel) _then;

/// Create a copy of VisitorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nickname = null,Object? avatar = freezed,Object? visitTime = freezed,Object? isFollowed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,visitTime: freezed == visitTime ? _self.visitTime : visitTime // ignore: cast_nullable_to_non_nullable
as String?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitorModel].
extension VisitorModelPatterns on VisitorModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitorModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitorModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitorModel value)  $default,){
final _that = this;
switch (_that) {
case _VisitorModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitorModel value)?  $default,){
final _that = this;
switch (_that) {
case _VisitorModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nickname,  String? avatar, @JsonKey(name: 'visit_time')  String? visitTime, @JsonKey(name: 'is_followed')  bool isFollowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitorModel() when $default != null:
return $default(_that.id,_that.nickname,_that.avatar,_that.visitTime,_that.isFollowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nickname,  String? avatar, @JsonKey(name: 'visit_time')  String? visitTime, @JsonKey(name: 'is_followed')  bool isFollowed)  $default,) {final _that = this;
switch (_that) {
case _VisitorModel():
return $default(_that.id,_that.nickname,_that.avatar,_that.visitTime,_that.isFollowed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nickname,  String? avatar, @JsonKey(name: 'visit_time')  String? visitTime, @JsonKey(name: 'is_followed')  bool isFollowed)?  $default,) {final _that = this;
switch (_that) {
case _VisitorModel() when $default != null:
return $default(_that.id,_that.nickname,_that.avatar,_that.visitTime,_that.isFollowed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VisitorModel extends VisitorModel {
  const _VisitorModel({required this.id, this.nickname = '', this.avatar, @JsonKey(name: 'visit_time') this.visitTime, @JsonKey(name: 'is_followed') this.isFollowed = false}): super._();
  factory _VisitorModel.fromJson(Map<String, dynamic> json) => _$VisitorModelFromJson(json);

@override final  int id;
@override@JsonKey() final  String nickname;
@override final  String? avatar;
@override@JsonKey(name: 'visit_time') final  String? visitTime;
@override@JsonKey(name: 'is_followed') final  bool isFollowed;

/// Create a copy of VisitorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitorModelCopyWith<_VisitorModel> get copyWith => __$VisitorModelCopyWithImpl<_VisitorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitorModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.visitTime, visitTime) || other.visitTime == visitTime)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nickname,avatar,visitTime,isFollowed);

@override
String toString() {
  return 'VisitorModel(id: $id, nickname: $nickname, avatar: $avatar, visitTime: $visitTime, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class _$VisitorModelCopyWith<$Res> implements $VisitorModelCopyWith<$Res> {
  factory _$VisitorModelCopyWith(_VisitorModel value, $Res Function(_VisitorModel) _then) = __$VisitorModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String nickname, String? avatar,@JsonKey(name: 'visit_time') String? visitTime,@JsonKey(name: 'is_followed') bool isFollowed
});




}
/// @nodoc
class __$VisitorModelCopyWithImpl<$Res>
    implements _$VisitorModelCopyWith<$Res> {
  __$VisitorModelCopyWithImpl(this._self, this._then);

  final _VisitorModel _self;
  final $Res Function(_VisitorModel) _then;

/// Create a copy of VisitorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nickname = null,Object? avatar = freezed,Object? visitTime = freezed,Object? isFollowed = null,}) {
  return _then(_VisitorModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,visitTime: freezed == visitTime ? _self.visitTime : visitTime // ignore: cast_nullable_to_non_nullable
as String?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
