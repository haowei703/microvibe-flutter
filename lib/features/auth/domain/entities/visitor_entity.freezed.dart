// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visitor_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitorEntity {

 int get id; String get nickname; String? get avatar; DateTime? get visitTime; bool get isFollowed;
/// Create a copy of VisitorEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitorEntityCopyWith<VisitorEntity> get copyWith => _$VisitorEntityCopyWithImpl<VisitorEntity>(this as VisitorEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitorEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.visitTime, visitTime) || other.visitTime == visitTime)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}


@override
int get hashCode => Object.hash(runtimeType,id,nickname,avatar,visitTime,isFollowed);

@override
String toString() {
  return 'VisitorEntity(id: $id, nickname: $nickname, avatar: $avatar, visitTime: $visitTime, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class $VisitorEntityCopyWith<$Res>  {
  factory $VisitorEntityCopyWith(VisitorEntity value, $Res Function(VisitorEntity) _then) = _$VisitorEntityCopyWithImpl;
@useResult
$Res call({
 int id, String nickname, String? avatar, DateTime? visitTime, bool isFollowed
});




}
/// @nodoc
class _$VisitorEntityCopyWithImpl<$Res>
    implements $VisitorEntityCopyWith<$Res> {
  _$VisitorEntityCopyWithImpl(this._self, this._then);

  final VisitorEntity _self;
  final $Res Function(VisitorEntity) _then;

/// Create a copy of VisitorEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nickname = null,Object? avatar = freezed,Object? visitTime = freezed,Object? isFollowed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,visitTime: freezed == visitTime ? _self.visitTime : visitTime // ignore: cast_nullable_to_non_nullable
as DateTime?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitorEntity].
extension VisitorEntityPatterns on VisitorEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitorEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitorEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitorEntity value)  $default,){
final _that = this;
switch (_that) {
case _VisitorEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitorEntity value)?  $default,){
final _that = this;
switch (_that) {
case _VisitorEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String nickname,  String? avatar,  DateTime? visitTime,  bool isFollowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitorEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String nickname,  String? avatar,  DateTime? visitTime,  bool isFollowed)  $default,) {final _that = this;
switch (_that) {
case _VisitorEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String nickname,  String? avatar,  DateTime? visitTime,  bool isFollowed)?  $default,) {final _that = this;
switch (_that) {
case _VisitorEntity() when $default != null:
return $default(_that.id,_that.nickname,_that.avatar,_that.visitTime,_that.isFollowed);case _:
  return null;

}
}

}

/// @nodoc


class _VisitorEntity implements VisitorEntity {
  const _VisitorEntity({required this.id, this.nickname = '', this.avatar, this.visitTime, this.isFollowed = false});
  

@override final  int id;
@override@JsonKey() final  String nickname;
@override final  String? avatar;
@override final  DateTime? visitTime;
@override@JsonKey() final  bool isFollowed;

/// Create a copy of VisitorEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitorEntityCopyWith<_VisitorEntity> get copyWith => __$VisitorEntityCopyWithImpl<_VisitorEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitorEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.visitTime, visitTime) || other.visitTime == visitTime)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}


@override
int get hashCode => Object.hash(runtimeType,id,nickname,avatar,visitTime,isFollowed);

@override
String toString() {
  return 'VisitorEntity(id: $id, nickname: $nickname, avatar: $avatar, visitTime: $visitTime, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class _$VisitorEntityCopyWith<$Res> implements $VisitorEntityCopyWith<$Res> {
  factory _$VisitorEntityCopyWith(_VisitorEntity value, $Res Function(_VisitorEntity) _then) = __$VisitorEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String nickname, String? avatar, DateTime? visitTime, bool isFollowed
});




}
/// @nodoc
class __$VisitorEntityCopyWithImpl<$Res>
    implements _$VisitorEntityCopyWith<$Res> {
  __$VisitorEntityCopyWithImpl(this._self, this._then);

  final _VisitorEntity _self;
  final $Res Function(_VisitorEntity) _then;

/// Create a copy of VisitorEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nickname = null,Object? avatar = freezed,Object? visitTime = freezed,Object? isFollowed = null,}) {
  return _then(_VisitorEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,visitTime: freezed == visitTime ? _self.visitTime : visitTime // ignore: cast_nullable_to_non_nullable
as DateTime?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
