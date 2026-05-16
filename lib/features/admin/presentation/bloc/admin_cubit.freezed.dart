// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminState {

 AdminSection get currentSection; bool get isProcessing; String? get errorMessage; String? get successMessage;// 视频审核列表
 List<VideoModel> get videos; int get videoPage; int get videoTotal; int? get videoStatusFilter;// 用户管理列表
 List<UserModel> get users; int get userPage; int get userTotal; String? get userQuery;// 热搜列表
 List<Map<String, dynamic>> get hotSearches;// 举报列表
 List<Map<String, dynamic>> get reports; int get reportPage; int get reportTotal;
/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminStateCopyWith<AdminState> get copyWith => _$AdminStateCopyWithImpl<AdminState>(this as AdminState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminState&&(identical(other.currentSection, currentSection) || other.currentSection == currentSection)&&(identical(other.isProcessing, isProcessing) || other.isProcessing == isProcessing)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&const DeepCollectionEquality().equals(other.videos, videos)&&(identical(other.videoPage, videoPage) || other.videoPage == videoPage)&&(identical(other.videoTotal, videoTotal) || other.videoTotal == videoTotal)&&(identical(other.videoStatusFilter, videoStatusFilter) || other.videoStatusFilter == videoStatusFilter)&&const DeepCollectionEquality().equals(other.users, users)&&(identical(other.userPage, userPage) || other.userPage == userPage)&&(identical(other.userTotal, userTotal) || other.userTotal == userTotal)&&(identical(other.userQuery, userQuery) || other.userQuery == userQuery)&&const DeepCollectionEquality().equals(other.hotSearches, hotSearches)&&const DeepCollectionEquality().equals(other.reports, reports)&&(identical(other.reportPage, reportPage) || other.reportPage == reportPage)&&(identical(other.reportTotal, reportTotal) || other.reportTotal == reportTotal));
}


@override
int get hashCode => Object.hash(runtimeType,currentSection,isProcessing,errorMessage,successMessage,const DeepCollectionEquality().hash(videos),videoPage,videoTotal,videoStatusFilter,const DeepCollectionEquality().hash(users),userPage,userTotal,userQuery,const DeepCollectionEquality().hash(hotSearches),const DeepCollectionEquality().hash(reports),reportPage,reportTotal);

@override
String toString() {
  return 'AdminState(currentSection: $currentSection, isProcessing: $isProcessing, errorMessage: $errorMessage, successMessage: $successMessage, videos: $videos, videoPage: $videoPage, videoTotal: $videoTotal, videoStatusFilter: $videoStatusFilter, users: $users, userPage: $userPage, userTotal: $userTotal, userQuery: $userQuery, hotSearches: $hotSearches, reports: $reports, reportPage: $reportPage, reportTotal: $reportTotal)';
}


}

/// @nodoc
abstract mixin class $AdminStateCopyWith<$Res>  {
  factory $AdminStateCopyWith(AdminState value, $Res Function(AdminState) _then) = _$AdminStateCopyWithImpl;
@useResult
$Res call({
 AdminSection currentSection, bool isProcessing, String? errorMessage, String? successMessage, List<VideoModel> videos, int videoPage, int videoTotal, int? videoStatusFilter, List<UserModel> users, int userPage, int userTotal, String? userQuery, List<Map<String, dynamic>> hotSearches, List<Map<String, dynamic>> reports, int reportPage, int reportTotal
});




}
/// @nodoc
class _$AdminStateCopyWithImpl<$Res>
    implements $AdminStateCopyWith<$Res> {
  _$AdminStateCopyWithImpl(this._self, this._then);

  final AdminState _self;
  final $Res Function(AdminState) _then;

/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentSection = null,Object? isProcessing = null,Object? errorMessage = freezed,Object? successMessage = freezed,Object? videos = null,Object? videoPage = null,Object? videoTotal = null,Object? videoStatusFilter = freezed,Object? users = null,Object? userPage = null,Object? userTotal = null,Object? userQuery = freezed,Object? hotSearches = null,Object? reports = null,Object? reportPage = null,Object? reportTotal = null,}) {
  return _then(_self.copyWith(
currentSection: null == currentSection ? _self.currentSection : currentSection // ignore: cast_nullable_to_non_nullable
as AdminSection,isProcessing: null == isProcessing ? _self.isProcessing : isProcessing // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,videoPage: null == videoPage ? _self.videoPage : videoPage // ignore: cast_nullable_to_non_nullable
as int,videoTotal: null == videoTotal ? _self.videoTotal : videoTotal // ignore: cast_nullable_to_non_nullable
as int,videoStatusFilter: freezed == videoStatusFilter ? _self.videoStatusFilter : videoStatusFilter // ignore: cast_nullable_to_non_nullable
as int?,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<UserModel>,userPage: null == userPage ? _self.userPage : userPage // ignore: cast_nullable_to_non_nullable
as int,userTotal: null == userTotal ? _self.userTotal : userTotal // ignore: cast_nullable_to_non_nullable
as int,userQuery: freezed == userQuery ? _self.userQuery : userQuery // ignore: cast_nullable_to_non_nullable
as String?,hotSearches: null == hotSearches ? _self.hotSearches : hotSearches // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,reportPage: null == reportPage ? _self.reportPage : reportPage // ignore: cast_nullable_to_non_nullable
as int,reportTotal: null == reportTotal ? _self.reportTotal : reportTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminState].
extension AdminStatePatterns on AdminState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminState value)  $default,){
final _that = this;
switch (_that) {
case _AdminState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminState value)?  $default,){
final _that = this;
switch (_that) {
case _AdminState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AdminSection currentSection,  bool isProcessing,  String? errorMessage,  String? successMessage,  List<VideoModel> videos,  int videoPage,  int videoTotal,  int? videoStatusFilter,  List<UserModel> users,  int userPage,  int userTotal,  String? userQuery,  List<Map<String, dynamic>> hotSearches,  List<Map<String, dynamic>> reports,  int reportPage,  int reportTotal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminState() when $default != null:
return $default(_that.currentSection,_that.isProcessing,_that.errorMessage,_that.successMessage,_that.videos,_that.videoPage,_that.videoTotal,_that.videoStatusFilter,_that.users,_that.userPage,_that.userTotal,_that.userQuery,_that.hotSearches,_that.reports,_that.reportPage,_that.reportTotal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AdminSection currentSection,  bool isProcessing,  String? errorMessage,  String? successMessage,  List<VideoModel> videos,  int videoPage,  int videoTotal,  int? videoStatusFilter,  List<UserModel> users,  int userPage,  int userTotal,  String? userQuery,  List<Map<String, dynamic>> hotSearches,  List<Map<String, dynamic>> reports,  int reportPage,  int reportTotal)  $default,) {final _that = this;
switch (_that) {
case _AdminState():
return $default(_that.currentSection,_that.isProcessing,_that.errorMessage,_that.successMessage,_that.videos,_that.videoPage,_that.videoTotal,_that.videoStatusFilter,_that.users,_that.userPage,_that.userTotal,_that.userQuery,_that.hotSearches,_that.reports,_that.reportPage,_that.reportTotal);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AdminSection currentSection,  bool isProcessing,  String? errorMessage,  String? successMessage,  List<VideoModel> videos,  int videoPage,  int videoTotal,  int? videoStatusFilter,  List<UserModel> users,  int userPage,  int userTotal,  String? userQuery,  List<Map<String, dynamic>> hotSearches,  List<Map<String, dynamic>> reports,  int reportPage,  int reportTotal)?  $default,) {final _that = this;
switch (_that) {
case _AdminState() when $default != null:
return $default(_that.currentSection,_that.isProcessing,_that.errorMessage,_that.successMessage,_that.videos,_that.videoPage,_that.videoTotal,_that.videoStatusFilter,_that.users,_that.userPage,_that.userTotal,_that.userQuery,_that.hotSearches,_that.reports,_that.reportPage,_that.reportTotal);case _:
  return null;

}
}

}

/// @nodoc


class _AdminState implements AdminState {
  const _AdminState({this.currentSection = AdminSection.videoAudit, this.isProcessing = false, this.errorMessage, this.successMessage, final  List<VideoModel> videos = const [], this.videoPage = 1, this.videoTotal = 0, this.videoStatusFilter = 0, final  List<UserModel> users = const [], this.userPage = 1, this.userTotal = 0, this.userQuery, final  List<Map<String, dynamic>> hotSearches = const [], final  List<Map<String, dynamic>> reports = const [], this.reportPage = 1, this.reportTotal = 0}): _videos = videos,_users = users,_hotSearches = hotSearches,_reports = reports;
  

@override@JsonKey() final  AdminSection currentSection;
@override@JsonKey() final  bool isProcessing;
@override final  String? errorMessage;
@override final  String? successMessage;
// 视频审核列表
 final  List<VideoModel> _videos;
// 视频审核列表
@override@JsonKey() List<VideoModel> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}

@override@JsonKey() final  int videoPage;
@override@JsonKey() final  int videoTotal;
@override@JsonKey() final  int? videoStatusFilter;
// 用户管理列表
 final  List<UserModel> _users;
// 用户管理列表
@override@JsonKey() List<UserModel> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

@override@JsonKey() final  int userPage;
@override@JsonKey() final  int userTotal;
@override final  String? userQuery;
// 热搜列表
 final  List<Map<String, dynamic>> _hotSearches;
// 热搜列表
@override@JsonKey() List<Map<String, dynamic>> get hotSearches {
  if (_hotSearches is EqualUnmodifiableListView) return _hotSearches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hotSearches);
}

// 举报列表
 final  List<Map<String, dynamic>> _reports;
// 举报列表
@override@JsonKey() List<Map<String, dynamic>> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

@override@JsonKey() final  int reportPage;
@override@JsonKey() final  int reportTotal;

/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminStateCopyWith<_AdminState> get copyWith => __$AdminStateCopyWithImpl<_AdminState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminState&&(identical(other.currentSection, currentSection) || other.currentSection == currentSection)&&(identical(other.isProcessing, isProcessing) || other.isProcessing == isProcessing)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&const DeepCollectionEquality().equals(other._videos, _videos)&&(identical(other.videoPage, videoPage) || other.videoPage == videoPage)&&(identical(other.videoTotal, videoTotal) || other.videoTotal == videoTotal)&&(identical(other.videoStatusFilter, videoStatusFilter) || other.videoStatusFilter == videoStatusFilter)&&const DeepCollectionEquality().equals(other._users, _users)&&(identical(other.userPage, userPage) || other.userPage == userPage)&&(identical(other.userTotal, userTotal) || other.userTotal == userTotal)&&(identical(other.userQuery, userQuery) || other.userQuery == userQuery)&&const DeepCollectionEquality().equals(other._hotSearches, _hotSearches)&&const DeepCollectionEquality().equals(other._reports, _reports)&&(identical(other.reportPage, reportPage) || other.reportPage == reportPage)&&(identical(other.reportTotal, reportTotal) || other.reportTotal == reportTotal));
}


@override
int get hashCode => Object.hash(runtimeType,currentSection,isProcessing,errorMessage,successMessage,const DeepCollectionEquality().hash(_videos),videoPage,videoTotal,videoStatusFilter,const DeepCollectionEquality().hash(_users),userPage,userTotal,userQuery,const DeepCollectionEquality().hash(_hotSearches),const DeepCollectionEquality().hash(_reports),reportPage,reportTotal);

@override
String toString() {
  return 'AdminState(currentSection: $currentSection, isProcessing: $isProcessing, errorMessage: $errorMessage, successMessage: $successMessage, videos: $videos, videoPage: $videoPage, videoTotal: $videoTotal, videoStatusFilter: $videoStatusFilter, users: $users, userPage: $userPage, userTotal: $userTotal, userQuery: $userQuery, hotSearches: $hotSearches, reports: $reports, reportPage: $reportPage, reportTotal: $reportTotal)';
}


}

/// @nodoc
abstract mixin class _$AdminStateCopyWith<$Res> implements $AdminStateCopyWith<$Res> {
  factory _$AdminStateCopyWith(_AdminState value, $Res Function(_AdminState) _then) = __$AdminStateCopyWithImpl;
@override @useResult
$Res call({
 AdminSection currentSection, bool isProcessing, String? errorMessage, String? successMessage, List<VideoModel> videos, int videoPage, int videoTotal, int? videoStatusFilter, List<UserModel> users, int userPage, int userTotal, String? userQuery, List<Map<String, dynamic>> hotSearches, List<Map<String, dynamic>> reports, int reportPage, int reportTotal
});




}
/// @nodoc
class __$AdminStateCopyWithImpl<$Res>
    implements _$AdminStateCopyWith<$Res> {
  __$AdminStateCopyWithImpl(this._self, this._then);

  final _AdminState _self;
  final $Res Function(_AdminState) _then;

/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentSection = null,Object? isProcessing = null,Object? errorMessage = freezed,Object? successMessage = freezed,Object? videos = null,Object? videoPage = null,Object? videoTotal = null,Object? videoStatusFilter = freezed,Object? users = null,Object? userPage = null,Object? userTotal = null,Object? userQuery = freezed,Object? hotSearches = null,Object? reports = null,Object? reportPage = null,Object? reportTotal = null,}) {
  return _then(_AdminState(
currentSection: null == currentSection ? _self.currentSection : currentSection // ignore: cast_nullable_to_non_nullable
as AdminSection,isProcessing: null == isProcessing ? _self.isProcessing : isProcessing // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,videoPage: null == videoPage ? _self.videoPage : videoPage // ignore: cast_nullable_to_non_nullable
as int,videoTotal: null == videoTotal ? _self.videoTotal : videoTotal // ignore: cast_nullable_to_non_nullable
as int,videoStatusFilter: freezed == videoStatusFilter ? _self.videoStatusFilter : videoStatusFilter // ignore: cast_nullable_to_non_nullable
as int?,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<UserModel>,userPage: null == userPage ? _self.userPage : userPage // ignore: cast_nullable_to_non_nullable
as int,userTotal: null == userTotal ? _self.userTotal : userTotal // ignore: cast_nullable_to_non_nullable
as int,userQuery: freezed == userQuery ? _self.userQuery : userQuery // ignore: cast_nullable_to_non_nullable
as String?,hotSearches: null == hotSearches ? _self._hotSearches : hotSearches // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,reportPage: null == reportPage ? _self.reportPage : reportPage // ignore: cast_nullable_to_non_nullable
as int,reportTotal: null == reportTotal ? _self.reportTotal : reportTotal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
