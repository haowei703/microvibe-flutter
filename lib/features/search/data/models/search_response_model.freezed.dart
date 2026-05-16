// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserWithVideosModel {

 UserModel get user; List<VideoModel> get videos;
/// Create a copy of UserWithVideosModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserWithVideosModelCopyWith<UserWithVideosModel> get copyWith => _$UserWithVideosModelCopyWithImpl<UserWithVideosModel>(this as UserWithVideosModel, _$identity);

  /// Serializes this UserWithVideosModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserWithVideosModel&&(identical(other.user, user) || other.user == user)&&const DeepCollectionEquality().equals(other.videos, videos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,const DeepCollectionEquality().hash(videos));

@override
String toString() {
  return 'UserWithVideosModel(user: $user, videos: $videos)';
}


}

/// @nodoc
abstract mixin class $UserWithVideosModelCopyWith<$Res>  {
  factory $UserWithVideosModelCopyWith(UserWithVideosModel value, $Res Function(UserWithVideosModel) _then) = _$UserWithVideosModelCopyWithImpl;
@useResult
$Res call({
 UserModel user, List<VideoModel> videos
});


$UserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$UserWithVideosModelCopyWithImpl<$Res>
    implements $UserWithVideosModelCopyWith<$Res> {
  _$UserWithVideosModelCopyWithImpl(this._self, this._then);

  final UserWithVideosModel _self;
  final $Res Function(UserWithVideosModel) _then;

/// Create a copy of UserWithVideosModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? videos = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,
  ));
}
/// Create a copy of UserWithVideosModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserWithVideosModel].
extension UserWithVideosModelPatterns on UserWithVideosModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserWithVideosModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserWithVideosModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserWithVideosModel value)  $default,){
final _that = this;
switch (_that) {
case _UserWithVideosModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserWithVideosModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserWithVideosModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserModel user,  List<VideoModel> videos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserWithVideosModel() when $default != null:
return $default(_that.user,_that.videos);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserModel user,  List<VideoModel> videos)  $default,) {final _that = this;
switch (_that) {
case _UserWithVideosModel():
return $default(_that.user,_that.videos);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserModel user,  List<VideoModel> videos)?  $default,) {final _that = this;
switch (_that) {
case _UserWithVideosModel() when $default != null:
return $default(_that.user,_that.videos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserWithVideosModel extends UserWithVideosModel {
  const _UserWithVideosModel({required this.user, final  List<VideoModel> videos = const []}): _videos = videos,super._();
  factory _UserWithVideosModel.fromJson(Map<String, dynamic> json) => _$UserWithVideosModelFromJson(json);

@override final  UserModel user;
 final  List<VideoModel> _videos;
@override@JsonKey() List<VideoModel> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}


/// Create a copy of UserWithVideosModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserWithVideosModelCopyWith<_UserWithVideosModel> get copyWith => __$UserWithVideosModelCopyWithImpl<_UserWithVideosModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserWithVideosModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserWithVideosModel&&(identical(other.user, user) || other.user == user)&&const DeepCollectionEquality().equals(other._videos, _videos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,const DeepCollectionEquality().hash(_videos));

@override
String toString() {
  return 'UserWithVideosModel(user: $user, videos: $videos)';
}


}

/// @nodoc
abstract mixin class _$UserWithVideosModelCopyWith<$Res> implements $UserWithVideosModelCopyWith<$Res> {
  factory _$UserWithVideosModelCopyWith(_UserWithVideosModel value, $Res Function(_UserWithVideosModel) _then) = __$UserWithVideosModelCopyWithImpl;
@override @useResult
$Res call({
 UserModel user, List<VideoModel> videos
});


@override $UserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$UserWithVideosModelCopyWithImpl<$Res>
    implements _$UserWithVideosModelCopyWith<$Res> {
  __$UserWithVideosModelCopyWithImpl(this._self, this._then);

  final _UserWithVideosModel _self;
  final $Res Function(_UserWithVideosModel) _then;

/// Create a copy of UserWithVideosModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? videos = null,}) {
  return _then(_UserWithVideosModel(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserModel,videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,
  ));
}

/// Create a copy of UserWithVideosModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserModelCopyWith<$Res> get user {
  
  return $UserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$SearchResponseModel {

 List<VideoModel> get videos; List<UserModel> get users; List<HashtagModel> get hashtags;@JsonKey(name: 'best_match_user') UserWithVideosModel? get bestMatchUser; int get total; int get page;@JsonKey(name: 'page_size') int get pageSize;
/// Create a copy of SearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResponseModelCopyWith<SearchResponseModel> get copyWith => _$SearchResponseModelCopyWithImpl<SearchResponseModel>(this as SearchResponseModel, _$identity);

  /// Serializes this SearchResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResponseModel&&const DeepCollectionEquality().equals(other.videos, videos)&&const DeepCollectionEquality().equals(other.users, users)&&const DeepCollectionEquality().equals(other.hashtags, hashtags)&&(identical(other.bestMatchUser, bestMatchUser) || other.bestMatchUser == bestMatchUser)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(videos),const DeepCollectionEquality().hash(users),const DeepCollectionEquality().hash(hashtags),bestMatchUser,total,page,pageSize);

@override
String toString() {
  return 'SearchResponseModel(videos: $videos, users: $users, hashtags: $hashtags, bestMatchUser: $bestMatchUser, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class $SearchResponseModelCopyWith<$Res>  {
  factory $SearchResponseModelCopyWith(SearchResponseModel value, $Res Function(SearchResponseModel) _then) = _$SearchResponseModelCopyWithImpl;
@useResult
$Res call({
 List<VideoModel> videos, List<UserModel> users, List<HashtagModel> hashtags,@JsonKey(name: 'best_match_user') UserWithVideosModel? bestMatchUser, int total, int page,@JsonKey(name: 'page_size') int pageSize
});


$UserWithVideosModelCopyWith<$Res>? get bestMatchUser;

}
/// @nodoc
class _$SearchResponseModelCopyWithImpl<$Res>
    implements $SearchResponseModelCopyWith<$Res> {
  _$SearchResponseModelCopyWithImpl(this._self, this._then);

  final SearchResponseModel _self;
  final $Res Function(SearchResponseModel) _then;

/// Create a copy of SearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? videos = null,Object? users = null,Object? hashtags = null,Object? bestMatchUser = freezed,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_self.copyWith(
videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<UserModel>,hashtags: null == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<HashtagModel>,bestMatchUser: freezed == bestMatchUser ? _self.bestMatchUser : bestMatchUser // ignore: cast_nullable_to_non_nullable
as UserWithVideosModel?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of SearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserWithVideosModelCopyWith<$Res>? get bestMatchUser {
    if (_self.bestMatchUser == null) {
    return null;
  }

  return $UserWithVideosModelCopyWith<$Res>(_self.bestMatchUser!, (value) {
    return _then(_self.copyWith(bestMatchUser: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchResponseModel].
extension SearchResponseModelPatterns on SearchResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VideoModel> videos,  List<UserModel> users,  List<HashtagModel> hashtags, @JsonKey(name: 'best_match_user')  UserWithVideosModel? bestMatchUser,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResponseModel() when $default != null:
return $default(_that.videos,_that.users,_that.hashtags,_that.bestMatchUser,_that.total,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VideoModel> videos,  List<UserModel> users,  List<HashtagModel> hashtags, @JsonKey(name: 'best_match_user')  UserWithVideosModel? bestMatchUser,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _SearchResponseModel():
return $default(_that.videos,_that.users,_that.hashtags,_that.bestMatchUser,_that.total,_that.page,_that.pageSize);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VideoModel> videos,  List<UserModel> users,  List<HashtagModel> hashtags, @JsonKey(name: 'best_match_user')  UserWithVideosModel? bestMatchUser,  int total,  int page, @JsonKey(name: 'page_size')  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _SearchResponseModel() when $default != null:
return $default(_that.videos,_that.users,_that.hashtags,_that.bestMatchUser,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchResponseModel extends SearchResponseModel {
  const _SearchResponseModel({final  List<VideoModel> videos = const [], final  List<UserModel> users = const [], final  List<HashtagModel> hashtags = const [], @JsonKey(name: 'best_match_user') this.bestMatchUser, required this.total, required this.page, @JsonKey(name: 'page_size') required this.pageSize}): _videos = videos,_users = users,_hashtags = hashtags,super._();
  factory _SearchResponseModel.fromJson(Map<String, dynamic> json) => _$SearchResponseModelFromJson(json);

 final  List<VideoModel> _videos;
@override@JsonKey() List<VideoModel> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}

 final  List<UserModel> _users;
@override@JsonKey() List<UserModel> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

 final  List<HashtagModel> _hashtags;
@override@JsonKey() List<HashtagModel> get hashtags {
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hashtags);
}

@override@JsonKey(name: 'best_match_user') final  UserWithVideosModel? bestMatchUser;
@override final  int total;
@override final  int page;
@override@JsonKey(name: 'page_size') final  int pageSize;

/// Create a copy of SearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResponseModelCopyWith<_SearchResponseModel> get copyWith => __$SearchResponseModelCopyWithImpl<_SearchResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResponseModel&&const DeepCollectionEquality().equals(other._videos, _videos)&&const DeepCollectionEquality().equals(other._users, _users)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&(identical(other.bestMatchUser, bestMatchUser) || other.bestMatchUser == bestMatchUser)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_videos),const DeepCollectionEquality().hash(_users),const DeepCollectionEquality().hash(_hashtags),bestMatchUser,total,page,pageSize);

@override
String toString() {
  return 'SearchResponseModel(videos: $videos, users: $users, hashtags: $hashtags, bestMatchUser: $bestMatchUser, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$SearchResponseModelCopyWith<$Res> implements $SearchResponseModelCopyWith<$Res> {
  factory _$SearchResponseModelCopyWith(_SearchResponseModel value, $Res Function(_SearchResponseModel) _then) = __$SearchResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<VideoModel> videos, List<UserModel> users, List<HashtagModel> hashtags,@JsonKey(name: 'best_match_user') UserWithVideosModel? bestMatchUser, int total, int page,@JsonKey(name: 'page_size') int pageSize
});


@override $UserWithVideosModelCopyWith<$Res>? get bestMatchUser;

}
/// @nodoc
class __$SearchResponseModelCopyWithImpl<$Res>
    implements _$SearchResponseModelCopyWith<$Res> {
  __$SearchResponseModelCopyWithImpl(this._self, this._then);

  final _SearchResponseModel _self;
  final $Res Function(_SearchResponseModel) _then;

/// Create a copy of SearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? videos = null,Object? users = null,Object? hashtags = null,Object? bestMatchUser = freezed,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_SearchResponseModel(
videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<UserModel>,hashtags: null == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<HashtagModel>,bestMatchUser: freezed == bestMatchUser ? _self.bestMatchUser : bestMatchUser // ignore: cast_nullable_to_non_nullable
as UserWithVideosModel?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of SearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserWithVideosModelCopyWith<$Res>? get bestMatchUser {
    if (_self.bestMatchUser == null) {
    return null;
  }

  return $UserWithVideosModelCopyWith<$Res>(_self.bestMatchUser!, (value) {
    return _then(_self.copyWith(bestMatchUser: value));
  });
}
}

// dart format on
