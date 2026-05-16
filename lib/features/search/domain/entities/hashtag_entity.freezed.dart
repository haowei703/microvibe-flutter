// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hashtag_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HashtagEntity {

 int get id; String get name; String? get description; int get viewCount; int get videoCount;
/// Create a copy of HashtagEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HashtagEntityCopyWith<HashtagEntity> get copyWith => _$HashtagEntityCopyWithImpl<HashtagEntity>(this as HashtagEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HashtagEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,viewCount,videoCount);

@override
String toString() {
  return 'HashtagEntity(id: $id, name: $name, description: $description, viewCount: $viewCount, videoCount: $videoCount)';
}


}

/// @nodoc
abstract mixin class $HashtagEntityCopyWith<$Res>  {
  factory $HashtagEntityCopyWith(HashtagEntity value, $Res Function(HashtagEntity) _then) = _$HashtagEntityCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? description, int viewCount, int videoCount
});




}
/// @nodoc
class _$HashtagEntityCopyWithImpl<$Res>
    implements $HashtagEntityCopyWith<$Res> {
  _$HashtagEntityCopyWithImpl(this._self, this._then);

  final HashtagEntity _self;
  final $Res Function(HashtagEntity) _then;

/// Create a copy of HashtagEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? viewCount = null,Object? videoCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,videoCount: null == videoCount ? _self.videoCount : videoCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HashtagEntity].
extension HashtagEntityPatterns on HashtagEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HashtagEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HashtagEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HashtagEntity value)  $default,){
final _that = this;
switch (_that) {
case _HashtagEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HashtagEntity value)?  $default,){
final _that = this;
switch (_that) {
case _HashtagEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  int viewCount,  int videoCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HashtagEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.viewCount,_that.videoCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  int viewCount,  int videoCount)  $default,) {final _that = this;
switch (_that) {
case _HashtagEntity():
return $default(_that.id,_that.name,_that.description,_that.viewCount,_that.videoCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? description,  int viewCount,  int videoCount)?  $default,) {final _that = this;
switch (_that) {
case _HashtagEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.viewCount,_that.videoCount);case _:
  return null;

}
}

}

/// @nodoc


class _HashtagEntity implements HashtagEntity {
  const _HashtagEntity({required this.id, required this.name, this.description, required this.viewCount, required this.videoCount});
  

@override final  int id;
@override final  String name;
@override final  String? description;
@override final  int viewCount;
@override final  int videoCount;

/// Create a copy of HashtagEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HashtagEntityCopyWith<_HashtagEntity> get copyWith => __$HashtagEntityCopyWithImpl<_HashtagEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HashtagEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,description,viewCount,videoCount);

@override
String toString() {
  return 'HashtagEntity(id: $id, name: $name, description: $description, viewCount: $viewCount, videoCount: $videoCount)';
}


}

/// @nodoc
abstract mixin class _$HashtagEntityCopyWith<$Res> implements $HashtagEntityCopyWith<$Res> {
  factory _$HashtagEntityCopyWith(_HashtagEntity value, $Res Function(_HashtagEntity) _then) = __$HashtagEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? description, int viewCount, int videoCount
});




}
/// @nodoc
class __$HashtagEntityCopyWithImpl<$Res>
    implements _$HashtagEntityCopyWith<$Res> {
  __$HashtagEntityCopyWithImpl(this._self, this._then);

  final _HashtagEntity _self;
  final $Res Function(_HashtagEntity) _then;

/// Create a copy of HashtagEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? viewCount = null,Object? videoCount = null,}) {
  return _then(_HashtagEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,videoCount: null == videoCount ? _self.videoCount : videoCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
