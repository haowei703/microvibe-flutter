// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hashtag_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HashtagModel {

 int get id; String get name; String? get description;@JsonKey(name: 'view_count') int get viewCount;@JsonKey(name: 'video_count') int get videoCount;
/// Create a copy of HashtagModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HashtagModelCopyWith<HashtagModel> get copyWith => _$HashtagModelCopyWithImpl<HashtagModel>(this as HashtagModel, _$identity);

  /// Serializes this HashtagModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HashtagModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,viewCount,videoCount);

@override
String toString() {
  return 'HashtagModel(id: $id, name: $name, description: $description, viewCount: $viewCount, videoCount: $videoCount)';
}


}

/// @nodoc
abstract mixin class $HashtagModelCopyWith<$Res>  {
  factory $HashtagModelCopyWith(HashtagModel value, $Res Function(HashtagModel) _then) = _$HashtagModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? description,@JsonKey(name: 'view_count') int viewCount,@JsonKey(name: 'video_count') int videoCount
});




}
/// @nodoc
class _$HashtagModelCopyWithImpl<$Res>
    implements $HashtagModelCopyWith<$Res> {
  _$HashtagModelCopyWithImpl(this._self, this._then);

  final HashtagModel _self;
  final $Res Function(HashtagModel) _then;

/// Create a copy of HashtagModel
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


/// Adds pattern-matching-related methods to [HashtagModel].
extension HashtagModelPatterns on HashtagModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HashtagModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HashtagModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HashtagModel value)  $default,){
final _that = this;
switch (_that) {
case _HashtagModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HashtagModel value)?  $default,){
final _that = this;
switch (_that) {
case _HashtagModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? description, @JsonKey(name: 'view_count')  int viewCount, @JsonKey(name: 'video_count')  int videoCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HashtagModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? description, @JsonKey(name: 'view_count')  int viewCount, @JsonKey(name: 'video_count')  int videoCount)  $default,) {final _that = this;
switch (_that) {
case _HashtagModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? description, @JsonKey(name: 'view_count')  int viewCount, @JsonKey(name: 'video_count')  int videoCount)?  $default,) {final _that = this;
switch (_that) {
case _HashtagModel() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.viewCount,_that.videoCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HashtagModel extends HashtagModel {
  const _HashtagModel({required this.id, required this.name, this.description, @JsonKey(name: 'view_count') this.viewCount = 0, @JsonKey(name: 'video_count') this.videoCount = 0}): super._();
  factory _HashtagModel.fromJson(Map<String, dynamic> json) => _$HashtagModelFromJson(json);

@override final  int id;
@override final  String name;
@override final  String? description;
@override@JsonKey(name: 'view_count') final  int viewCount;
@override@JsonKey(name: 'video_count') final  int videoCount;

/// Create a copy of HashtagModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HashtagModelCopyWith<_HashtagModel> get copyWith => __$HashtagModelCopyWithImpl<_HashtagModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HashtagModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HashtagModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,viewCount,videoCount);

@override
String toString() {
  return 'HashtagModel(id: $id, name: $name, description: $description, viewCount: $viewCount, videoCount: $videoCount)';
}


}

/// @nodoc
abstract mixin class _$HashtagModelCopyWith<$Res> implements $HashtagModelCopyWith<$Res> {
  factory _$HashtagModelCopyWith(_HashtagModel value, $Res Function(_HashtagModel) _then) = __$HashtagModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? description,@JsonKey(name: 'view_count') int viewCount,@JsonKey(name: 'video_count') int videoCount
});




}
/// @nodoc
class __$HashtagModelCopyWithImpl<$Res>
    implements _$HashtagModelCopyWith<$Res> {
  __$HashtagModelCopyWithImpl(this._self, this._then);

  final _HashtagModel _self;
  final $Res Function(_HashtagModel) _then;

/// Create a copy of HashtagModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? viewCount = null,Object? videoCount = null,}) {
  return _then(_HashtagModel(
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
