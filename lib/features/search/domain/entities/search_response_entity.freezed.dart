// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_response_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserWithVideosEntity {

 UserEntity get user; List<VideoEntity> get videos;
/// Create a copy of UserWithVideosEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserWithVideosEntityCopyWith<UserWithVideosEntity> get copyWith => _$UserWithVideosEntityCopyWithImpl<UserWithVideosEntity>(this as UserWithVideosEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserWithVideosEntity&&(identical(other.user, user) || other.user == user)&&const DeepCollectionEquality().equals(other.videos, videos));
}


@override
int get hashCode => Object.hash(runtimeType,user,const DeepCollectionEquality().hash(videos));

@override
String toString() {
  return 'UserWithVideosEntity(user: $user, videos: $videos)';
}


}

/// @nodoc
abstract mixin class $UserWithVideosEntityCopyWith<$Res>  {
  factory $UserWithVideosEntityCopyWith(UserWithVideosEntity value, $Res Function(UserWithVideosEntity) _then) = _$UserWithVideosEntityCopyWithImpl;
@useResult
$Res call({
 UserEntity user, List<VideoEntity> videos
});


$UserEntityCopyWith<$Res> get user;

}
/// @nodoc
class _$UserWithVideosEntityCopyWithImpl<$Res>
    implements $UserWithVideosEntityCopyWith<$Res> {
  _$UserWithVideosEntityCopyWithImpl(this._self, this._then);

  final UserWithVideosEntity _self;
  final $Res Function(UserWithVideosEntity) _then;

/// Create a copy of UserWithVideosEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? videos = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,
  ));
}
/// Create a copy of UserWithVideosEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get user {
  
  return $UserEntityCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserWithVideosEntity].
extension UserWithVideosEntityPatterns on UserWithVideosEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserWithVideosEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserWithVideosEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserWithVideosEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserWithVideosEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserWithVideosEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserWithVideosEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UserEntity user,  List<VideoEntity> videos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserWithVideosEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UserEntity user,  List<VideoEntity> videos)  $default,) {final _that = this;
switch (_that) {
case _UserWithVideosEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UserEntity user,  List<VideoEntity> videos)?  $default,) {final _that = this;
switch (_that) {
case _UserWithVideosEntity() when $default != null:
return $default(_that.user,_that.videos);case _:
  return null;

}
}

}

/// @nodoc


class _UserWithVideosEntity implements UserWithVideosEntity {
  const _UserWithVideosEntity({required this.user, final  List<VideoEntity> videos = const []}): _videos = videos;
  

@override final  UserEntity user;
 final  List<VideoEntity> _videos;
@override@JsonKey() List<VideoEntity> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}


/// Create a copy of UserWithVideosEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserWithVideosEntityCopyWith<_UserWithVideosEntity> get copyWith => __$UserWithVideosEntityCopyWithImpl<_UserWithVideosEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserWithVideosEntity&&(identical(other.user, user) || other.user == user)&&const DeepCollectionEquality().equals(other._videos, _videos));
}


@override
int get hashCode => Object.hash(runtimeType,user,const DeepCollectionEquality().hash(_videos));

@override
String toString() {
  return 'UserWithVideosEntity(user: $user, videos: $videos)';
}


}

/// @nodoc
abstract mixin class _$UserWithVideosEntityCopyWith<$Res> implements $UserWithVideosEntityCopyWith<$Res> {
  factory _$UserWithVideosEntityCopyWith(_UserWithVideosEntity value, $Res Function(_UserWithVideosEntity) _then) = __$UserWithVideosEntityCopyWithImpl;
@override @useResult
$Res call({
 UserEntity user, List<VideoEntity> videos
});


@override $UserEntityCopyWith<$Res> get user;

}
/// @nodoc
class __$UserWithVideosEntityCopyWithImpl<$Res>
    implements _$UserWithVideosEntityCopyWith<$Res> {
  __$UserWithVideosEntityCopyWithImpl(this._self, this._then);

  final _UserWithVideosEntity _self;
  final $Res Function(_UserWithVideosEntity) _then;

/// Create a copy of UserWithVideosEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? videos = null,}) {
  return _then(_UserWithVideosEntity(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,
  ));
}

/// Create a copy of UserWithVideosEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res> get user {
  
  return $UserEntityCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc
mixin _$SearchResponseEntity {

 List<VideoEntity> get videos; List<UserEntity> get users; List<HashtagEntity> get hashtags; UserWithVideosEntity? get bestMatchUser; int get total; int get page; int get pageSize;
/// Create a copy of SearchResponseEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResponseEntityCopyWith<SearchResponseEntity> get copyWith => _$SearchResponseEntityCopyWithImpl<SearchResponseEntity>(this as SearchResponseEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResponseEntity&&const DeepCollectionEquality().equals(other.videos, videos)&&const DeepCollectionEquality().equals(other.users, users)&&const DeepCollectionEquality().equals(other.hashtags, hashtags)&&(identical(other.bestMatchUser, bestMatchUser) || other.bestMatchUser == bestMatchUser)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(videos),const DeepCollectionEquality().hash(users),const DeepCollectionEquality().hash(hashtags),bestMatchUser,total,page,pageSize);

@override
String toString() {
  return 'SearchResponseEntity(videos: $videos, users: $users, hashtags: $hashtags, bestMatchUser: $bestMatchUser, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class $SearchResponseEntityCopyWith<$Res>  {
  factory $SearchResponseEntityCopyWith(SearchResponseEntity value, $Res Function(SearchResponseEntity) _then) = _$SearchResponseEntityCopyWithImpl;
@useResult
$Res call({
 List<VideoEntity> videos, List<UserEntity> users, List<HashtagEntity> hashtags, UserWithVideosEntity? bestMatchUser, int total, int page, int pageSize
});


$UserWithVideosEntityCopyWith<$Res>? get bestMatchUser;

}
/// @nodoc
class _$SearchResponseEntityCopyWithImpl<$Res>
    implements $SearchResponseEntityCopyWith<$Res> {
  _$SearchResponseEntityCopyWithImpl(this._self, this._then);

  final SearchResponseEntity _self;
  final $Res Function(SearchResponseEntity) _then;

/// Create a copy of SearchResponseEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? videos = null,Object? users = null,Object? hashtags = null,Object? bestMatchUser = freezed,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_self.copyWith(
videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<UserEntity>,hashtags: null == hashtags ? _self.hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<HashtagEntity>,bestMatchUser: freezed == bestMatchUser ? _self.bestMatchUser : bestMatchUser // ignore: cast_nullable_to_non_nullable
as UserWithVideosEntity?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of SearchResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserWithVideosEntityCopyWith<$Res>? get bestMatchUser {
    if (_self.bestMatchUser == null) {
    return null;
  }

  return $UserWithVideosEntityCopyWith<$Res>(_self.bestMatchUser!, (value) {
    return _then(_self.copyWith(bestMatchUser: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchResponseEntity].
extension SearchResponseEntityPatterns on SearchResponseEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResponseEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResponseEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResponseEntity value)  $default,){
final _that = this;
switch (_that) {
case _SearchResponseEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResponseEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResponseEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VideoEntity> videos,  List<UserEntity> users,  List<HashtagEntity> hashtags,  UserWithVideosEntity? bestMatchUser,  int total,  int page,  int pageSize)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResponseEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VideoEntity> videos,  List<UserEntity> users,  List<HashtagEntity> hashtags,  UserWithVideosEntity? bestMatchUser,  int total,  int page,  int pageSize)  $default,) {final _that = this;
switch (_that) {
case _SearchResponseEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VideoEntity> videos,  List<UserEntity> users,  List<HashtagEntity> hashtags,  UserWithVideosEntity? bestMatchUser,  int total,  int page,  int pageSize)?  $default,) {final _that = this;
switch (_that) {
case _SearchResponseEntity() when $default != null:
return $default(_that.videos,_that.users,_that.hashtags,_that.bestMatchUser,_that.total,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc


class _SearchResponseEntity implements SearchResponseEntity {
  const _SearchResponseEntity({final  List<VideoEntity> videos = const [], final  List<UserEntity> users = const [], final  List<HashtagEntity> hashtags = const [], this.bestMatchUser, required this.total, required this.page, required this.pageSize}): _videos = videos,_users = users,_hashtags = hashtags;
  

 final  List<VideoEntity> _videos;
@override@JsonKey() List<VideoEntity> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}

 final  List<UserEntity> _users;
@override@JsonKey() List<UserEntity> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

 final  List<HashtagEntity> _hashtags;
@override@JsonKey() List<HashtagEntity> get hashtags {
  if (_hashtags is EqualUnmodifiableListView) return _hashtags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hashtags);
}

@override final  UserWithVideosEntity? bestMatchUser;
@override final  int total;
@override final  int page;
@override final  int pageSize;

/// Create a copy of SearchResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResponseEntityCopyWith<_SearchResponseEntity> get copyWith => __$SearchResponseEntityCopyWithImpl<_SearchResponseEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResponseEntity&&const DeepCollectionEquality().equals(other._videos, _videos)&&const DeepCollectionEquality().equals(other._users, _users)&&const DeepCollectionEquality().equals(other._hashtags, _hashtags)&&(identical(other.bestMatchUser, bestMatchUser) || other.bestMatchUser == bestMatchUser)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_videos),const DeepCollectionEquality().hash(_users),const DeepCollectionEquality().hash(_hashtags),bestMatchUser,total,page,pageSize);

@override
String toString() {
  return 'SearchResponseEntity(videos: $videos, users: $users, hashtags: $hashtags, bestMatchUser: $bestMatchUser, total: $total, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$SearchResponseEntityCopyWith<$Res> implements $SearchResponseEntityCopyWith<$Res> {
  factory _$SearchResponseEntityCopyWith(_SearchResponseEntity value, $Res Function(_SearchResponseEntity) _then) = __$SearchResponseEntityCopyWithImpl;
@override @useResult
$Res call({
 List<VideoEntity> videos, List<UserEntity> users, List<HashtagEntity> hashtags, UserWithVideosEntity? bestMatchUser, int total, int page, int pageSize
});


@override $UserWithVideosEntityCopyWith<$Res>? get bestMatchUser;

}
/// @nodoc
class __$SearchResponseEntityCopyWithImpl<$Res>
    implements _$SearchResponseEntityCopyWith<$Res> {
  __$SearchResponseEntityCopyWithImpl(this._self, this._then);

  final _SearchResponseEntity _self;
  final $Res Function(_SearchResponseEntity) _then;

/// Create a copy of SearchResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? videos = null,Object? users = null,Object? hashtags = null,Object? bestMatchUser = freezed,Object? total = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_SearchResponseEntity(
videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<UserEntity>,hashtags: null == hashtags ? _self._hashtags : hashtags // ignore: cast_nullable_to_non_nullable
as List<HashtagEntity>,bestMatchUser: freezed == bestMatchUser ? _self.bestMatchUser : bestMatchUser // ignore: cast_nullable_to_non_nullable
as UserWithVideosEntity?,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of SearchResponseEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserWithVideosEntityCopyWith<$Res>? get bestMatchUser {
    if (_self.bestMatchUser == null) {
    return null;
  }

  return $UserWithVideosEntityCopyWith<$Res>(_self.bestMatchUser!, (value) {
    return _then(_self.copyWith(bestMatchUser: value));
  });
}
}

// dart format on
