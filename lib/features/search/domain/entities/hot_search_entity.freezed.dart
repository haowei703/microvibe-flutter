// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hot_search_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HotSearchEntity {

 int get id; String get keyword; int get searchCount;
/// Create a copy of HotSearchEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotSearchEntityCopyWith<HotSearchEntity> get copyWith => _$HotSearchEntityCopyWithImpl<HotSearchEntity>(this as HotSearchEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HotSearchEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.searchCount, searchCount) || other.searchCount == searchCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,keyword,searchCount);

@override
String toString() {
  return 'HotSearchEntity(id: $id, keyword: $keyword, searchCount: $searchCount)';
}


}

/// @nodoc
abstract mixin class $HotSearchEntityCopyWith<$Res>  {
  factory $HotSearchEntityCopyWith(HotSearchEntity value, $Res Function(HotSearchEntity) _then) = _$HotSearchEntityCopyWithImpl;
@useResult
$Res call({
 int id, String keyword, int searchCount
});




}
/// @nodoc
class _$HotSearchEntityCopyWithImpl<$Res>
    implements $HotSearchEntityCopyWith<$Res> {
  _$HotSearchEntityCopyWithImpl(this._self, this._then);

  final HotSearchEntity _self;
  final $Res Function(HotSearchEntity) _then;

/// Create a copy of HotSearchEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? keyword = null,Object? searchCount = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,searchCount: null == searchCount ? _self.searchCount : searchCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HotSearchEntity].
extension HotSearchEntityPatterns on HotSearchEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HotSearchEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HotSearchEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HotSearchEntity value)  $default,){
final _that = this;
switch (_that) {
case _HotSearchEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HotSearchEntity value)?  $default,){
final _that = this;
switch (_that) {
case _HotSearchEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String keyword,  int searchCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HotSearchEntity() when $default != null:
return $default(_that.id,_that.keyword,_that.searchCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String keyword,  int searchCount)  $default,) {final _that = this;
switch (_that) {
case _HotSearchEntity():
return $default(_that.id,_that.keyword,_that.searchCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String keyword,  int searchCount)?  $default,) {final _that = this;
switch (_that) {
case _HotSearchEntity() when $default != null:
return $default(_that.id,_that.keyword,_that.searchCount);case _:
  return null;

}
}

}

/// @nodoc


class _HotSearchEntity implements HotSearchEntity {
  const _HotSearchEntity({required this.id, required this.keyword, required this.searchCount});
  

@override final  int id;
@override final  String keyword;
@override final  int searchCount;

/// Create a copy of HotSearchEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotSearchEntityCopyWith<_HotSearchEntity> get copyWith => __$HotSearchEntityCopyWithImpl<_HotSearchEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HotSearchEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.searchCount, searchCount) || other.searchCount == searchCount));
}


@override
int get hashCode => Object.hash(runtimeType,id,keyword,searchCount);

@override
String toString() {
  return 'HotSearchEntity(id: $id, keyword: $keyword, searchCount: $searchCount)';
}


}

/// @nodoc
abstract mixin class _$HotSearchEntityCopyWith<$Res> implements $HotSearchEntityCopyWith<$Res> {
  factory _$HotSearchEntityCopyWith(_HotSearchEntity value, $Res Function(_HotSearchEntity) _then) = __$HotSearchEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String keyword, int searchCount
});




}
/// @nodoc
class __$HotSearchEntityCopyWithImpl<$Res>
    implements _$HotSearchEntityCopyWith<$Res> {
  __$HotSearchEntityCopyWithImpl(this._self, this._then);

  final _HotSearchEntity _self;
  final $Res Function(_HotSearchEntity) _then;

/// Create a copy of HotSearchEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? keyword = null,Object? searchCount = null,}) {
  return _then(_HotSearchEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,searchCount: null == searchCount ? _self.searchCount : searchCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
