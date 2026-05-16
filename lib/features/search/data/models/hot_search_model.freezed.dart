// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hot_search_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HotSearchModel {

 int get id; String get keyword;@JsonKey(name: 'search_count') int get searchCount;
/// Create a copy of HotSearchModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotSearchModelCopyWith<HotSearchModel> get copyWith => _$HotSearchModelCopyWithImpl<HotSearchModel>(this as HotSearchModel, _$identity);

  /// Serializes this HotSearchModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HotSearchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.searchCount, searchCount) || other.searchCount == searchCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,keyword,searchCount);

@override
String toString() {
  return 'HotSearchModel(id: $id, keyword: $keyword, searchCount: $searchCount)';
}


}

/// @nodoc
abstract mixin class $HotSearchModelCopyWith<$Res>  {
  factory $HotSearchModelCopyWith(HotSearchModel value, $Res Function(HotSearchModel) _then) = _$HotSearchModelCopyWithImpl;
@useResult
$Res call({
 int id, String keyword,@JsonKey(name: 'search_count') int searchCount
});




}
/// @nodoc
class _$HotSearchModelCopyWithImpl<$Res>
    implements $HotSearchModelCopyWith<$Res> {
  _$HotSearchModelCopyWithImpl(this._self, this._then);

  final HotSearchModel _self;
  final $Res Function(HotSearchModel) _then;

/// Create a copy of HotSearchModel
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


/// Adds pattern-matching-related methods to [HotSearchModel].
extension HotSearchModelPatterns on HotSearchModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HotSearchModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HotSearchModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HotSearchModel value)  $default,){
final _that = this;
switch (_that) {
case _HotSearchModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HotSearchModel value)?  $default,){
final _that = this;
switch (_that) {
case _HotSearchModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String keyword, @JsonKey(name: 'search_count')  int searchCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HotSearchModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String keyword, @JsonKey(name: 'search_count')  int searchCount)  $default,) {final _that = this;
switch (_that) {
case _HotSearchModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String keyword, @JsonKey(name: 'search_count')  int searchCount)?  $default,) {final _that = this;
switch (_that) {
case _HotSearchModel() when $default != null:
return $default(_that.id,_that.keyword,_that.searchCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HotSearchModel extends HotSearchModel {
  const _HotSearchModel({required this.id, required this.keyword, @JsonKey(name: 'search_count') this.searchCount = 0}): super._();
  factory _HotSearchModel.fromJson(Map<String, dynamic> json) => _$HotSearchModelFromJson(json);

@override final  int id;
@override final  String keyword;
@override@JsonKey(name: 'search_count') final  int searchCount;

/// Create a copy of HotSearchModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotSearchModelCopyWith<_HotSearchModel> get copyWith => __$HotSearchModelCopyWithImpl<_HotSearchModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HotSearchModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HotSearchModel&&(identical(other.id, id) || other.id == id)&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.searchCount, searchCount) || other.searchCount == searchCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,keyword,searchCount);

@override
String toString() {
  return 'HotSearchModel(id: $id, keyword: $keyword, searchCount: $searchCount)';
}


}

/// @nodoc
abstract mixin class _$HotSearchModelCopyWith<$Res> implements $HotSearchModelCopyWith<$Res> {
  factory _$HotSearchModelCopyWith(_HotSearchModel value, $Res Function(_HotSearchModel) _then) = __$HotSearchModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String keyword,@JsonKey(name: 'search_count') int searchCount
});




}
/// @nodoc
class __$HotSearchModelCopyWithImpl<$Res>
    implements _$HotSearchModelCopyWith<$Res> {
  __$HotSearchModelCopyWithImpl(this._self, this._then);

  final _HotSearchModel _self;
  final $Res Function(_HotSearchModel) _then;

/// Create a copy of HotSearchModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? keyword = null,Object? searchCount = null,}) {
  return _then(_HotSearchModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,searchCount: null == searchCount ? _self.searchCount : searchCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
