// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_video_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatorVideoListResponse {

 List<CreatorVideo> get list; int get total; int get page;@JsonKey(name: 'page_size') int get pageSize;
/// Create a copy of CreatorVideoListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorVideoListResponseCopyWith<CreatorVideoListResponse> get copyWith => _$CreatorVideoListResponseCopyWithImpl<CreatorVideoListResponse>(this as CreatorVideoListResponse, _$identity);

  /// Serializes this CreatorVideoListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorVideoListResponse&&const DeepCollectionEquality().equals(other.list, list)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(list),total,page,pageSize);

@override
String toString() {
  return 'CreatorVideoListResponse(list: $list, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class $CreatorVideoListResponseCopyWith<$Res>  {
  factory $CreatorVideoListResponseCopyWith(CreatorVideoListResponse value, $Res Function(CreatorVideoListResponse) _then) = _$CreatorVideoListResponseCopyWithImpl;
@useResult
$Res call({
 List<CreatorVideo> list, int total, int page,@JsonKey(name: 'page_size') int pageSize
});




}
/// @nodoc
class _$CreatorVideoListResponseCopyWithImpl<$Res>
    implements $CreatorVideoListResponseCopyWith<$Res> {
  _$CreatorVideoListResponseCopyWithImpl(this._self, this._then);

  final CreatorVideoListResponse _self;
  final $Res Function(CreatorVideoListResponse) _then;

/// Create a copy of CreatorVideoListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? list = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_self.copyWith(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<CreatorVideo>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorVideoListResponse].
extension CreatorVideoListResponsePatterns on CreatorVideoListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorVideoListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorVideoListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorVideoListResponse value)  $default,){
final _that = this;
switch (_that) {
case _CreatorVideoListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorVideoListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorVideoListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CreatorVideo> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorVideoListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CreatorVideo> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _CreatorVideoListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CreatorVideo> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _CreatorVideoListResponse() when $default != null:
return $default(_that.list,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatorVideoListResponse implements CreatorVideoListResponse {
  const _CreatorVideoListResponse({required final  List<CreatorVideo> list, required this.total, required this.page, @JsonKey(name: 'page_size') required this.pageSize}): _list = list;
  factory _CreatorVideoListResponse.fromJson(Map<String, dynamic> json) => _$CreatorVideoListResponseFromJson(json);

 final  List<CreatorVideo> _list;
@override List<CreatorVideo> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}

@override final  int total;
@override final  int page;
@override@JsonKey(name: 'page_size') final  int pageSize;

/// Create a copy of CreatorVideoListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorVideoListResponseCopyWith<_CreatorVideoListResponse> get copyWith => __$CreatorVideoListResponseCopyWithImpl<_CreatorVideoListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorVideoListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorVideoListResponse&&const DeepCollectionEquality().equals(other._list, _list)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_list),total,page,pageSize);

@override
String toString() {
  return 'CreatorVideoListResponse(list: $list, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$CreatorVideoListResponseCopyWith<$Res> implements $CreatorVideoListResponseCopyWith<$Res> {
  factory _$CreatorVideoListResponseCopyWith(_CreatorVideoListResponse value, $Res Function(_CreatorVideoListResponse) _then) = __$CreatorVideoListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<CreatorVideo> list, int total, int page,@JsonKey(name: 'page_size') int pageSize
});




}
/// @nodoc
class __$CreatorVideoListResponseCopyWithImpl<$Res>
    implements _$CreatorVideoListResponseCopyWith<$Res> {
  __$CreatorVideoListResponseCopyWithImpl(this._self, this._then);

  final _CreatorVideoListResponse _self;
  final $Res Function(_CreatorVideoListResponse) _then;

/// Create a copy of CreatorVideoListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? list = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_CreatorVideoListResponse(
list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<CreatorVideo>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
