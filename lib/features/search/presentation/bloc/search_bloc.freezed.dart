// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent()';
}


}

/// @nodoc
class $SearchEventCopyWith<$Res>  {
$SearchEventCopyWith(SearchEvent _, $Res Function(SearchEvent) __);
}


/// Adds pattern-matching-related methods to [SearchEvent].
extension SearchEventPatterns on SearchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadInitialData value)?  loadInitialData,TResult Function( _ClearHistory value)?  clearHistory,TResult Function( _GetSuggestions value)?  getSuggestions,TResult Function( _SearchAll value)?  searchAll,TResult Function( _SearchVideos value)?  searchVideos,TResult Function( _SearchUsers value)?  searchUsers,TResult Function( _SearchHashtags value)?  searchHashtags,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadInitialData() when loadInitialData != null:
return loadInitialData(_that);case _ClearHistory() when clearHistory != null:
return clearHistory(_that);case _GetSuggestions() when getSuggestions != null:
return getSuggestions(_that);case _SearchAll() when searchAll != null:
return searchAll(_that);case _SearchVideos() when searchVideos != null:
return searchVideos(_that);case _SearchUsers() when searchUsers != null:
return searchUsers(_that);case _SearchHashtags() when searchHashtags != null:
return searchHashtags(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadInitialData value)  loadInitialData,required TResult Function( _ClearHistory value)  clearHistory,required TResult Function( _GetSuggestions value)  getSuggestions,required TResult Function( _SearchAll value)  searchAll,required TResult Function( _SearchVideos value)  searchVideos,required TResult Function( _SearchUsers value)  searchUsers,required TResult Function( _SearchHashtags value)  searchHashtags,}){
final _that = this;
switch (_that) {
case _LoadInitialData():
return loadInitialData(_that);case _ClearHistory():
return clearHistory(_that);case _GetSuggestions():
return getSuggestions(_that);case _SearchAll():
return searchAll(_that);case _SearchVideos():
return searchVideos(_that);case _SearchUsers():
return searchUsers(_that);case _SearchHashtags():
return searchHashtags(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadInitialData value)?  loadInitialData,TResult? Function( _ClearHistory value)?  clearHistory,TResult? Function( _GetSuggestions value)?  getSuggestions,TResult? Function( _SearchAll value)?  searchAll,TResult? Function( _SearchVideos value)?  searchVideos,TResult? Function( _SearchUsers value)?  searchUsers,TResult? Function( _SearchHashtags value)?  searchHashtags,}){
final _that = this;
switch (_that) {
case _LoadInitialData() when loadInitialData != null:
return loadInitialData(_that);case _ClearHistory() when clearHistory != null:
return clearHistory(_that);case _GetSuggestions() when getSuggestions != null:
return getSuggestions(_that);case _SearchAll() when searchAll != null:
return searchAll(_that);case _SearchVideos() when searchVideos != null:
return searchVideos(_that);case _SearchUsers() when searchUsers != null:
return searchUsers(_that);case _SearchHashtags() when searchHashtags != null:
return searchHashtags(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadInitialData,TResult Function()?  clearHistory,TResult Function( String keyword)?  getSuggestions,TResult Function( String keyword,  String type,  int page)?  searchAll,TResult Function( String keyword,  int page)?  searchVideos,TResult Function( String keyword,  int page)?  searchUsers,TResult Function( String keyword,  int page)?  searchHashtags,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadInitialData() when loadInitialData != null:
return loadInitialData();case _ClearHistory() when clearHistory != null:
return clearHistory();case _GetSuggestions() when getSuggestions != null:
return getSuggestions(_that.keyword);case _SearchAll() when searchAll != null:
return searchAll(_that.keyword,_that.type,_that.page);case _SearchVideos() when searchVideos != null:
return searchVideos(_that.keyword,_that.page);case _SearchUsers() when searchUsers != null:
return searchUsers(_that.keyword,_that.page);case _SearchHashtags() when searchHashtags != null:
return searchHashtags(_that.keyword,_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadInitialData,required TResult Function()  clearHistory,required TResult Function( String keyword)  getSuggestions,required TResult Function( String keyword,  String type,  int page)  searchAll,required TResult Function( String keyword,  int page)  searchVideos,required TResult Function( String keyword,  int page)  searchUsers,required TResult Function( String keyword,  int page)  searchHashtags,}) {final _that = this;
switch (_that) {
case _LoadInitialData():
return loadInitialData();case _ClearHistory():
return clearHistory();case _GetSuggestions():
return getSuggestions(_that.keyword);case _SearchAll():
return searchAll(_that.keyword,_that.type,_that.page);case _SearchVideos():
return searchVideos(_that.keyword,_that.page);case _SearchUsers():
return searchUsers(_that.keyword,_that.page);case _SearchHashtags():
return searchHashtags(_that.keyword,_that.page);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadInitialData,TResult? Function()?  clearHistory,TResult? Function( String keyword)?  getSuggestions,TResult? Function( String keyword,  String type,  int page)?  searchAll,TResult? Function( String keyword,  int page)?  searchVideos,TResult? Function( String keyword,  int page)?  searchUsers,TResult? Function( String keyword,  int page)?  searchHashtags,}) {final _that = this;
switch (_that) {
case _LoadInitialData() when loadInitialData != null:
return loadInitialData();case _ClearHistory() when clearHistory != null:
return clearHistory();case _GetSuggestions() when getSuggestions != null:
return getSuggestions(_that.keyword);case _SearchAll() when searchAll != null:
return searchAll(_that.keyword,_that.type,_that.page);case _SearchVideos() when searchVideos != null:
return searchVideos(_that.keyword,_that.page);case _SearchUsers() when searchUsers != null:
return searchUsers(_that.keyword,_that.page);case _SearchHashtags() when searchHashtags != null:
return searchHashtags(_that.keyword,_that.page);case _:
  return null;

}
}

}

/// @nodoc


class _LoadInitialData implements SearchEvent {
  const _LoadInitialData();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadInitialData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.loadInitialData()';
}


}




/// @nodoc


class _ClearHistory implements SearchEvent {
  const _ClearHistory();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearHistory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SearchEvent.clearHistory()';
}


}




/// @nodoc


class _GetSuggestions implements SearchEvent {
  const _GetSuggestions({required this.keyword});
  

 final  String keyword;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetSuggestionsCopyWith<_GetSuggestions> get copyWith => __$GetSuggestionsCopyWithImpl<_GetSuggestions>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetSuggestions&&(identical(other.keyword, keyword) || other.keyword == keyword));
}


@override
int get hashCode => Object.hash(runtimeType,keyword);

@override
String toString() {
  return 'SearchEvent.getSuggestions(keyword: $keyword)';
}


}

/// @nodoc
abstract mixin class _$GetSuggestionsCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$GetSuggestionsCopyWith(_GetSuggestions value, $Res Function(_GetSuggestions) _then) = __$GetSuggestionsCopyWithImpl;
@useResult
$Res call({
 String keyword
});




}
/// @nodoc
class __$GetSuggestionsCopyWithImpl<$Res>
    implements _$GetSuggestionsCopyWith<$Res> {
  __$GetSuggestionsCopyWithImpl(this._self, this._then);

  final _GetSuggestions _self;
  final $Res Function(_GetSuggestions) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyword = null,}) {
  return _then(_GetSuggestions(
keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SearchAll implements SearchEvent {
  const _SearchAll({required this.keyword, this.type = 'all', this.page = 1});
  

 final  String keyword;
@JsonKey() final  String type;
@JsonKey() final  int page;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchAllCopyWith<_SearchAll> get copyWith => __$SearchAllCopyWithImpl<_SearchAll>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchAll&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.type, type) || other.type == type)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,keyword,type,page);

@override
String toString() {
  return 'SearchEvent.searchAll(keyword: $keyword, type: $type, page: $page)';
}


}

/// @nodoc
abstract mixin class _$SearchAllCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$SearchAllCopyWith(_SearchAll value, $Res Function(_SearchAll) _then) = __$SearchAllCopyWithImpl;
@useResult
$Res call({
 String keyword, String type, int page
});




}
/// @nodoc
class __$SearchAllCopyWithImpl<$Res>
    implements _$SearchAllCopyWith<$Res> {
  __$SearchAllCopyWithImpl(this._self, this._then);

  final _SearchAll _self;
  final $Res Function(_SearchAll) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyword = null,Object? type = null,Object? page = null,}) {
  return _then(_SearchAll(
keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _SearchVideos implements SearchEvent {
  const _SearchVideos({required this.keyword, required this.page});
  

 final  String keyword;
 final  int page;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchVideosCopyWith<_SearchVideos> get copyWith => __$SearchVideosCopyWithImpl<_SearchVideos>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchVideos&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,keyword,page);

@override
String toString() {
  return 'SearchEvent.searchVideos(keyword: $keyword, page: $page)';
}


}

/// @nodoc
abstract mixin class _$SearchVideosCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$SearchVideosCopyWith(_SearchVideos value, $Res Function(_SearchVideos) _then) = __$SearchVideosCopyWithImpl;
@useResult
$Res call({
 String keyword, int page
});




}
/// @nodoc
class __$SearchVideosCopyWithImpl<$Res>
    implements _$SearchVideosCopyWith<$Res> {
  __$SearchVideosCopyWithImpl(this._self, this._then);

  final _SearchVideos _self;
  final $Res Function(_SearchVideos) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyword = null,Object? page = null,}) {
  return _then(_SearchVideos(
keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _SearchUsers implements SearchEvent {
  const _SearchUsers({required this.keyword, required this.page});
  

 final  String keyword;
 final  int page;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchUsersCopyWith<_SearchUsers> get copyWith => __$SearchUsersCopyWithImpl<_SearchUsers>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchUsers&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,keyword,page);

@override
String toString() {
  return 'SearchEvent.searchUsers(keyword: $keyword, page: $page)';
}


}

/// @nodoc
abstract mixin class _$SearchUsersCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$SearchUsersCopyWith(_SearchUsers value, $Res Function(_SearchUsers) _then) = __$SearchUsersCopyWithImpl;
@useResult
$Res call({
 String keyword, int page
});




}
/// @nodoc
class __$SearchUsersCopyWithImpl<$Res>
    implements _$SearchUsersCopyWith<$Res> {
  __$SearchUsersCopyWithImpl(this._self, this._then);

  final _SearchUsers _self;
  final $Res Function(_SearchUsers) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyword = null,Object? page = null,}) {
  return _then(_SearchUsers(
keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _SearchHashtags implements SearchEvent {
  const _SearchHashtags({required this.keyword, required this.page});
  

 final  String keyword;
 final  int page;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchHashtagsCopyWith<_SearchHashtags> get copyWith => __$SearchHashtagsCopyWithImpl<_SearchHashtags>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchHashtags&&(identical(other.keyword, keyword) || other.keyword == keyword)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,keyword,page);

@override
String toString() {
  return 'SearchEvent.searchHashtags(keyword: $keyword, page: $page)';
}


}

/// @nodoc
abstract mixin class _$SearchHashtagsCopyWith<$Res> implements $SearchEventCopyWith<$Res> {
  factory _$SearchHashtagsCopyWith(_SearchHashtags value, $Res Function(_SearchHashtags) _then) = __$SearchHashtagsCopyWithImpl;
@useResult
$Res call({
 String keyword, int page
});




}
/// @nodoc
class __$SearchHashtagsCopyWithImpl<$Res>
    implements _$SearchHashtagsCopyWith<$Res> {
  __$SearchHashtagsCopyWithImpl(this._self, this._then);

  final _SearchHashtags _self;
  final $Res Function(_SearchHashtags) _then;

/// Create a copy of SearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyword = null,Object? page = null,}) {
  return _then(_SearchHashtags(
keyword: null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SearchState {

// Initial/Default data
 List<HotSearchEntity> get hotSearches; List<SearchHistoryEntity> get searchHistory; List<String> get suggestions;// Search Result (Comprehensive)
 SearchResponseEntity? get searchResponse;// Specific search results (with pagination)
 List<VideoEntity> get videos; bool get hasReachedMaxVideos; List<UserEntity> get users; bool get hasReachedMaxUsers; List<HashtagEntity> get hashtags; bool get hasReachedMaxHashtags;// UI Status
 bool get isLoading; bool get isSuggestionsLoading; String? get errorMessage;
/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchStateCopyWith<SearchState> get copyWith => _$SearchStateCopyWithImpl<SearchState>(this as SearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchState&&const DeepCollectionEquality().equals(other.hotSearches, hotSearches)&&const DeepCollectionEquality().equals(other.searchHistory, searchHistory)&&const DeepCollectionEquality().equals(other.suggestions, suggestions)&&(identical(other.searchResponse, searchResponse) || other.searchResponse == searchResponse)&&const DeepCollectionEquality().equals(other.videos, videos)&&(identical(other.hasReachedMaxVideos, hasReachedMaxVideos) || other.hasReachedMaxVideos == hasReachedMaxVideos)&&const DeepCollectionEquality().equals(other.users, users)&&(identical(other.hasReachedMaxUsers, hasReachedMaxUsers) || other.hasReachedMaxUsers == hasReachedMaxUsers)&&const DeepCollectionEquality().equals(other.hashtags, hashtags)&&(identical(other.hasReachedMaxHashtags, hasReachedMaxHashtags) || other.hasReachedMaxHashtags == hasReachedMaxHashtags)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSuggestionsLoading, isSuggestionsLoading) || other.isSuggestionsLoading == isSuggestionsLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(hotSearches),const DeepCollectionEquality().hash(searchHistory),const DeepCollectionEquality().hash(suggestions),searchResponse,const DeepCollectionEquality().hash(videos),hasReachedMaxVideos,const DeepCollectionEquality().hash(users),hasReachedMaxUsers,const DeepCollectionEquality().hash(hashtags),hasReachedMaxHashtags,isLoading,isSuggestionsLoading,errorMessage);

@override
String toString() {
  return 'SearchState(hotSearches: $hotSearches, searchHistory: $searchHistory, suggestions: $suggestions, searchResponse: $searchResponse, videos: $videos, hasReachedMaxVideos: $hasReachedMaxVideos, users: $users, hasReachedMaxUsers: $hasReachedMaxUsers, hashtags: $hashtags, hasReachedMaxHashtags: $hasReachedMaxHashtags, isLoading: $isLoading, isSuggestionsLoading: $isSuggestionsLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $SearchStateCopyWith<$Res>  {
  factory $SearchStateCopyWith(SearchState value, $Res Function(SearchState) _then) = _$SearchStateCopyWithImpl;
@useResult
$Res call({
 List<HotSearchEntity> hotSearches, List<SearchHistoryEntity> searchHistory, List<String> suggestions, SearchResponseEntity? searchResponse, List<VideoEntity> videos, bool hasReachedMaxVideos, List<UserEntity> users, bool hasReachedMaxUsers, List<HashtagEntity> hashtags, bool hasReachedMaxHashtags, bool isLoading, bool isSuggestionsLoading, String? errorMessage
});


$SearchResponseEntityCopyWith<$Res>? get searchResponse;

}
/// @nodoc
class _$SearchStateCopyWithImpl<$Res>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._self, this._then);

  final SearchState _self;
  final $Res Function(SearchState) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hotSearches = null,Object? searchHistory = null,Object? suggestions = null,Object? searchResponse = freezed,Object? videos = null,Object? hasReachedMaxVideos = null,Object? users = null,Object? hasReachedMaxUsers = null,Object? hashtags = null,Object? hasReachedMaxHashtags = null,Object? isLoading = null,Object? isSuggestionsLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
hotSearches: null == hotSearches ? _self.hotSearches : hotSearches // ignore: cast_nullable_to_non_nullable
as List<HotSearchEntity>,searchHistory: null == searchHistory ? _self.searchHistory : searchHistory // ignore: cast_nullable_to_non_nullable
as List<SearchHistoryEntity>,suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<String>,searchResponse: freezed == searchResponse ? _self.searchResponse : searchResponse // ignore: cast_nullable_to_non_nullable
as SearchResponseEntity?,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,hasReachedMaxVideos: null == hasReachedMaxVideos ? _self.hasReachedMaxVideos : hasReachedMaxVideos // ignore: cast_nullable_to_non_nullable
as bool,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<UserEntity>,hasReachedMaxUsers: null == hasReachedMaxUsers ? _self.hasReachedMaxUsers : hasReachedMaxUsers // ignore: cast_nullable_to_non_nullable
as bool,hashtags: null == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<HashtagEntity>,hasReachedMaxHashtags: null == hasReachedMaxHashtags ? _self.hasReachedMaxHashtags : hasReachedMaxHashtags // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSuggestionsLoading: null == isSuggestionsLoading ? _self.isSuggestionsLoading : isSuggestionsLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchResponseEntityCopyWith<$Res>? get searchResponse {
    if (_self.searchResponse == null) {
    return null;
  }

  return $SearchResponseEntityCopyWith<$Res>(_self.searchResponse!, (value) {
    return _then(_self.copyWith(searchResponse: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchState].
extension SearchStatePatterns on SearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchState value)  $default,){
final _that = this;
switch (_that) {
case _SearchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchState value)?  $default,){
final _that = this;
switch (_that) {
case _SearchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HotSearchEntity> hotSearches,  List<SearchHistoryEntity> searchHistory,  List<String> suggestions,  SearchResponseEntity? searchResponse,  List<VideoEntity> videos,  bool hasReachedMaxVideos,  List<UserEntity> users,  bool hasReachedMaxUsers,  List<HashtagEntity> hashtags,  bool hasReachedMaxHashtags,  bool isLoading,  bool isSuggestionsLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchState() when $default != null:
return $default(_that.hotSearches,_that.searchHistory,_that.suggestions,_that.searchResponse,_that.videos,_that.hasReachedMaxVideos,_that.users,_that.hasReachedMaxUsers,_that.hashtags,_that.hasReachedMaxHashtags,_that.isLoading,_that.isSuggestionsLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HotSearchEntity> hotSearches,  List<SearchHistoryEntity> searchHistory,  List<String> suggestions,  SearchResponseEntity? searchResponse,  List<VideoEntity> videos,  bool hasReachedMaxVideos,  List<UserEntity> users,  bool hasReachedMaxUsers,  List<HashtagEntity> hashtags,  bool hasReachedMaxHashtags,  bool isLoading,  bool isSuggestionsLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _SearchState():
return $default(_that.hotSearches,_that.searchHistory,_that.suggestions,_that.searchResponse,_that.videos,_that.hasReachedMaxVideos,_that.users,_that.hasReachedMaxUsers,_that.hashtags,_that.hasReachedMaxHashtags,_that.isLoading,_that.isSuggestionsLoading,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HotSearchEntity> hotSearches,  List<SearchHistoryEntity> searchHistory,  List<String> suggestions,  SearchResponseEntity? searchResponse,  List<VideoEntity> videos,  bool hasReachedMaxVideos,  List<UserEntity> users,  bool hasReachedMaxUsers,  List<HashtagEntity> hashtags,  bool hasReachedMaxHashtags,  bool isLoading,  bool isSuggestionsLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _SearchState() when $default != null:
return $default(_that.hotSearches,_that.searchHistory,_that.suggestions,_that.searchResponse,_that.videos,_that.hasReachedMaxVideos,_that.users,_that.hasReachedMaxUsers,_that.hashtags,_that.hasReachedMaxHashtags,_that.isLoading,_that.isSuggestionsLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SearchState implements SearchState {
  const _SearchState({final  List<HotSearchEntity> hotSearches = const [], final  List<SearchHistoryEntity> searchHistory = const [], final  List<String> suggestions = const [], this.searchResponse, final  List<VideoEntity> videos = const [], this.hasReachedMaxVideos = false, final  List<UserEntity> users = const [], this.hasReachedMaxUsers = false, final  List<HashtagEntity> hashtags = const [], this.hasReachedMaxHashtags = false, this.isLoading = false, this.isSuggestionsLoading = false, this.errorMessage}): _hotSearches = hotSearches,_searchHistory = searchHistory,_suggestions = suggestions,_videos = videos,_users = users,_hashtags = hashtags;
  

// Initial/Default data
 final  List<HotSearchEntity> _hotSearches;
// Initial/Default data
@override@JsonKey() List<HotSearchEntity> get hotSearches {
  if (_hotSearches is EqualUnmodifiableListView) return _hotSearches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hotSearches);
}

 final  List<SearchHistoryEntity> _searchHistory;
@override@JsonKey() List<SearchHistoryEntity> get searchHistory {
  if (_searchHistory is EqualUnmodifiableListView) return _searchHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_searchHistory);
}

 final  List<String> _suggestions;
@override@JsonKey() List<String> get suggestions {
  if (_suggestions is EqualUnmodifiableListView) return _suggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestions);
}

// Search Result (Comprehensive)
@override final  SearchResponseEntity? searchResponse;
// Specific search results (with pagination)
 final  List<VideoEntity> _videos;
// Specific search results (with pagination)
@override@JsonKey() List<VideoEntity> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}

@override@JsonKey() final  bool hasReachedMaxVideos;
 final  List<UserEntity> _users;
@override@JsonKey() List<UserEntity> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

@override@JsonKey() final  bool hasReachedMaxUsers;
 final  List<HashtagEntity> _hashtags;
@override@JsonKey() List<HashtagEntity> get hashtags {
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hashtags);
}

@override@JsonKey() final  bool hasReachedMaxHashtags;
// UI Status
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSuggestionsLoading;
@override final  String? errorMessage;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchStateCopyWith<_SearchState> get copyWith => __$SearchStateCopyWithImpl<_SearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchState&&const DeepCollectionEquality().equals(other._hotSearches, _hotSearches)&&const DeepCollectionEquality().equals(other._searchHistory, _searchHistory)&&const DeepCollectionEquality().equals(other._suggestions, _suggestions)&&(identical(other.searchResponse, searchResponse) || other.searchResponse == searchResponse)&&const DeepCollectionEquality().equals(other._videos, _videos)&&(identical(other.hasReachedMaxVideos, hasReachedMaxVideos) || other.hasReachedMaxVideos == hasReachedMaxVideos)&&const DeepCollectionEquality().equals(other._users, _users)&&(identical(other.hasReachedMaxUsers, hasReachedMaxUsers) || other.hasReachedMaxUsers == hasReachedMaxUsers)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&(identical(other.hasReachedMaxHashtags, hasReachedMaxHashtags) || other.hasReachedMaxHashtags == hasReachedMaxHashtags)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSuggestionsLoading, isSuggestionsLoading) || other.isSuggestionsLoading == isSuggestionsLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_hotSearches),const DeepCollectionEquality().hash(_searchHistory),const DeepCollectionEquality().hash(_suggestions),searchResponse,const DeepCollectionEquality().hash(_videos),hasReachedMaxVideos,const DeepCollectionEquality().hash(_users),hasReachedMaxUsers,const DeepCollectionEquality().hash(_hashtags),hasReachedMaxHashtags,isLoading,isSuggestionsLoading,errorMessage);

@override
String toString() {
  return 'SearchState(hotSearches: $hotSearches, searchHistory: $searchHistory, suggestions: $suggestions, searchResponse: $searchResponse, videos: $videos, hasReachedMaxVideos: $hasReachedMaxVideos, users: $users, hasReachedMaxUsers: $hasReachedMaxUsers, hashtags: $hashtags, hasReachedMaxHashtags: $hasReachedMaxHashtags, isLoading: $isLoading, isSuggestionsLoading: $isSuggestionsLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$SearchStateCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory _$SearchStateCopyWith(_SearchState value, $Res Function(_SearchState) _then) = __$SearchStateCopyWithImpl;
@override @useResult
$Res call({
 List<HotSearchEntity> hotSearches, List<SearchHistoryEntity> searchHistory, List<String> suggestions, SearchResponseEntity? searchResponse, List<VideoEntity> videos, bool hasReachedMaxVideos, List<UserEntity> users, bool hasReachedMaxUsers, List<HashtagEntity> hashtags, bool hasReachedMaxHashtags, bool isLoading, bool isSuggestionsLoading, String? errorMessage
});


@override $SearchResponseEntityCopyWith<$Res>? get searchResponse;

}
/// @nodoc
class __$SearchStateCopyWithImpl<$Res>
    implements _$SearchStateCopyWith<$Res> {
  __$SearchStateCopyWithImpl(this._self, this._then);

  final _SearchState _self;
  final $Res Function(_SearchState) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hotSearches = null,Object? searchHistory = null,Object? suggestions = null,Object? searchResponse = freezed,Object? videos = null,Object? hasReachedMaxVideos = null,Object? users = null,Object? hasReachedMaxUsers = null,Object? hashtags = null,Object? hasReachedMaxHashtags = null,Object? isLoading = null,Object? isSuggestionsLoading = null,Object? errorMessage = freezed,}) {
  return _then(_SearchState(
hotSearches: null == hotSearches ? _self._hotSearches : hotSearches // ignore: cast_nullable_to_non_nullable
as List<HotSearchEntity>,searchHistory: null == searchHistory ? _self._searchHistory : searchHistory // ignore: cast_nullable_to_non_nullable
as List<SearchHistoryEntity>,suggestions: null == suggestions ? _self._suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<String>,searchResponse: freezed == searchResponse ? _self.searchResponse : searchResponse // ignore: cast_nullable_to_non_nullable
as SearchResponseEntity?,videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,hasReachedMaxVideos: null == hasReachedMaxVideos ? _self.hasReachedMaxVideos : hasReachedMaxVideos // ignore: cast_nullable_to_non_nullable
as bool,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<UserEntity>,hasReachedMaxUsers: null == hasReachedMaxUsers ? _self.hasReachedMaxUsers : hasReachedMaxUsers // ignore: cast_nullable_to_non_nullable
as bool,hashtags: null == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<HashtagEntity>,hasReachedMaxHashtags: null == hasReachedMaxHashtags ? _self.hasReachedMaxHashtags : hasReachedMaxHashtags // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSuggestionsLoading: null == isSuggestionsLoading ? _self.isSuggestionsLoading : isSuggestionsLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchResponseEntityCopyWith<$Res>? get searchResponse {
    if (_self.searchResponse == null) {
    return null;
  }

  return $SearchResponseEntityCopyWith<$Res>(_self.searchResponse!, (value) {
    return _then(_self.copyWith(searchResponse: value));
  });
}
}

// dart format on
