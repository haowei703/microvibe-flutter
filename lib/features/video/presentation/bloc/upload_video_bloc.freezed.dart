// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_video_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UploadVideoEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadVideoEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadVideoEvent()';
}


}

/// @nodoc
class $UploadVideoEventCopyWith<$Res>  {
$UploadVideoEventCopyWith(UploadVideoEvent _, $Res Function(UploadVideoEvent) __);
}


/// Adds pattern-matching-related methods to [UploadVideoEvent].
extension UploadVideoEventPatterns on UploadVideoEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UploadRequested value)?  uploadRequested,TResult Function( _CategoriesRequested value)?  categoriesRequested,TResult Function( _DraftSaved value)?  draftSaved,TResult Function( _DraftRequested value)?  draftRequested,TResult Function( _DraftCleared value)?  draftCleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadRequested() when uploadRequested != null:
return uploadRequested(_that);case _CategoriesRequested() when categoriesRequested != null:
return categoriesRequested(_that);case _DraftSaved() when draftSaved != null:
return draftSaved(_that);case _DraftRequested() when draftRequested != null:
return draftRequested(_that);case _DraftCleared() when draftCleared != null:
return draftCleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UploadRequested value)  uploadRequested,required TResult Function( _CategoriesRequested value)  categoriesRequested,required TResult Function( _DraftSaved value)  draftSaved,required TResult Function( _DraftRequested value)  draftRequested,required TResult Function( _DraftCleared value)  draftCleared,}){
final _that = this;
switch (_that) {
case _UploadRequested():
return uploadRequested(_that);case _CategoriesRequested():
return categoriesRequested(_that);case _DraftSaved():
return draftSaved(_that);case _DraftRequested():
return draftRequested(_that);case _DraftCleared():
return draftCleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UploadRequested value)?  uploadRequested,TResult? Function( _CategoriesRequested value)?  categoriesRequested,TResult? Function( _DraftSaved value)?  draftSaved,TResult? Function( _DraftRequested value)?  draftRequested,TResult? Function( _DraftCleared value)?  draftCleared,}){
final _that = this;
switch (_that) {
case _UploadRequested() when uploadRequested != null:
return uploadRequested(_that);case _CategoriesRequested() when categoriesRequested != null:
return categoriesRequested(_that);case _DraftSaved() when draftSaved != null:
return draftSaved(_that);case _DraftRequested() when draftRequested != null:
return draftRequested(_that);case _DraftCleared() when draftCleared != null:
return draftCleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? filePath,  Uint8List? fileBytes,  String? fileName,  String? coverPath,  Uint8List? coverBytes,  String? coverName,  String? title,  String? description,  int? categoryId,  String? tags,  bool? isPublic,  bool? allowComment)?  uploadRequested,TResult Function()?  categoriesRequested,TResult Function( VideoUploadDraftEntity draft)?  draftSaved,TResult Function()?  draftRequested,TResult Function()?  draftCleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadRequested() when uploadRequested != null:
return uploadRequested(_that.filePath,_that.fileBytes,_that.fileName,_that.coverPath,_that.coverBytes,_that.coverName,_that.title,_that.description,_that.categoryId,_that.tags,_that.isPublic,_that.allowComment);case _CategoriesRequested() when categoriesRequested != null:
return categoriesRequested();case _DraftSaved() when draftSaved != null:
return draftSaved(_that.draft);case _DraftRequested() when draftRequested != null:
return draftRequested();case _DraftCleared() when draftCleared != null:
return draftCleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? filePath,  Uint8List? fileBytes,  String? fileName,  String? coverPath,  Uint8List? coverBytes,  String? coverName,  String? title,  String? description,  int? categoryId,  String? tags,  bool? isPublic,  bool? allowComment)  uploadRequested,required TResult Function()  categoriesRequested,required TResult Function( VideoUploadDraftEntity draft)  draftSaved,required TResult Function()  draftRequested,required TResult Function()  draftCleared,}) {final _that = this;
switch (_that) {
case _UploadRequested():
return uploadRequested(_that.filePath,_that.fileBytes,_that.fileName,_that.coverPath,_that.coverBytes,_that.coverName,_that.title,_that.description,_that.categoryId,_that.tags,_that.isPublic,_that.allowComment);case _CategoriesRequested():
return categoriesRequested();case _DraftSaved():
return draftSaved(_that.draft);case _DraftRequested():
return draftRequested();case _DraftCleared():
return draftCleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? filePath,  Uint8List? fileBytes,  String? fileName,  String? coverPath,  Uint8List? coverBytes,  String? coverName,  String? title,  String? description,  int? categoryId,  String? tags,  bool? isPublic,  bool? allowComment)?  uploadRequested,TResult? Function()?  categoriesRequested,TResult? Function( VideoUploadDraftEntity draft)?  draftSaved,TResult? Function()?  draftRequested,TResult? Function()?  draftCleared,}) {final _that = this;
switch (_that) {
case _UploadRequested() when uploadRequested != null:
return uploadRequested(_that.filePath,_that.fileBytes,_that.fileName,_that.coverPath,_that.coverBytes,_that.coverName,_that.title,_that.description,_that.categoryId,_that.tags,_that.isPublic,_that.allowComment);case _CategoriesRequested() when categoriesRequested != null:
return categoriesRequested();case _DraftSaved() when draftSaved != null:
return draftSaved(_that.draft);case _DraftRequested() when draftRequested != null:
return draftRequested();case _DraftCleared() when draftCleared != null:
return draftCleared();case _:
  return null;

}
}

}

/// @nodoc


class _UploadRequested implements UploadVideoEvent {
  const _UploadRequested({this.filePath, this.fileBytes, this.fileName, this.coverPath, this.coverBytes, this.coverName, this.title, this.description, this.categoryId, this.tags, this.isPublic, this.allowComment});
  

 final  String? filePath;
 final  Uint8List? fileBytes;
 final  String? fileName;
 final  String? coverPath;
 final  Uint8List? coverBytes;
 final  String? coverName;
 final  String? title;
 final  String? description;
 final  int? categoryId;
 final  String? tags;
 final  bool? isPublic;
 final  bool? allowComment;

/// Create a copy of UploadVideoEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadRequestedCopyWith<_UploadRequested> get copyWith => __$UploadRequestedCopyWithImpl<_UploadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadRequested&&(identical(other.filePath, filePath) || other.filePath == filePath)&&const DeepCollectionEquality().equals(other.fileBytes, fileBytes)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&const DeepCollectionEquality().equals(other.coverBytes, coverBytes)&&(identical(other.coverName, coverName) || other.coverName == coverName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.allowComment, allowComment) || other.allowComment == allowComment));
}


@override
int get hashCode => Object.hash(runtimeType,filePath,const DeepCollectionEquality().hash(fileBytes),fileName,coverPath,const DeepCollectionEquality().hash(coverBytes),coverName,title,description,categoryId,tags,isPublic,allowComment);

@override
String toString() {
  return 'UploadVideoEvent.uploadRequested(filePath: $filePath, fileBytes: $fileBytes, fileName: $fileName, coverPath: $coverPath, coverBytes: $coverBytes, coverName: $coverName, title: $title, description: $description, categoryId: $categoryId, tags: $tags, isPublic: $isPublic, allowComment: $allowComment)';
}


}

/// @nodoc
abstract mixin class _$UploadRequestedCopyWith<$Res> implements $UploadVideoEventCopyWith<$Res> {
  factory _$UploadRequestedCopyWith(_UploadRequested value, $Res Function(_UploadRequested) _then) = __$UploadRequestedCopyWithImpl;
@useResult
$Res call({
 String? filePath, Uint8List? fileBytes, String? fileName, String? coverPath, Uint8List? coverBytes, String? coverName, String? title, String? description, int? categoryId, String? tags, bool? isPublic, bool? allowComment
});




}
/// @nodoc
class __$UploadRequestedCopyWithImpl<$Res>
    implements _$UploadRequestedCopyWith<$Res> {
  __$UploadRequestedCopyWithImpl(this._self, this._then);

  final _UploadRequested _self;
  final $Res Function(_UploadRequested) _then;

/// Create a copy of UploadVideoEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filePath = freezed,Object? fileBytes = freezed,Object? fileName = freezed,Object? coverPath = freezed,Object? coverBytes = freezed,Object? coverName = freezed,Object? title = freezed,Object? description = freezed,Object? categoryId = freezed,Object? tags = freezed,Object? isPublic = freezed,Object? allowComment = freezed,}) {
  return _then(_UploadRequested(
filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,fileBytes: freezed == fileBytes ? _self.fileBytes : fileBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,coverBytes: freezed == coverBytes ? _self.coverBytes : coverBytes // ignore: cast_nullable_to_non_nullable
as Uint8List?,coverName: freezed == coverName ? _self.coverName : coverName // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as String?,isPublic: freezed == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool?,allowComment: freezed == allowComment ? _self.allowComment : allowComment // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class _CategoriesRequested implements UploadVideoEvent {
  const _CategoriesRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoriesRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadVideoEvent.categoriesRequested()';
}


}




/// @nodoc


class _DraftSaved implements UploadVideoEvent {
  const _DraftSaved(this.draft);
  

 final  VideoUploadDraftEntity draft;

/// Create a copy of UploadVideoEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DraftSavedCopyWith<_DraftSaved> get copyWith => __$DraftSavedCopyWithImpl<_DraftSaved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftSaved&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,draft);

@override
String toString() {
  return 'UploadVideoEvent.draftSaved(draft: $draft)';
}


}

/// @nodoc
abstract mixin class _$DraftSavedCopyWith<$Res> implements $UploadVideoEventCopyWith<$Res> {
  factory _$DraftSavedCopyWith(_DraftSaved value, $Res Function(_DraftSaved) _then) = __$DraftSavedCopyWithImpl;
@useResult
$Res call({
 VideoUploadDraftEntity draft
});


$VideoUploadDraftEntityCopyWith<$Res> get draft;

}
/// @nodoc
class __$DraftSavedCopyWithImpl<$Res>
    implements _$DraftSavedCopyWith<$Res> {
  __$DraftSavedCopyWithImpl(this._self, this._then);

  final _DraftSaved _self;
  final $Res Function(_DraftSaved) _then;

/// Create a copy of UploadVideoEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? draft = null,}) {
  return _then(_DraftSaved(
null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as VideoUploadDraftEntity,
  ));
}

/// Create a copy of UploadVideoEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUploadDraftEntityCopyWith<$Res> get draft {
  
  return $VideoUploadDraftEntityCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class _DraftRequested implements UploadVideoEvent {
  const _DraftRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadVideoEvent.draftRequested()';
}


}




/// @nodoc


class _DraftCleared implements UploadVideoEvent {
  const _DraftCleared();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UploadVideoEvent.draftCleared()';
}


}




/// @nodoc
mixin _$UploadVideoState {

 List<CategoryEntity> get categories; VideoUploadDraftEntity? get draft;
/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadVideoStateCopyWith<UploadVideoState> get copyWith => _$UploadVideoStateCopyWithImpl<UploadVideoState>(this as UploadVideoState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadVideoState&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(categories),draft);

@override
String toString() {
  return 'UploadVideoState(categories: $categories, draft: $draft)';
}


}

/// @nodoc
abstract mixin class $UploadVideoStateCopyWith<$Res>  {
  factory $UploadVideoStateCopyWith(UploadVideoState value, $Res Function(UploadVideoState) _then) = _$UploadVideoStateCopyWithImpl;
@useResult
$Res call({
 List<CategoryEntity> categories, VideoUploadDraftEntity? draft
});


$VideoUploadDraftEntityCopyWith<$Res>? get draft;

}
/// @nodoc
class _$UploadVideoStateCopyWithImpl<$Res>
    implements $UploadVideoStateCopyWith<$Res> {
  _$UploadVideoStateCopyWithImpl(this._self, this._then);

  final UploadVideoState _self;
  final $Res Function(UploadVideoState) _then;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? categories = null,Object? draft = freezed,}) {
  return _then(_self.copyWith(
categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as VideoUploadDraftEntity?,
  ));
}
/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUploadDraftEntityCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $VideoUploadDraftEntityCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}


/// Adds pattern-matching-related methods to [UploadVideoState].
extension UploadVideoStatePatterns on UploadVideoState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Uploading value)?  uploading,TResult Function( _Success value)?  success,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Uploading() when uploading != null:
return uploading(_that);case _Success() when success != null:
return success(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Uploading value)  uploading,required TResult Function( _Success value)  success,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Uploading():
return uploading(_that);case _Success():
return success(_that);case _Failure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Uploading value)?  uploading,TResult? Function( _Success value)?  success,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Uploading() when uploading != null:
return uploading(_that);case _Success() when success != null:
return success(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<CategoryEntity> categories,  bool isCategoriesLoading,  VideoUploadDraftEntity? draft)?  initial,TResult Function( List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)?  uploading,TResult Function( VideoEntity video,  List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)?  success,TResult Function( String message,  List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.categories,_that.isCategoriesLoading,_that.draft);case _Uploading() when uploading != null:
return uploading(_that.categories,_that.draft);case _Success() when success != null:
return success(_that.video,_that.categories,_that.draft);case _Failure() when failure != null:
return failure(_that.message,_that.categories,_that.draft);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<CategoryEntity> categories,  bool isCategoriesLoading,  VideoUploadDraftEntity? draft)  initial,required TResult Function( List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)  uploading,required TResult Function( VideoEntity video,  List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)  success,required TResult Function( String message,  List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)  failure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.categories,_that.isCategoriesLoading,_that.draft);case _Uploading():
return uploading(_that.categories,_that.draft);case _Success():
return success(_that.video,_that.categories,_that.draft);case _Failure():
return failure(_that.message,_that.categories,_that.draft);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<CategoryEntity> categories,  bool isCategoriesLoading,  VideoUploadDraftEntity? draft)?  initial,TResult? Function( List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)?  uploading,TResult? Function( VideoEntity video,  List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)?  success,TResult? Function( String message,  List<CategoryEntity> categories,  VideoUploadDraftEntity? draft)?  failure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.categories,_that.isCategoriesLoading,_that.draft);case _Uploading() when uploading != null:
return uploading(_that.categories,_that.draft);case _Success() when success != null:
return success(_that.video,_that.categories,_that.draft);case _Failure() when failure != null:
return failure(_that.message,_that.categories,_that.draft);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements UploadVideoState {
  const _Initial({final  List<CategoryEntity> categories = const [], this.isCategoriesLoading = false, this.draft}): _categories = categories;
  

 final  List<CategoryEntity> _categories;
@override@JsonKey() List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@JsonKey() final  bool isCategoriesLoading;
@override final  VideoUploadDraftEntity? draft;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.isCategoriesLoading, isCategoriesLoading) || other.isCategoriesLoading == isCategoriesLoading)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),isCategoriesLoading,draft);

@override
String toString() {
  return 'UploadVideoState.initial(categories: $categories, isCategoriesLoading: $isCategoriesLoading, draft: $draft)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $UploadVideoStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@override @useResult
$Res call({
 List<CategoryEntity> categories, bool isCategoriesLoading, VideoUploadDraftEntity? draft
});


@override $VideoUploadDraftEntityCopyWith<$Res>? get draft;

}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? isCategoriesLoading = null,Object? draft = freezed,}) {
  return _then(_Initial(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,isCategoriesLoading: null == isCategoriesLoading ? _self.isCategoriesLoading : isCategoriesLoading // ignore: cast_nullable_to_non_nullable
as bool,draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as VideoUploadDraftEntity?,
  ));
}

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUploadDraftEntityCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $VideoUploadDraftEntityCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class _Uploading implements UploadVideoState {
  const _Uploading({final  List<CategoryEntity> categories = const [], this.draft}): _categories = categories;
  

 final  List<CategoryEntity> _categories;
@override@JsonKey() List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  VideoUploadDraftEntity? draft;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadingCopyWith<_Uploading> get copyWith => __$UploadingCopyWithImpl<_Uploading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Uploading&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_categories),draft);

@override
String toString() {
  return 'UploadVideoState.uploading(categories: $categories, draft: $draft)';
}


}

/// @nodoc
abstract mixin class _$UploadingCopyWith<$Res> implements $UploadVideoStateCopyWith<$Res> {
  factory _$UploadingCopyWith(_Uploading value, $Res Function(_Uploading) _then) = __$UploadingCopyWithImpl;
@override @useResult
$Res call({
 List<CategoryEntity> categories, VideoUploadDraftEntity? draft
});


@override $VideoUploadDraftEntityCopyWith<$Res>? get draft;

}
/// @nodoc
class __$UploadingCopyWithImpl<$Res>
    implements _$UploadingCopyWith<$Res> {
  __$UploadingCopyWithImpl(this._self, this._then);

  final _Uploading _self;
  final $Res Function(_Uploading) _then;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? categories = null,Object? draft = freezed,}) {
  return _then(_Uploading(
categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as VideoUploadDraftEntity?,
  ));
}

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUploadDraftEntityCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $VideoUploadDraftEntityCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class _Success implements UploadVideoState {
  const _Success({required this.video, final  List<CategoryEntity> categories = const [], this.draft}): _categories = categories;
  

 final  VideoEntity video;
 final  List<CategoryEntity> _categories;
@override@JsonKey() List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  VideoUploadDraftEntity? draft;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.video, video) || other.video == video)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,video,const DeepCollectionEquality().hash(_categories),draft);

@override
String toString() {
  return 'UploadVideoState.success(video: $video, categories: $categories, draft: $draft)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $UploadVideoStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@override @useResult
$Res call({
 VideoEntity video, List<CategoryEntity> categories, VideoUploadDraftEntity? draft
});


$VideoEntityCopyWith<$Res> get video;@override $VideoUploadDraftEntityCopyWith<$Res>? get draft;

}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? video = null,Object? categories = null,Object? draft = freezed,}) {
  return _then(_Success(
video: null == video ? _self.video : video // ignore: cast_nullable_to_non_nullable
as VideoEntity,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as VideoUploadDraftEntity?,
  ));
}

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoEntityCopyWith<$Res> get video {
  
  return $VideoEntityCopyWith<$Res>(_self.video, (value) {
    return _then(_self.copyWith(video: value));
  });
}/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUploadDraftEntityCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $VideoUploadDraftEntityCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class _Failure implements UploadVideoState {
  const _Failure({required this.message, final  List<CategoryEntity> categories = const [], this.draft}): _categories = categories;
  

 final  String message;
 final  List<CategoryEntity> _categories;
@override@JsonKey() List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  VideoUploadDraftEntity? draft;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_categories),draft);

@override
String toString() {
  return 'UploadVideoState.failure(message: $message, categories: $categories, draft: $draft)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $UploadVideoStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@override @useResult
$Res call({
 String message, List<CategoryEntity> categories, VideoUploadDraftEntity? draft
});


@override $VideoUploadDraftEntityCopyWith<$Res>? get draft;

}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? categories = null,Object? draft = freezed,}) {
  return _then(_Failure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,draft: freezed == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as VideoUploadDraftEntity?,
  ));
}

/// Create a copy of UploadVideoState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VideoUploadDraftEntityCopyWith<$Res>? get draft {
    if (_self.draft == null) {
    return null;
  }

  return $VideoUploadDraftEntityCopyWith<$Res>(_self.draft!, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

// dart format on
