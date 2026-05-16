// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserEntity {

 int get id; String get username; String? get email; String? get nickname; String? get avatar; String? get backgroundImage; String? get bio; String? get phone; int get followCount; int get followerCount; int get likesCount; int get favoriteCount; int get videoCount; bool get isVerified; bool get isFollowed; bool get showFavorites; bool get showLikes; bool get showFollowing; bool get showFollowers; List<VideoEntity> get videos; DateTime? get birthdate; int? get gender; String? get province; String? get city; DateTime? get createdAt; DateTime? get updatedAt;
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEntityCopyWith<UserEntity> get copyWith => _$UserEntityCopyWithImpl<UserEntity>(this as UserEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.followCount, followCount) || other.followCount == followCount)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed)&&(identical(other.showFavorites, showFavorites) || other.showFavorites == showFavorites)&&(identical(other.showLikes, showLikes) || other.showLikes == showLikes)&&(identical(other.showFollowing, showFollowing) || other.showFollowing == showFollowing)&&(identical(other.showFollowers, showFollowers) || other.showFollowers == showFollowers)&&const DeepCollectionEquality().equals(other.videos, videos)&&(identical(other.birthdate, birthdate) || other.birthdate == birthdate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.province, province) || other.province == province)&&(identical(other.city, city) || other.city == city)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,username,email,nickname,avatar,backgroundImage,bio,phone,followCount,followerCount,likesCount,favoriteCount,videoCount,isVerified,isFollowed,showFavorites,showLikes,showFollowing,showFollowers,const DeepCollectionEquality().hash(videos),birthdate,gender,province,city,createdAt,updatedAt]);

@override
String toString() {
  return 'UserEntity(id: $id, username: $username, email: $email, nickname: $nickname, avatar: $avatar, backgroundImage: $backgroundImage, bio: $bio, phone: $phone, followCount: $followCount, followerCount: $followerCount, likesCount: $likesCount, favoriteCount: $favoriteCount, videoCount: $videoCount, isVerified: $isVerified, isFollowed: $isFollowed, showFavorites: $showFavorites, showLikes: $showLikes, showFollowing: $showFollowing, showFollowers: $showFollowers, videos: $videos, birthdate: $birthdate, gender: $gender, province: $province, city: $city, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $UserEntityCopyWith<$Res>  {
  factory $UserEntityCopyWith(UserEntity value, $Res Function(UserEntity) _then) = _$UserEntityCopyWithImpl;
@useResult
$Res call({
 int id, String username, String? email, String? nickname, String? avatar, String? backgroundImage, String? bio, String? phone, int followCount, int followerCount, int likesCount, int favoriteCount, int videoCount, bool isVerified, bool isFollowed, bool showFavorites, bool showLikes, bool showFollowing, bool showFollowers, List<VideoEntity> videos, DateTime? birthdate, int? gender, String? province, String? city, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$UserEntityCopyWithImpl<$Res>
    implements $UserEntityCopyWith<$Res> {
  _$UserEntityCopyWithImpl(this._self, this._then);

  final UserEntity _self;
  final $Res Function(UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? nickname = freezed,Object? avatar = freezed,Object? backgroundImage = freezed,Object? bio = freezed,Object? phone = freezed,Object? followCount = null,Object? followerCount = null,Object? likesCount = null,Object? favoriteCount = null,Object? videoCount = null,Object? isVerified = null,Object? isFollowed = null,Object? showFavorites = null,Object? showLikes = null,Object? showFollowing = null,Object? showFollowers = null,Object? videos = null,Object? birthdate = freezed,Object? gender = freezed,Object? province = freezed,Object? city = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,backgroundImage: freezed == backgroundImage ? _self.backgroundImage : backgroundImage // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,followCount: null == followCount ? _self.followCount : followCount // ignore: cast_nullable_to_non_nullable
as int,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,videoCount: null == videoCount ? _self.videoCount : videoCount // ignore: cast_nullable_to_non_nullable
as int,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,showFavorites: null == showFavorites ? _self.showFavorites : showFavorites // ignore: cast_nullable_to_non_nullable
as bool,showLikes: null == showLikes ? _self.showLikes : showLikes // ignore: cast_nullable_to_non_nullable
as bool,showFollowing: null == showFollowing ? _self.showFollowing : showFollowing // ignore: cast_nullable_to_non_nullable
as bool,showFollowers: null == showFollowers ? _self.showFollowers : showFollowers // ignore: cast_nullable_to_non_nullable
as bool,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,birthdate: freezed == birthdate ? _self.birthdate : birthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEntity].
extension UserEntityPatterns on UserEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  String? nickname,  String? avatar,  String? backgroundImage,  String? bio,  String? phone,  int followCount,  int followerCount,  int likesCount,  int favoriteCount,  int videoCount,  bool isVerified,  bool isFollowed,  bool showFavorites,  bool showLikes,  bool showFollowing,  bool showFollowers,  List<VideoEntity> videos,  DateTime? birthdate,  int? gender,  String? province,  String? city,  DateTime? createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.nickname,_that.avatar,_that.backgroundImage,_that.bio,_that.phone,_that.followCount,_that.followerCount,_that.likesCount,_that.favoriteCount,_that.videoCount,_that.isVerified,_that.isFollowed,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers,_that.videos,_that.birthdate,_that.gender,_that.province,_that.city,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  String? nickname,  String? avatar,  String? backgroundImage,  String? bio,  String? phone,  int followCount,  int followerCount,  int likesCount,  int favoriteCount,  int videoCount,  bool isVerified,  bool isFollowed,  bool showFavorites,  bool showLikes,  bool showFollowing,  bool showFollowers,  List<VideoEntity> videos,  DateTime? birthdate,  int? gender,  String? province,  String? city,  DateTime? createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserEntity():
return $default(_that.id,_that.username,_that.email,_that.nickname,_that.avatar,_that.backgroundImage,_that.bio,_that.phone,_that.followCount,_that.followerCount,_that.likesCount,_that.favoriteCount,_that.videoCount,_that.isVerified,_that.isFollowed,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers,_that.videos,_that.birthdate,_that.gender,_that.province,_that.city,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String? email,  String? nickname,  String? avatar,  String? backgroundImage,  String? bio,  String? phone,  int followCount,  int followerCount,  int likesCount,  int favoriteCount,  int videoCount,  bool isVerified,  bool isFollowed,  bool showFavorites,  bool showLikes,  bool showFollowing,  bool showFollowers,  List<VideoEntity> videos,  DateTime? birthdate,  int? gender,  String? province,  String? city,  DateTime? createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.nickname,_that.avatar,_that.backgroundImage,_that.bio,_that.phone,_that.followCount,_that.followerCount,_that.likesCount,_that.favoriteCount,_that.videoCount,_that.isVerified,_that.isFollowed,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers,_that.videos,_that.birthdate,_that.gender,_that.province,_that.city,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _UserEntity extends UserEntity {
  const _UserEntity({required this.id, required this.username, this.email, this.nickname, this.avatar, this.backgroundImage, this.bio, this.phone, this.followCount = 0, this.followerCount = 0, this.likesCount = 0, this.favoriteCount = 0, this.videoCount = 0, this.isVerified = false, this.isFollowed = false, this.showFavorites = true, this.showLikes = true, this.showFollowing = true, this.showFollowers = true, final  List<VideoEntity> videos = const [], this.birthdate, this.gender, this.province, this.city, this.createdAt, this.updatedAt}): _videos = videos,super._();
  

@override final  int id;
@override final  String username;
@override final  String? email;
@override final  String? nickname;
@override final  String? avatar;
@override final  String? backgroundImage;
@override final  String? bio;
@override final  String? phone;
@override@JsonKey() final  int followCount;
@override@JsonKey() final  int followerCount;
@override@JsonKey() final  int likesCount;
@override@JsonKey() final  int favoriteCount;
@override@JsonKey() final  int videoCount;
@override@JsonKey() final  bool isVerified;
@override@JsonKey() final  bool isFollowed;
@override@JsonKey() final  bool showFavorites;
@override@JsonKey() final  bool showLikes;
@override@JsonKey() final  bool showFollowing;
@override@JsonKey() final  bool showFollowers;
 final  List<VideoEntity> _videos;
@override@JsonKey() List<VideoEntity> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}

@override final  DateTime? birthdate;
@override final  int? gender;
@override final  String? province;
@override final  String? city;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEntityCopyWith<_UserEntity> get copyWith => __$UserEntityCopyWithImpl<_UserEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.followCount, followCount) || other.followCount == followCount)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed)&&(identical(other.showFavorites, showFavorites) || other.showFavorites == showFavorites)&&(identical(other.showLikes, showLikes) || other.showLikes == showLikes)&&(identical(other.showFollowing, showFollowing) || other.showFollowing == showFollowing)&&(identical(other.showFollowers, showFollowers) || other.showFollowers == showFollowers)&&const DeepCollectionEquality().equals(other._videos, _videos)&&(identical(other.birthdate, birthdate) || other.birthdate == birthdate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.province, province) || other.province == province)&&(identical(other.city, city) || other.city == city)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,username,email,nickname,avatar,backgroundImage,bio,phone,followCount,followerCount,likesCount,favoriteCount,videoCount,isVerified,isFollowed,showFavorites,showLikes,showFollowing,showFollowers,const DeepCollectionEquality().hash(_videos),birthdate,gender,province,city,createdAt,updatedAt]);

@override
String toString() {
  return 'UserEntity(id: $id, username: $username, email: $email, nickname: $nickname, avatar: $avatar, backgroundImage: $backgroundImage, bio: $bio, phone: $phone, followCount: $followCount, followerCount: $followerCount, likesCount: $likesCount, favoriteCount: $favoriteCount, videoCount: $videoCount, isVerified: $isVerified, isFollowed: $isFollowed, showFavorites: $showFavorites, showLikes: $showLikes, showFollowing: $showFollowing, showFollowers: $showFollowers, videos: $videos, birthdate: $birthdate, gender: $gender, province: $province, city: $city, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserEntityCopyWith<$Res> implements $UserEntityCopyWith<$Res> {
  factory _$UserEntityCopyWith(_UserEntity value, $Res Function(_UserEntity) _then) = __$UserEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String? email, String? nickname, String? avatar, String? backgroundImage, String? bio, String? phone, int followCount, int followerCount, int likesCount, int favoriteCount, int videoCount, bool isVerified, bool isFollowed, bool showFavorites, bool showLikes, bool showFollowing, bool showFollowers, List<VideoEntity> videos, DateTime? birthdate, int? gender, String? province, String? city, DateTime? createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$UserEntityCopyWithImpl<$Res>
    implements _$UserEntityCopyWith<$Res> {
  __$UserEntityCopyWithImpl(this._self, this._then);

  final _UserEntity _self;
  final $Res Function(_UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? nickname = freezed,Object? avatar = freezed,Object? backgroundImage = freezed,Object? bio = freezed,Object? phone = freezed,Object? followCount = null,Object? followerCount = null,Object? likesCount = null,Object? favoriteCount = null,Object? videoCount = null,Object? isVerified = null,Object? isFollowed = null,Object? showFavorites = null,Object? showLikes = null,Object? showFollowing = null,Object? showFollowers = null,Object? videos = null,Object? birthdate = freezed,Object? gender = freezed,Object? province = freezed,Object? city = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,backgroundImage: freezed == backgroundImage ? _self.backgroundImage : backgroundImage // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,followCount: null == followCount ? _self.followCount : followCount // ignore: cast_nullable_to_non_nullable
as int,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,videoCount: null == videoCount ? _self.videoCount : videoCount // ignore: cast_nullable_to_non_nullable
as int,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,showFavorites: null == showFavorites ? _self.showFavorites : showFavorites // ignore: cast_nullable_to_non_nullable
as bool,showLikes: null == showLikes ? _self.showLikes : showLikes // ignore: cast_nullable_to_non_nullable
as bool,showFollowing: null == showFollowing ? _self.showFollowing : showFollowing // ignore: cast_nullable_to_non_nullable
as bool,showFollowers: null == showFollowers ? _self.showFollowers : showFollowers // ignore: cast_nullable_to_non_nullable
as bool,videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoEntity>,birthdate: freezed == birthdate ? _self.birthdate : birthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
