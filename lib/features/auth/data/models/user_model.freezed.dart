// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

 int get id; String get username; String? get email; String? get nickname; String? get avatar;@JsonKey(name: 'background_image') String? get backgroundImage; String? get bio; String? get phone;@JsonKey(name: 'follow_count') int get followCount;@JsonKey(name: 'follower_count') int get followerCount;@JsonKey(name: 'like_count') int get likesCount;@JsonKey(name: 'favorite_count') int get favoriteCount;@JsonKey(name: 'video_count') int get videoCount;@JsonKey(name: 'is_verified') bool get isVerified;@JsonKey(name: 'show_favorites') bool get showFavorites;@JsonKey(name: 'show_likes') bool get showLikes;@JsonKey(name: 'show_following') bool get showFollowing;@JsonKey(name: 'show_followers') bool get showFollowers;@JsonKey(name: 'is_followed') bool get isFollowed; int get status;// 0: 禁用, 1: 正常
 List<VideoModel> get videos;@JsonKey(name: 'birthday') DateTime? get birthdate; int? get gender; String? get province; String? get city;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'updated_at') DateTime? get updatedAt;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.followCount, followCount) || other.followCount == followCount)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.showFavorites, showFavorites) || other.showFavorites == showFavorites)&&(identical(other.showLikes, showLikes) || other.showLikes == showLikes)&&(identical(other.showFollowing, showFollowing) || other.showFollowing == showFollowing)&&(identical(other.showFollowers, showFollowers) || other.showFollowers == showFollowers)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.videos, videos)&&(identical(other.birthdate, birthdate) || other.birthdate == birthdate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.province, province) || other.province == province)&&(identical(other.city, city) || other.city == city)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,username,email,nickname,avatar,backgroundImage,bio,phone,followCount,followerCount,likesCount,favoriteCount,videoCount,isVerified,showFavorites,showLikes,showFollowing,showFollowers,isFollowed,status,const DeepCollectionEquality().hash(videos),birthdate,gender,province,city,createdAt,updatedAt]);

@override
String toString() {
  return 'UserModel(id: $id, username: $username, email: $email, nickname: $nickname, avatar: $avatar, backgroundImage: $backgroundImage, bio: $bio, phone: $phone, followCount: $followCount, followerCount: $followerCount, likesCount: $likesCount, favoriteCount: $favoriteCount, videoCount: $videoCount, isVerified: $isVerified, showFavorites: $showFavorites, showLikes: $showLikes, showFollowing: $showFollowing, showFollowers: $showFollowers, isFollowed: $isFollowed, status: $status, videos: $videos, birthdate: $birthdate, gender: $gender, province: $province, city: $city, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 int id, String username, String? email, String? nickname, String? avatar,@JsonKey(name: 'background_image') String? backgroundImage, String? bio, String? phone,@JsonKey(name: 'follow_count') int followCount,@JsonKey(name: 'follower_count') int followerCount,@JsonKey(name: 'like_count') int likesCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'video_count') int videoCount,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'show_favorites') bool showFavorites,@JsonKey(name: 'show_likes') bool showLikes,@JsonKey(name: 'show_following') bool showFollowing,@JsonKey(name: 'show_followers') bool showFollowers,@JsonKey(name: 'is_followed') bool isFollowed, int status, List<VideoModel> videos,@JsonKey(name: 'birthday') DateTime? birthdate, int? gender, String? province, String? city,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? nickname = freezed,Object? avatar = freezed,Object? backgroundImage = freezed,Object? bio = freezed,Object? phone = freezed,Object? followCount = null,Object? followerCount = null,Object? likesCount = null,Object? favoriteCount = null,Object? videoCount = null,Object? isVerified = null,Object? showFavorites = null,Object? showLikes = null,Object? showFollowing = null,Object? showFollowers = null,Object? isFollowed = null,Object? status = null,Object? videos = null,Object? birthdate = freezed,Object? gender = freezed,Object? province = freezed,Object? city = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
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
as bool,showFavorites: null == showFavorites ? _self.showFavorites : showFavorites // ignore: cast_nullable_to_non_nullable
as bool,showLikes: null == showLikes ? _self.showLikes : showLikes // ignore: cast_nullable_to_non_nullable
as bool,showFollowing: null == showFollowing ? _self.showFollowing : showFollowing // ignore: cast_nullable_to_non_nullable
as bool,showFollowers: null == showFollowers ? _self.showFollowers : showFollowers // ignore: cast_nullable_to_non_nullable
as bool,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,videos: null == videos ? _self.videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,birthdate: freezed == birthdate ? _self.birthdate : birthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  String? nickname,  String? avatar, @JsonKey(name: 'background_image')  String? backgroundImage,  String? bio,  String? phone, @JsonKey(name: 'follow_count')  int followCount, @JsonKey(name: 'follower_count')  int followerCount, @JsonKey(name: 'like_count')  int likesCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'video_count')  int videoCount, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'show_favorites')  bool showFavorites, @JsonKey(name: 'show_likes')  bool showLikes, @JsonKey(name: 'show_following')  bool showFollowing, @JsonKey(name: 'show_followers')  bool showFollowers, @JsonKey(name: 'is_followed')  bool isFollowed,  int status,  List<VideoModel> videos, @JsonKey(name: 'birthday')  DateTime? birthdate,  int? gender,  String? province,  String? city, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.nickname,_that.avatar,_that.backgroundImage,_that.bio,_that.phone,_that.followCount,_that.followerCount,_that.likesCount,_that.favoriteCount,_that.videoCount,_that.isVerified,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers,_that.isFollowed,_that.status,_that.videos,_that.birthdate,_that.gender,_that.province,_that.city,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String? email,  String? nickname,  String? avatar, @JsonKey(name: 'background_image')  String? backgroundImage,  String? bio,  String? phone, @JsonKey(name: 'follow_count')  int followCount, @JsonKey(name: 'follower_count')  int followerCount, @JsonKey(name: 'like_count')  int likesCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'video_count')  int videoCount, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'show_favorites')  bool showFavorites, @JsonKey(name: 'show_likes')  bool showLikes, @JsonKey(name: 'show_following')  bool showFollowing, @JsonKey(name: 'show_followers')  bool showFollowers, @JsonKey(name: 'is_followed')  bool isFollowed,  int status,  List<VideoModel> videos, @JsonKey(name: 'birthday')  DateTime? birthdate,  int? gender,  String? province,  String? city, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.id,_that.username,_that.email,_that.nickname,_that.avatar,_that.backgroundImage,_that.bio,_that.phone,_that.followCount,_that.followerCount,_that.likesCount,_that.favoriteCount,_that.videoCount,_that.isVerified,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers,_that.isFollowed,_that.status,_that.videos,_that.birthdate,_that.gender,_that.province,_that.city,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String? email,  String? nickname,  String? avatar, @JsonKey(name: 'background_image')  String? backgroundImage,  String? bio,  String? phone, @JsonKey(name: 'follow_count')  int followCount, @JsonKey(name: 'follower_count')  int followerCount, @JsonKey(name: 'like_count')  int likesCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'video_count')  int videoCount, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'show_favorites')  bool showFavorites, @JsonKey(name: 'show_likes')  bool showLikes, @JsonKey(name: 'show_following')  bool showFollowing, @JsonKey(name: 'show_followers')  bool showFollowers, @JsonKey(name: 'is_followed')  bool isFollowed,  int status,  List<VideoModel> videos, @JsonKey(name: 'birthday')  DateTime? birthdate,  int? gender,  String? province,  String? city, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'updated_at')  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.nickname,_that.avatar,_that.backgroundImage,_that.bio,_that.phone,_that.followCount,_that.followerCount,_that.likesCount,_that.favoriteCount,_that.videoCount,_that.isVerified,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers,_that.isFollowed,_that.status,_that.videos,_that.birthdate,_that.gender,_that.province,_that.city,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel extends UserModel {
  const _UserModel({required this.id, required this.username, this.email, this.nickname, this.avatar, @JsonKey(name: 'background_image') this.backgroundImage, this.bio, this.phone, @JsonKey(name: 'follow_count') this.followCount = 0, @JsonKey(name: 'follower_count') this.followerCount = 0, @JsonKey(name: 'like_count') this.likesCount = 0, @JsonKey(name: 'favorite_count') this.favoriteCount = 0, @JsonKey(name: 'video_count') this.videoCount = 0, @JsonKey(name: 'is_verified') this.isVerified = false, @JsonKey(name: 'show_favorites') this.showFavorites = true, @JsonKey(name: 'show_likes') this.showLikes = true, @JsonKey(name: 'show_following') this.showFollowing = true, @JsonKey(name: 'show_followers') this.showFollowers = true, @JsonKey(name: 'is_followed') this.isFollowed = false, this.status = 1, final  List<VideoModel> videos = const [], @JsonKey(name: 'birthday') this.birthdate, this.gender, this.province, this.city, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _videos = videos,super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override final  int id;
@override final  String username;
@override final  String? email;
@override final  String? nickname;
@override final  String? avatar;
@override@JsonKey(name: 'background_image') final  String? backgroundImage;
@override final  String? bio;
@override final  String? phone;
@override@JsonKey(name: 'follow_count') final  int followCount;
@override@JsonKey(name: 'follower_count') final  int followerCount;
@override@JsonKey(name: 'like_count') final  int likesCount;
@override@JsonKey(name: 'favorite_count') final  int favoriteCount;
@override@JsonKey(name: 'video_count') final  int videoCount;
@override@JsonKey(name: 'is_verified') final  bool isVerified;
@override@JsonKey(name: 'show_favorites') final  bool showFavorites;
@override@JsonKey(name: 'show_likes') final  bool showLikes;
@override@JsonKey(name: 'show_following') final  bool showFollowing;
@override@JsonKey(name: 'show_followers') final  bool showFollowers;
@override@JsonKey(name: 'is_followed') final  bool isFollowed;
@override@JsonKey() final  int status;
// 0: 禁用, 1: 正常
 final  List<VideoModel> _videos;
// 0: 禁用, 1: 正常
@override@JsonKey() List<VideoModel> get videos {
  if (_videos is EqualUnmodifiableListView) return _videos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_videos);
}

@override@JsonKey(name: 'birthday') final  DateTime? birthdate;
@override final  int? gender;
@override final  String? province;
@override final  String? city;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime? updatedAt;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.followCount, followCount) || other.followCount == followCount)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.videoCount, videoCount) || other.videoCount == videoCount)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.showFavorites, showFavorites) || other.showFavorites == showFavorites)&&(identical(other.showLikes, showLikes) || other.showLikes == showLikes)&&(identical(other.showFollowing, showFollowing) || other.showFollowing == showFollowing)&&(identical(other.showFollowers, showFollowers) || other.showFollowers == showFollowers)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._videos, _videos)&&(identical(other.birthdate, birthdate) || other.birthdate == birthdate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.province, province) || other.province == province)&&(identical(other.city, city) || other.city == city)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,username,email,nickname,avatar,backgroundImage,bio,phone,followCount,followerCount,likesCount,favoriteCount,videoCount,isVerified,showFavorites,showLikes,showFollowing,showFollowers,isFollowed,status,const DeepCollectionEquality().hash(_videos),birthdate,gender,province,city,createdAt,updatedAt]);

@override
String toString() {
  return 'UserModel(id: $id, username: $username, email: $email, nickname: $nickname, avatar: $avatar, backgroundImage: $backgroundImage, bio: $bio, phone: $phone, followCount: $followCount, followerCount: $followerCount, likesCount: $likesCount, favoriteCount: $favoriteCount, videoCount: $videoCount, isVerified: $isVerified, showFavorites: $showFavorites, showLikes: $showLikes, showFollowing: $showFollowing, showFollowers: $showFollowers, isFollowed: $isFollowed, status: $status, videos: $videos, birthdate: $birthdate, gender: $gender, province: $province, city: $city, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String? email, String? nickname, String? avatar,@JsonKey(name: 'background_image') String? backgroundImage, String? bio, String? phone,@JsonKey(name: 'follow_count') int followCount,@JsonKey(name: 'follower_count') int followerCount,@JsonKey(name: 'like_count') int likesCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'video_count') int videoCount,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'show_favorites') bool showFavorites,@JsonKey(name: 'show_likes') bool showLikes,@JsonKey(name: 'show_following') bool showFollowing,@JsonKey(name: 'show_followers') bool showFollowers,@JsonKey(name: 'is_followed') bool isFollowed, int status, List<VideoModel> videos,@JsonKey(name: 'birthday') DateTime? birthdate, int? gender, String? province, String? city,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'updated_at') DateTime? updatedAt
});




}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? nickname = freezed,Object? avatar = freezed,Object? backgroundImage = freezed,Object? bio = freezed,Object? phone = freezed,Object? followCount = null,Object? followerCount = null,Object? likesCount = null,Object? favoriteCount = null,Object? videoCount = null,Object? isVerified = null,Object? showFavorites = null,Object? showLikes = null,Object? showFollowing = null,Object? showFollowers = null,Object? isFollowed = null,Object? status = null,Object? videos = null,Object? birthdate = freezed,Object? gender = freezed,Object? province = freezed,Object? city = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_UserModel(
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
as bool,showFavorites: null == showFavorites ? _self.showFavorites : showFavorites // ignore: cast_nullable_to_non_nullable
as bool,showLikes: null == showLikes ? _self.showLikes : showLikes // ignore: cast_nullable_to_non_nullable
as bool,showFollowing: null == showFollowing ? _self.showFollowing : showFollowing // ignore: cast_nullable_to_non_nullable
as bool,showFollowers: null == showFollowers ? _self.showFollowers : showFollowers // ignore: cast_nullable_to_non_nullable
as bool,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int,videos: null == videos ? _self._videos : videos // ignore: cast_nullable_to_non_nullable
as List<VideoModel>,birthdate: freezed == birthdate ? _self.birthdate : birthdate // ignore: cast_nullable_to_non_nullable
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
