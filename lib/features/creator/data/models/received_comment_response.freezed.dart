// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'received_comment_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReceivedCommentListResponse {

 List<ReceivedComment> get list; int get total; int get page;@JsonKey(name: 'page_size') int get pageSize;
/// Create a copy of ReceivedCommentListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceivedCommentListResponseCopyWith<ReceivedCommentListResponse> get copyWith => _$ReceivedCommentListResponseCopyWithImpl<ReceivedCommentListResponse>(this as ReceivedCommentListResponse, _$identity);

  /// Serializes this ReceivedCommentListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceivedCommentListResponse&&const DeepCollectionEquality().equals(other.list, list)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(list),total,page,pageSize);

@override
String toString() {
  return 'ReceivedCommentListResponse(list: $list, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class $ReceivedCommentListResponseCopyWith<$Res>  {
  factory $ReceivedCommentListResponseCopyWith(ReceivedCommentListResponse value, $Res Function(ReceivedCommentListResponse) _then) = _$ReceivedCommentListResponseCopyWithImpl;
@useResult
$Res call({
 List<ReceivedComment> list, int total, int page,@JsonKey(name: 'page_size') int pageSize
});




}
/// @nodoc
class _$ReceivedCommentListResponseCopyWithImpl<$Res>
    implements $ReceivedCommentListResponseCopyWith<$Res> {
  _$ReceivedCommentListResponseCopyWithImpl(this._self, this._then);

  final ReceivedCommentListResponse _self;
  final $Res Function(ReceivedCommentListResponse) _then;

/// Create a copy of ReceivedCommentListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? list = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_self.copyWith(
list: null == list ? _self.list : list // ignore: cast_nullable_to_non_nullable
as List<ReceivedComment>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReceivedCommentListResponse].
extension ReceivedCommentListResponsePatterns on ReceivedCommentListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceivedCommentListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceivedCommentListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceivedCommentListResponse value)  $default,){
final _that = this;
switch (_that) {
case _ReceivedCommentListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceivedCommentListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ReceivedCommentListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ReceivedComment> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceivedCommentListResponse() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ReceivedComment> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _ReceivedCommentListResponse():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ReceivedComment> list,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _ReceivedCommentListResponse() when $default != null:
return $default(_that.list,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReceivedCommentListResponse implements ReceivedCommentListResponse {
  const _ReceivedCommentListResponse({required final  List<ReceivedComment> list, required this.total, required this.page, @JsonKey(name: 'page_size') required this.pageSize}): _list = list;
  factory _ReceivedCommentListResponse.fromJson(Map<String, dynamic> json) => _$ReceivedCommentListResponseFromJson(json);

 final  List<ReceivedComment> _list;
@override List<ReceivedComment> get list {
  if (_list is EqualUnmodifiableListView) return _list;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_list);
}

@override final  int total;
@override final  int page;
@override@JsonKey(name: 'page_size') final  int pageSize;

/// Create a copy of ReceivedCommentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceivedCommentListResponseCopyWith<_ReceivedCommentListResponse> get copyWith => __$ReceivedCommentListResponseCopyWithImpl<_ReceivedCommentListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceivedCommentListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceivedCommentListResponse&&const DeepCollectionEquality().equals(other._list, _list)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_list),total,page,pageSize);

@override
String toString() {
  return 'ReceivedCommentListResponse(list: $list, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$ReceivedCommentListResponseCopyWith<$Res> implements $ReceivedCommentListResponseCopyWith<$Res> {
  factory _$ReceivedCommentListResponseCopyWith(_ReceivedCommentListResponse value, $Res Function(_ReceivedCommentListResponse) _then) = __$ReceivedCommentListResponseCopyWithImpl;
@override @useResult
$Res call({
 List<ReceivedComment> list, int total, int page,@JsonKey(name: 'page_size') int pageSize
});




}
/// @nodoc
class __$ReceivedCommentListResponseCopyWithImpl<$Res>
    implements _$ReceivedCommentListResponseCopyWith<$Res> {
  __$ReceivedCommentListResponseCopyWithImpl(this._self, this._then);

  final _ReceivedCommentListResponse _self;
  final $Res Function(_ReceivedCommentListResponse) _then;

/// Create a copy of ReceivedCommentListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? list = null,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_ReceivedCommentListResponse(
list: null == list ? _self._list : list // ignore: cast_nullable_to_non_nullable
as List<ReceivedComment>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
