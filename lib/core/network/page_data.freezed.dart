// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'page_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PageData<T> {

/// 数据列表
 List<T> get list;/// 总数
 int get total;/// 当前页
 int get page;/// 每页数量
@JsonKey(name: 'page_size') int get pageSize;
/// Create a copy of PageData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PageDataCopyWith<T, PageData<T>> get copyWith => _$PageDataCopyWithImpl<T, PageData<T>>(this as PageData<T>, _$identity);

  /// Serializes this PageData to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PageData<T>&&const DeepCollectionEquality().equals(other.list, list)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(list),total,page,pageSize);

@override
String toString() {
  return 'PageData<$T>(list: $list, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class $PageDataCopyWith<T,$Res>  {
  factory $PageDataCopyWith(PageData<T> value, $Res Function(PageData<T>) _then) = _$PageDataCopyWithImpl;
@useResult
$Res call({
 List<T> list, int total, int page,@JsonKey(name: 'page_size') int pageSize
});




}
/// @nodoc
class _$PageDataCopyWithImpl<T,$Res>
    implements $PageDataCopyWith<T, $Res> {
  _$PageDataCopyWithImpl(this._self, this._then);

  final PageData<T> _self;
  final $Res Function(PageData<T>) _then;

/// Create a copy of PageData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? list = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_self.copyWith(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<T>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PageData].
extension PageDataPatterns<T> on PageData<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PageData<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PageData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PageData<T> value)  $default,){
final _that = this;
switch (_that) {
case _PageData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PageData<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PageData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PageData() when $default != null:
return $default(_that.list,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _PageData():
return $default(_that.list,_that.total,_that.page,_that.pageSize);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _PageData() when $default != null:
return $default(_that.list,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)

class _PageData<T> extends PageData<T> {
  const _PageData({required final  List<T> list, required this.total, required this.page, @JsonKey(name: 'page_size') required this.pageSize}): _list = list,super._();
  factory _PageData.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$PageDataFromJson(json,fromJsonT);

/// 数据列表
 final  List<T> _list;
/// 数据列表
@override List<T> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}

/// 总数
@override final  int total;
/// 当前页
@override final  int page;
/// 每页数量
@override@JsonKey(name: 'page_size') final  int pageSize;

/// Create a copy of PageData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageDataCopyWith<T, _PageData<T>> get copyWith => __$PageDataCopyWithImpl<T, _PageData<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$PageDataToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageData<T>&&const DeepCollectionEquality().equals(other._list, _list)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_list),total,page,pageSize);

@override
String toString() {
  return 'PageData<$T>(list: $list, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$PageDataCopyWith<T,$Res> implements $PageDataCopyWith<T, $Res> {
  factory _$PageDataCopyWith(_PageData<T> value, $Res Function(_PageData<T>) _then) = __$PageDataCopyWithImpl;
@override @useResult
$Res call({
 List<T> list, int total, int page,@JsonKey(name: 'page_size') int pageSize
});




}
/// @nodoc
class __$PageDataCopyWithImpl<T,$Res>
    implements _$PageDataCopyWith<T, $Res> {
  __$PageDataCopyWithImpl(this._self, this._then);

  final _PageData<T> _self;
  final $Res Function(_PageData<T>) _then;

/// Create a copy of PageData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? list = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_PageData<T>(
list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<T>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
