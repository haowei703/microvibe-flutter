// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreatorState {

 CreatorSection get currentSection; bool get isLoading; String? get errorMessage; CreatorStats? get stats; List<CreatorTrendingData> get trendingData; List<VideoModel> get myVideos; List<CommentModel> get receivedComments; List<CategoryModel> get categories; int? get videoStatusFilter;// Pagination
 int get myVideosPage; bool get myVideosHasMore; bool get myVideosIsLoadingMore;// Upload state
 bool get isUploading; double get uploadProgress; String? get uploadError; bool? get uploadSuccess;
/// Create a copy of CreatorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorStateCopyWith<CreatorState> get copyWith => _$CreatorStateCopyWithImpl<CreatorState>(this as CreatorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorState&&(identical(other.currentSection, currentSection) || other.currentSection == currentSection)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.stats, stats) || other.stats == stats)&&const DeepCollectionEquality().equals(other.trendingData, trendingData)&&const DeepCollectionEquality().equals(other.myVideos, myVideos)&&const DeepCollectionEquality().equals(other.receivedComments, receivedComments)&&const DeepCollectionEquality().equals(other.categories, categories)&&(identical(other.videoStatusFilter, videoStatusFilter) || other.videoStatusFilter == videoStatusFilter)&&(identical(other.myVideosPage, myVideosPage) || other.myVideosPage == myVideosPage)&&(identical(other.myVideosHasMore, myVideosHasMore) || other.myVideosHasMore == myVideosHasMore)&&(identical(other.myVideosIsLoadingMore, myVideosIsLoadingMore) || other.myVideosIsLoadingMore == myVideosIsLoadingMore)&&(identical(other.isUploading, isUploading) || other.isUploading == isUploading)&&(identical(other.uploadProgress, uploadProgress) || other.uploadProgress == uploadProgress)&&(identical(other.uploadError, uploadError) || other.uploadError == uploadError)&&(identical(other.uploadSuccess, uploadSuccess) || other.uploadSuccess == uploadSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,currentSection,isLoading,errorMessage,stats,const DeepCollectionEquality().hash(trendingData),const DeepCollectionEquality().hash(myVideos),const DeepCollectionEquality().hash(receivedComments),const DeepCollectionEquality().hash(categories),videoStatusFilter,myVideosPage,myVideosHasMore,myVideosIsLoadingMore,isUploading,uploadProgress,uploadError,uploadSuccess);

@override
String toString() {
  return 'CreatorState(currentSection: $currentSection, isLoading: $isLoading, errorMessage: $errorMessage, stats: $stats, trendingData: $trendingData, myVideos: $myVideos, receivedComments: $receivedComments, categories: $categories, videoStatusFilter: $videoStatusFilter, myVideosPage: $myVideosPage, myVideosHasMore: $myVideosHasMore, myVideosIsLoadingMore: $myVideosIsLoadingMore, isUploading: $isUploading, uploadProgress: $uploadProgress, uploadError: $uploadError, uploadSuccess: $uploadSuccess)';
}


}

/// @nodoc
abstract mixin class $CreatorStateCopyWith<$Res>  {
  factory $CreatorStateCopyWith(CreatorState value, $Res Function(CreatorState) _then) = _$CreatorStateCopyWithImpl;
@useResult
$Res call({
 CreatorSection currentSection, bool isLoading, String? errorMessage, CreatorStats? stats, List<CreatorTrendingData> trendingData, List<VideoModel> myVideos, List<CommentModel> receivedComments, List<CategoryModel> categories, int? videoStatusFilter, int myVideosPage, bool myVideosHasMore, bool myVideosIsLoadingMore, bool isUploading, double uploadProgress, String? uploadError, bool? uploadSuccess
});


$CreatorStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class _$CreatorStateCopyWithImpl<$Res>
    implements $CreatorStateCopyWith<$Res> {
  _$CreatorStateCopyWithImpl(this._self, this._then);

  final CreatorState _self;
  final $Res Function(CreatorState) _then;

/// Create a copy of CreatorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentSection = null,Object? isLoading = null,Object? errorMessage = freezed,Object? stats = freezed,Object? trendingData = null,Object? myVideos = null,Object? receivedComments = null,Object? categories = null,Object? videoStatusFilter = freezed,Object? myVideosPage = null,Object? myVideosHasMore = null,Object? myVideosIsLoadingMore = null,Object? isUploading = null,Object? uploadProgress = null,Object? uploadError = freezed,Object? uploadSuccess = freezed,}) {
  return _then(_self.copyWith(
currentSection: null == currentSection ? _self.currentSection : currentSection // ignore: cast_nullable_to_non_nullable
as CreatorSection,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CreatorStats?,trendingData: null == trendingData ? _self.trendingData : trendingData // ignore: cast_nullable_to_non_nullable
as List<CreatorTrendingData>,myVideos: null == myVideos ? _self.myVideos : myVideos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,receivedComments: null == receivedComments ? _self.receivedComments : receivedComments // ignore: cast_nullable_to_non_nullable
as List<CommentModel>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryModel>,videoStatusFilter: freezed == videoStatusFilter ? _self.videoStatusFilter : videoStatusFilter // ignore: cast_nullable_to_non_nullable
as int?,myVideosPage: null == myVideosPage ? _self.myVideosPage : myVideosPage // ignore: cast_nullable_to_non_nullable
as int,myVideosHasMore: null == myVideosHasMore ? _self.myVideosHasMore : myVideosHasMore // ignore: cast_nullable_to_non_nullable
as bool,myVideosIsLoadingMore: null == myVideosIsLoadingMore ? _self.myVideosIsLoadingMore : myVideosIsLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,uploadProgress: null == uploadProgress ? _self.uploadProgress : uploadProgress // ignore: cast_nullable_to_non_nullable
as double,uploadError: freezed == uploadError ? _self.uploadError : uploadError // ignore: cast_nullable_to_non_nullable
as String?,uploadSuccess: freezed == uploadSuccess ? _self.uploadSuccess : uploadSuccess // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of CreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreatorStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $CreatorStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreatorState].
extension CreatorStatePatterns on CreatorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorState value)  $default,){
final _that = this;
switch (_that) {
case _CreatorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorState value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CreatorSection currentSection,  bool isLoading,  String? errorMessage,  CreatorStats? stats,  List<CreatorTrendingData> trendingData,  List<VideoModel> myVideos,  List<CommentModel> receivedComments,  List<CategoryModel> categories,  int? videoStatusFilter,  int myVideosPage,  bool myVideosHasMore,  bool myVideosIsLoadingMore,  bool isUploading,  double uploadProgress,  String? uploadError,  bool? uploadSuccess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorState() when $default != null:
return $default(_that.currentSection,_that.isLoading,_that.errorMessage,_that.stats,_that.trendingData,_that.myVideos,_that.receivedComments,_that.categories,_that.videoStatusFilter,_that.myVideosPage,_that.myVideosHasMore,_that.myVideosIsLoadingMore,_that.isUploading,_that.uploadProgress,_that.uploadError,_that.uploadSuccess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CreatorSection currentSection,  bool isLoading,  String? errorMessage,  CreatorStats? stats,  List<CreatorTrendingData> trendingData,  List<VideoModel> myVideos,  List<CommentModel> receivedComments,  List<CategoryModel> categories,  int? videoStatusFilter,  int myVideosPage,  bool myVideosHasMore,  bool myVideosIsLoadingMore,  bool isUploading,  double uploadProgress,  String? uploadError,  bool? uploadSuccess)  $default,) {final _that = this;
switch (_that) {
case _CreatorState():
return $default(_that.currentSection,_that.isLoading,_that.errorMessage,_that.stats,_that.trendingData,_that.myVideos,_that.receivedComments,_that.categories,_that.videoStatusFilter,_that.myVideosPage,_that.myVideosHasMore,_that.myVideosIsLoadingMore,_that.isUploading,_that.uploadProgress,_that.uploadError,_that.uploadSuccess);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CreatorSection currentSection,  bool isLoading,  String? errorMessage,  CreatorStats? stats,  List<CreatorTrendingData> trendingData,  List<VideoModel> myVideos,  List<CommentModel> receivedComments,  List<CategoryModel> categories,  int? videoStatusFilter,  int myVideosPage,  bool myVideosHasMore,  bool myVideosIsLoadingMore,  bool isUploading,  double uploadProgress,  String? uploadError,  bool? uploadSuccess)?  $default,) {final _that = this;
switch (_that) {
case _CreatorState() when $default != null:
return $default(_that.currentSection,_that.isLoading,_that.errorMessage,_that.stats,_that.trendingData,_that.myVideos,_that.receivedComments,_that.categories,_that.videoStatusFilter,_that.myVideosPage,_that.myVideosHasMore,_that.myVideosIsLoadingMore,_that.isUploading,_that.uploadProgress,_that.uploadError,_that.uploadSuccess);case _:
  return null;

}
}

}

/// @nodoc


class _CreatorState implements CreatorState {
  const _CreatorState({this.currentSection = CreatorSection.dashboard, this.isLoading = true, this.errorMessage, this.stats, final  List<CreatorTrendingData> trendingData = const [], final  List<VideoModel> myVideos = const [], final  List<CommentModel> receivedComments = const [], final  List<CategoryModel> categories = const [], this.videoStatusFilter, this.myVideosPage = 1, this.myVideosHasMore = true, this.myVideosIsLoadingMore = false, this.isUploading = false, this.uploadProgress = 0.0, this.uploadError, this.uploadSuccess}): _trendingData = trendingData,_myVideos = myVideos,_receivedComments = receivedComments,_categories = categories;
  

@override@JsonKey() final  CreatorSection currentSection;
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;
@override final  CreatorStats? stats;
 final  List<CreatorTrendingData> _trendingData;
@override@JsonKey() List<CreatorTrendingData> get trendingData {
  if (_trendingData is EqualUnmodifiableListView) return _trendingData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trendingData);
}

 final  List<VideoModel> _myVideos;
@override@JsonKey() List<VideoModel> get myVideos {
  if (_myVideos is EqualUnmodifiableListView) return _myVideos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_myVideos);
}

 final  List<CommentModel> _receivedComments;
@override@JsonKey() List<CommentModel> get receivedComments {
  if (_receivedComments is EqualUnmodifiableListView) return _receivedComments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_receivedComments);
}

 final  List<CategoryModel> _categories;
@override@JsonKey() List<CategoryModel> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  int? videoStatusFilter;
// Pagination
@override@JsonKey() final  int myVideosPage;
@override@JsonKey() final  bool myVideosHasMore;
@override@JsonKey() final  bool myVideosIsLoadingMore;
// Upload state
@override@JsonKey() final  bool isUploading;
@override@JsonKey() final  double uploadProgress;
@override final  String? uploadError;
@override final  bool? uploadSuccess;

/// Create a copy of CreatorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorStateCopyWith<_CreatorState> get copyWith => __$CreatorStateCopyWithImpl<_CreatorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorState&&(identical(other.currentSection, currentSection) || other.currentSection == currentSection)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.stats, stats) || other.stats == stats)&&const DeepCollectionEquality().equals(other._trendingData, _trendingData)&&const DeepCollectionEquality().equals(other._myVideos, _myVideos)&&const DeepCollectionEquality().equals(other._receivedComments, _receivedComments)&&const DeepCollectionEquality().equals(other._categories, _categories)&&(identical(other.videoStatusFilter, videoStatusFilter) || other.videoStatusFilter == videoStatusFilter)&&(identical(other.myVideosPage, myVideosPage) || other.myVideosPage == myVideosPage)&&(identical(other.myVideosHasMore, myVideosHasMore) || other.myVideosHasMore == myVideosHasMore)&&(identical(other.myVideosIsLoadingMore, myVideosIsLoadingMore) || other.myVideosIsLoadingMore == myVideosIsLoadingMore)&&(identical(other.isUploading, isUploading) || other.isUploading == isUploading)&&(identical(other.uploadProgress, uploadProgress) || other.uploadProgress == uploadProgress)&&(identical(other.uploadError, uploadError) || other.uploadError == uploadError)&&(identical(other.uploadSuccess, uploadSuccess) || other.uploadSuccess == uploadSuccess));
}


@override
int get hashCode => Object.hash(runtimeType,currentSection,isLoading,errorMessage,stats,const DeepCollectionEquality().hash(_trendingData),const DeepCollectionEquality().hash(_myVideos),const DeepCollectionEquality().hash(_receivedComments),const DeepCollectionEquality().hash(_categories),videoStatusFilter,myVideosPage,myVideosHasMore,myVideosIsLoadingMore,isUploading,uploadProgress,uploadError,uploadSuccess);

@override
String toString() {
  return 'CreatorState(currentSection: $currentSection, isLoading: $isLoading, errorMessage: $errorMessage, stats: $stats, trendingData: $trendingData, myVideos: $myVideos, receivedComments: $receivedComments, categories: $categories, videoStatusFilter: $videoStatusFilter, myVideosPage: $myVideosPage, myVideosHasMore: $myVideosHasMore, myVideosIsLoadingMore: $myVideosIsLoadingMore, isUploading: $isUploading, uploadProgress: $uploadProgress, uploadError: $uploadError, uploadSuccess: $uploadSuccess)';
}


}

/// @nodoc
abstract mixin class _$CreatorStateCopyWith<$Res> implements $CreatorStateCopyWith<$Res> {
  factory _$CreatorStateCopyWith(_CreatorState value, $Res Function(_CreatorState) _then) = __$CreatorStateCopyWithImpl;
@override @useResult
$Res call({
 CreatorSection currentSection, bool isLoading, String? errorMessage, CreatorStats? stats, List<CreatorTrendingData> trendingData, List<VideoModel> myVideos, List<CommentModel> receivedComments, List<CategoryModel> categories, int? videoStatusFilter, int myVideosPage, bool myVideosHasMore, bool myVideosIsLoadingMore, bool isUploading, double uploadProgress, String? uploadError, bool? uploadSuccess
});


@override $CreatorStatsCopyWith<$Res>? get stats;

}
/// @nodoc
class __$CreatorStateCopyWithImpl<$Res>
    implements _$CreatorStateCopyWith<$Res> {
  __$CreatorStateCopyWithImpl(this._self, this._then);

  final _CreatorState _self;
  final $Res Function(_CreatorState) _then;

/// Create a copy of CreatorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentSection = null,Object? isLoading = null,Object? errorMessage = freezed,Object? stats = freezed,Object? trendingData = null,Object? myVideos = null,Object? receivedComments = null,Object? categories = null,Object? videoStatusFilter = freezed,Object? myVideosPage = null,Object? myVideosHasMore = null,Object? myVideosIsLoadingMore = null,Object? isUploading = null,Object? uploadProgress = null,Object? uploadError = freezed,Object? uploadSuccess = freezed,}) {
  return _then(_CreatorState(
currentSection: null == currentSection ? _self.currentSection : currentSection // ignore: cast_nullable_to_non_nullable
as CreatorSection,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as CreatorStats?,trendingData: null == trendingData ? _self._trendingData : trendingData // ignore: cast_nullable_to_non_nullable
as List<CreatorTrendingData>,myVideos: null == myVideos ? _self._myVideos : myVideos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,receivedComments: null == receivedComments ? _self._receivedComments : receivedComments // ignore: cast_nullable_to_non_nullable
as List<CommentModel>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryModel>,videoStatusFilter: freezed == videoStatusFilter ? _self.videoStatusFilter : videoStatusFilter // ignore: cast_nullable_to_non_nullable
as int?,myVideosPage: null == myVideosPage ? _self.myVideosPage : myVideosPage // ignore: cast_nullable_to_non_nullable
as int,myVideosHasMore: null == myVideosHasMore ? _self.myVideosHasMore : myVideosHasMore // ignore: cast_nullable_to_non_nullable
as bool,myVideosIsLoadingMore: null == myVideosIsLoadingMore ? _self.myVideosIsLoadingMore : myVideosIsLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,isUploading: null == isUploading ? _self.isUploading : isUploading // ignore: cast_nullable_to_non_nullable
as bool,uploadProgress: null == uploadProgress ? _self.uploadProgress : uploadProgress // ignore: cast_nullable_to_non_nullable
as double,uploadError: freezed == uploadError ? _self.uploadError : uploadError // ignore: cast_nullable_to_non_nullable
as String?,uploadSuccess: freezed == uploadSuccess ? _self.uploadSuccess : uploadSuccess // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of CreatorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreatorStatsCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $CreatorStatsCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}

// dart format on
