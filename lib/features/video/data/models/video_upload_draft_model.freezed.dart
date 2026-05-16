// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_upload_draft_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoUploadDraftModel {

 String? get videoPath; String? get title; String? get description; int? get categoryId; String? get tags; bool? get isPublic; bool? get allowComment; DateTime? get savedAt;
/// Create a copy of VideoUploadDraftModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoUploadDraftModelCopyWith<VideoUploadDraftModel> get copyWith => _$VideoUploadDraftModelCopyWithImpl<VideoUploadDraftModel>(this as VideoUploadDraftModel, _$identity);

  /// Serializes this VideoUploadDraftModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoUploadDraftModel&&(identical(other.videoPath, videoPath) || other.videoPath == videoPath)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,videoPath,title,description,categoryId,tags,isPublic,allowComment,savedAt);

@override
String toString() {
  return 'VideoUploadDraftModel(videoPath: $videoPath, title: $title, description: $description, categoryId: $categoryId, tags: $tags, isPublic: $isPublic, allowComment: $allowComment, savedAt: $savedAt)';
}


}

/// @nodoc
abstract mixin class $VideoUploadDraftModelCopyWith<$Res>  {
  factory $VideoUploadDraftModelCopyWith(VideoUploadDraftModel value, $Res Function(VideoUploadDraftModel) _then) = _$VideoUploadDraftModelCopyWithImpl;
@useResult
$Res call({
 String? videoPath, String? title, String? description, int? categoryId, String? tags, bool? isPublic, bool? allowComment, DateTime? savedAt
});




}
/// @nodoc
class _$VideoUploadDraftModelCopyWithImpl<$Res>
    implements $VideoUploadDraftModelCopyWith<$Res> {
  _$VideoUploadDraftModelCopyWithImpl(this._self, this._then);

  final VideoUploadDraftModel _self;
  final $Res Function(VideoUploadDraftModel) _then;

/// Create a copy of VideoUploadDraftModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? videoPath = freezed,Object? title = freezed,Object? description = freezed,Object? categoryId = freezed,Object? tags = freezed,Object? isPublic = freezed,Object? allowComment = freezed,Object? savedAt = freezed,}) {
  return _then(_self.copyWith(
videoPath: freezed == videoPath ? _self.videoPath : videoPath // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String?,isPublic: freezed == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool?,allowComment: freezed == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoUploadDraftModel].
extension VideoUploadDraftModelPatterns on VideoUploadDraftModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoUploadDraftModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoUploadDraftModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoUploadDraftModel value)  $default,){
final _that = this;
switch (_that) {
case _VideoUploadDraftModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoUploadDraftModel value)?  $default,){
final _that = this;
switch (_that) {
case _VideoUploadDraftModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? videoPath,  String? title,  String? description,  int? categoryId,  String? tags,  bool? isPublic,  bool? allowComment,  DateTime? savedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoUploadDraftModel() when $default != null:
return $default(_that.videoPath,_that.title,_that.description,_that.categoryId,_that.tags,_that.isPublic,_that.allowComment,_that.savedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? videoPath,  String? title,  String? description,  int? categoryId,  String? tags,  bool? isPublic,  bool? allowComment,  DateTime? savedAt)  $default,) {final _that = this;
switch (_that) {
case _VideoUploadDraftModel():
return $default(_that.videoPath,_that.title,_that.description,_that.categoryId,_that.tags,_that.isPublic,_that.allowComment,_that.savedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? videoPath,  String? title,  String? description,  int? categoryId,  String? tags,  bool? isPublic,  bool? allowComment,  DateTime? savedAt)?  $default,) {final _that = this;
switch (_that) {
case _VideoUploadDraftModel() when $default != null:
return $default(_that.videoPath,_that.title,_that.description,_that.categoryId,_that.tags,_that.isPublic,_that.allowComment,_that.savedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VideoUploadDraftModel extends VideoUploadDraftModel {
  const _VideoUploadDraftModel({this.videoPath, this.title, this.description, this.categoryId, this.tags, this.isPublic, this.allowComment, this.savedAt}): super._();
  factory _VideoUploadDraftModel.fromJson(Map<String, dynamic> json) => _$VideoUploadDraftModelFromJson(json);

@override final  String? videoPath;
@override final  String? title;
@override final  String? description;
@override final  int? categoryId;
@override final  String? tags;
@override final  bool? isPublic;
@override final  bool? allowComment;
@override final  DateTime? savedAt;

/// Create a copy of VideoUploadDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoUploadDraftModelCopyWith<_VideoUploadDraftModel> get copyWith => __$VideoUploadDraftModelCopyWithImpl<_VideoUploadDraftModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoUploadDraftModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoUploadDraftModel&&(identical(other.videoPath, videoPath) || other.videoPath == videoPath)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,videoPath,title,description,categoryId,tags,isPublic,allowComment,savedAt);

@override
String toString() {
  return 'VideoUploadDraftModel(videoPath: $videoPath, title: $title, description: $description, categoryId: $categoryId, tags: $tags, isPublic: $isPublic, allowComment: $allowComment, savedAt: $savedAt)';
}


}

/// @nodoc
abstract mixin class _$VideoUploadDraftModelCopyWith<$Res> implements $VideoUploadDraftModelCopyWith<$Res> {
  factory _$VideoUploadDraftModelCopyWith(_VideoUploadDraftModel value, $Res Function(_VideoUploadDraftModel) _then) = __$VideoUploadDraftModelCopyWithImpl;
@override @useResult
$Res call({
 String? videoPath, String? title, String? description, int? categoryId, String? tags, bool? isPublic, bool? allowComment, DateTime? savedAt
});




}
/// @nodoc
class __$VideoUploadDraftModelCopyWithImpl<$Res>
    implements _$VideoUploadDraftModelCopyWith<$Res> {
  __$VideoUploadDraftModelCopyWithImpl(this._self, this._then);

  final _VideoUploadDraftModel _self;
  final $Res Function(_VideoUploadDraftModel) _then;

/// Create a copy of VideoUploadDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? videoPath = freezed,Object? title = freezed,Object? description = freezed,Object? categoryId = freezed,Object? tags = freezed,Object? isPublic = freezed,Object? allowComment = freezed,Object? savedAt = freezed,}) {
  return _then(_VideoUploadDraftModel(
videoPath: freezed == videoPath ? _self.videoPath : videoPath // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String?,isPublic: freezed == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool?,allowComment: freezed == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool?,savedAt: freezed == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
