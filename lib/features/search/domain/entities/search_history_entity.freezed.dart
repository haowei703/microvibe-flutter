// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_history_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchHistoryEntity {

 int get id; int get userId; String get keyword; String get category; DateTime get createdAt;
/// Create a copy of SearchHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchHistoryEntityCopyWith<SearchHistoryEntity> get copyWith => _$SearchHistoryEntityCopyWithImpl<SearchHistoryEntity>(this as SearchHistoryEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchHistoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.category, category) || other.category == category)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,userId,keyword,category,createdAt);

@override
String toString() {
  return 'SearchHistoryEntity(id: $id, userId: $userId, keyword: $keyword, category: $category, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SearchHistoryEntityCopyWith<$Res>  {
  factory $SearchHistoryEntityCopyWith(SearchHistoryEntity value, $Res Function(SearchHistoryEntity) _then) = _$SearchHistoryEntityCopyWithImpl;
@useResult
$Res call({
 int id, int userId, String keyword, String category, DateTime createdAt
});




}
/// @nodoc
class _$SearchHistoryEntityCopyWithImpl<$Res>
    implements $SearchHistoryEntityCopyWith<$Res> {
  _$SearchHistoryEntityCopyWithImpl(this._self, this._then);

  final SearchHistoryEntity _self;
  final $Res Function(SearchHistoryEntity) _then;

/// Create a copy of SearchHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? keyword = null,Object? category = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchHistoryEntity].
extension SearchHistoryEntityPatterns on SearchHistoryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchHistoryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchHistoryEntity value)  $default,){
final _that = this;
switch (_that) {
case _SearchHistoryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchHistoryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SearchHistoryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int userId,  String keyword,  String category,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchHistoryEntity() when $default != null:
return $default(_that.id,_that.userId,_that.keyword,_that.category,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int userId,  String keyword,  String category,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SearchHistoryEntity():
return $default(_that.id,_that.userId,_that.keyword,_that.category,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int userId,  String keyword,  String category,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SearchHistoryEntity() when $default != null:
return $default(_that.id,_that.userId,_that.keyword,_that.category,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _SearchHistoryEntity implements SearchHistoryEntity {
  const _SearchHistoryEntity({required this.id, required this.userId, required this.keyword, required this.category, required this.createdAt});
  

@override final  int id;
@override final  int userId;
@override final  String keyword;
@override final  String category;
@override final  DateTime createdAt;

/// Create a copy of SearchHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchHistoryEntityCopyWith<_SearchHistoryEntity> get copyWith => __$SearchHistoryEntityCopyWithImpl<_SearchHistoryEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchHistoryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.category, category) || other.category == category)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,userId,keyword,category,createdAt);

@override
String toString() {
  return 'SearchHistoryEntity(id: $id, userId: $userId, keyword: $keyword, category: $category, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SearchHistoryEntityCopyWith<$Res> implements $SearchHistoryEntityCopyWith<$Res> {
  factory _$SearchHistoryEntityCopyWith(_SearchHistoryEntity value, $Res Function(_SearchHistoryEntity) _then) = __$SearchHistoryEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int userId, String keyword, String category, DateTime createdAt
});




}
/// @nodoc
class __$SearchHistoryEntityCopyWithImpl<$Res>
    implements _$SearchHistoryEntityCopyWith<$Res> {
  __$SearchHistoryEntityCopyWithImpl(this._self, this._then);

  final _SearchHistoryEntity _self;
  final $Res Function(_SearchHistoryEntity) _then;

/// Create a copy of SearchHistoryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? keyword = null,Object? category = null,Object? createdAt = null,}) {
  return _then(_SearchHistoryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
