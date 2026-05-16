// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadProfile value)?  loadProfile,TResult Function( _LoadProfileWithUser value)?  loadProfileWithUser,TResult Function( _Refresh value)?  refresh,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _ToggleFollow value)?  toggleFollow,TResult Function( _UpdateProfile value)?  updateProfile,TResult Function( _UpdatePrivacy value)?  updatePrivacy,TResult Function( _UpdateAvatar value)?  updateAvatar,TResult Function( _UpdateBackgroundImage value)?  updateBackgroundImage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadProfile() when loadProfile != null:
return loadProfile(_that);case _LoadProfileWithUser() when loadProfileWithUser != null:
return loadProfileWithUser(_that);case _Refresh() when refresh != null:
return refresh(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that);case _UpdatePrivacy() when updatePrivacy != null:
return updatePrivacy(_that);case _UpdateAvatar() when updateAvatar != null:
return updateAvatar(_that);case _UpdateBackgroundImage() when updateBackgroundImage != null:
return updateBackgroundImage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadProfile value)  loadProfile,required TResult Function( _LoadProfileWithUser value)  loadProfileWithUser,required TResult Function( _Refresh value)  refresh,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _ToggleFollow value)  toggleFollow,required TResult Function( _UpdateProfile value)  updateProfile,required TResult Function( _UpdatePrivacy value)  updatePrivacy,required TResult Function( _UpdateAvatar value)  updateAvatar,required TResult Function( _UpdateBackgroundImage value)  updateBackgroundImage,}){
final _that = this;
switch (_that) {
case _LoadProfile():
return loadProfile(_that);case _LoadProfileWithUser():
return loadProfileWithUser(_that);case _Refresh():
return refresh(_that);case _TabChanged():
return tabChanged(_that);case _ToggleFollow():
return toggleFollow(_that);case _UpdateProfile():
return updateProfile(_that);case _UpdatePrivacy():
return updatePrivacy(_that);case _UpdateAvatar():
return updateAvatar(_that);case _UpdateBackgroundImage():
return updateBackgroundImage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadProfile value)?  loadProfile,TResult? Function( _LoadProfileWithUser value)?  loadProfileWithUser,TResult? Function( _Refresh value)?  refresh,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _ToggleFollow value)?  toggleFollow,TResult? Function( _UpdateProfile value)?  updateProfile,TResult? Function( _UpdatePrivacy value)?  updatePrivacy,TResult? Function( _UpdateAvatar value)?  updateAvatar,TResult? Function( _UpdateBackgroundImage value)?  updateBackgroundImage,}){
final _that = this;
switch (_that) {
case _LoadProfile() when loadProfile != null:
return loadProfile(_that);case _LoadProfileWithUser() when loadProfileWithUser != null:
return loadProfileWithUser(_that);case _Refresh() when refresh != null:
return refresh(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that);case _UpdatePrivacy() when updatePrivacy != null:
return updatePrivacy(_that);case _UpdateAvatar() when updateAvatar != null:
return updateAvatar(_that);case _UpdateBackgroundImage() when updateBackgroundImage != null:
return updateBackgroundImage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int userId)?  loadProfile,TResult Function( UserEntity user)?  loadProfileWithUser,TResult Function()?  refresh,TResult Function( int index)?  tabChanged,TResult Function( int userId,  bool isFollow)?  toggleFollow,TResult Function( String? nickname,  String? bio,  String? avatar,  String? backgroundImage,  int? gender,  DateTime? birthdate,  String? province,  String? city)?  updateProfile,TResult Function( bool? showFavorites,  bool? showLikes,  bool? showFollowing,  bool? showFollowers)?  updatePrivacy,TResult Function()?  updateAvatar,TResult Function()?  updateBackgroundImage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadProfile() when loadProfile != null:
return loadProfile(_that.userId);case _LoadProfileWithUser() when loadProfileWithUser != null:
return loadProfileWithUser(_that.user);case _Refresh() when refresh != null:
return refresh();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that.userId,_that.isFollow);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that.nickname,_that.bio,_that.avatar,_that.backgroundImage,_that.gender,_that.birthdate,_that.province,_that.city);case _UpdatePrivacy() when updatePrivacy != null:
return updatePrivacy(_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers);case _UpdateAvatar() when updateAvatar != null:
return updateAvatar();case _UpdateBackgroundImage() when updateBackgroundImage != null:
return updateBackgroundImage();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int userId)  loadProfile,required TResult Function( UserEntity user)  loadProfileWithUser,required TResult Function()  refresh,required TResult Function( int index)  tabChanged,required TResult Function( int userId,  bool isFollow)  toggleFollow,required TResult Function( String? nickname,  String? bio,  String? avatar,  String? backgroundImage,  int? gender,  DateTime? birthdate,  String? province,  String? city)  updateProfile,required TResult Function( bool? showFavorites,  bool? showLikes,  bool? showFollowing,  bool? showFollowers)  updatePrivacy,required TResult Function()  updateAvatar,required TResult Function()  updateBackgroundImage,}) {final _that = this;
switch (_that) {
case _LoadProfile():
return loadProfile(_that.userId);case _LoadProfileWithUser():
return loadProfileWithUser(_that.user);case _Refresh():
return refresh();case _TabChanged():
return tabChanged(_that.index);case _ToggleFollow():
return toggleFollow(_that.userId,_that.isFollow);case _UpdateProfile():
return updateProfile(_that.nickname,_that.bio,_that.avatar,_that.backgroundImage,_that.gender,_that.birthdate,_that.province,_that.city);case _UpdatePrivacy():
return updatePrivacy(_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers);case _UpdateAvatar():
return updateAvatar();case _UpdateBackgroundImage():
return updateBackgroundImage();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int userId)?  loadProfile,TResult? Function( UserEntity user)?  loadProfileWithUser,TResult? Function()?  refresh,TResult? Function( int index)?  tabChanged,TResult? Function( int userId,  bool isFollow)?  toggleFollow,TResult? Function( String? nickname,  String? bio,  String? avatar,  String? backgroundImage,  int? gender,  DateTime? birthdate,  String? province,  String? city)?  updateProfile,TResult? Function( bool? showFavorites,  bool? showLikes,  bool? showFollowing,  bool? showFollowers)?  updatePrivacy,TResult? Function()?  updateAvatar,TResult? Function()?  updateBackgroundImage,}) {final _that = this;
switch (_that) {
case _LoadProfile() when loadProfile != null:
return loadProfile(_that.userId);case _LoadProfileWithUser() when loadProfileWithUser != null:
return loadProfileWithUser(_that.user);case _Refresh() when refresh != null:
return refresh();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _ToggleFollow() when toggleFollow != null:
return toggleFollow(_that.userId,_that.isFollow);case _UpdateProfile() when updateProfile != null:
return updateProfile(_that.nickname,_that.bio,_that.avatar,_that.backgroundImage,_that.gender,_that.birthdate,_that.province,_that.city);case _UpdatePrivacy() when updatePrivacy != null:
return updatePrivacy(_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers);case _UpdateAvatar() when updateAvatar != null:
return updateAvatar();case _UpdateBackgroundImage() when updateBackgroundImage != null:
return updateBackgroundImage();case _:
  return null;

}
}

}

/// @nodoc


class _LoadProfile implements ProfileEvent {
  const _LoadProfile({required this.userId});
  

 final  int userId;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadProfileCopyWith<_LoadProfile> get copyWith => __$LoadProfileCopyWithImpl<_LoadProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadProfile&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'ProfileEvent.loadProfile(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$LoadProfileCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$LoadProfileCopyWith(_LoadProfile value, $Res Function(_LoadProfile) _then) = __$LoadProfileCopyWithImpl;
@useResult
$Res call({
 int userId
});




}
/// @nodoc
class __$LoadProfileCopyWithImpl<$Res>
    implements _$LoadProfileCopyWith<$Res> {
  __$LoadProfileCopyWithImpl(this._self, this._then);

  final _LoadProfile _self;
  final $Res Function(_LoadProfile) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_LoadProfile(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _LoadProfileWithUser implements ProfileEvent {
  const _LoadProfileWithUser({required this.user});
  

 final  UserEntity user;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadProfileWithUserCopyWith<_LoadProfileWithUser> get copyWith => __$LoadProfileWithUserCopyWithImpl<_LoadProfileWithUser>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadProfileWithUser&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'ProfileEvent.loadProfileWithUser(user: $user)';
}


}

/// @nodoc
abstract mixin class _$LoadProfileWithUserCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$LoadProfileWithUserCopyWith(_LoadProfileWithUser value, $Res Function(_LoadProfileWithUser) _then) = __$LoadProfileWithUserCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});


$UserEntityCopyWith<$Res> get user;

}
/// @nodoc
class __$LoadProfileWithUserCopyWithImpl<$Res>
    implements _$LoadProfileWithUserCopyWith<$Res> {
  __$LoadProfileWithUserCopyWithImpl(this._self, this._then);

  final _LoadProfileWithUser _self;
  final $Res Function(_LoadProfileWithUser) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_LoadProfileWithUser(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}

/// Create a copy of ProfileEvent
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


class _Refresh implements ProfileEvent {
  const _Refresh();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.refresh()';
}


}




/// @nodoc


class _TabChanged implements ProfileEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabChangedCopyWith<_TabChanged> get copyWith => __$TabChangedCopyWithImpl<_TabChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabChanged&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'ProfileEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$TabChangedCopyWith(_TabChanged value, $Res Function(_TabChanged) _then) = __$TabChangedCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$TabChangedCopyWithImpl<$Res>
    implements _$TabChangedCopyWith<$Res> {
  __$TabChangedCopyWithImpl(this._self, this._then);

  final _TabChanged _self;
  final $Res Function(_TabChanged) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ToggleFollow implements ProfileEvent {
  const _ToggleFollow({required this.userId, required this.isFollow});
  

 final  int userId;
 final  bool isFollow;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToggleFollowCopyWith<_ToggleFollow> get copyWith => __$ToggleFollowCopyWithImpl<_ToggleFollow>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToggleFollow&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.isFollow, isFollow) || other.isFollow == isFollow));
}


@override
int get hashCode => Object.hash(runtimeType,userId,isFollow);

@override
String toString() {
  return 'ProfileEvent.toggleFollow(userId: $userId, isFollow: $isFollow)';
}


}

/// @nodoc
abstract mixin class _$ToggleFollowCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$ToggleFollowCopyWith(_ToggleFollow value, $Res Function(_ToggleFollow) _then) = __$ToggleFollowCopyWithImpl;
@useResult
$Res call({
 int userId, bool isFollow
});




}
/// @nodoc
class __$ToggleFollowCopyWithImpl<$Res>
    implements _$ToggleFollowCopyWith<$Res> {
  __$ToggleFollowCopyWithImpl(this._self, this._then);

  final _ToggleFollow _self;
  final $Res Function(_ToggleFollow) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? isFollow = null,}) {
  return _then(_ToggleFollow(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,isFollow: null == isFollow ? _self.isFollow : isFollow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UpdateProfile implements ProfileEvent {
  const _UpdateProfile({this.nickname, this.bio, this.avatar, this.backgroundImage, this.gender, this.birthdate, this.province, this.city});
  

 final  String? nickname;
 final  String? bio;
 final  String? avatar;
 final  String? backgroundImage;
 final  int? gender;
 final  DateTime? birthdate;
 final  String? province;
 final  String? city;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProfileCopyWith<_UpdateProfile> get copyWith => __$UpdateProfileCopyWithImpl<_UpdateProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfile&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthdate, birthdate) || other.birthdate == birthdate)&&(identical(other.province, province) || other.province == province)&&(identical(other.city, city) || other.city == city));
}


@override
int get hashCode => Object.hash(runtimeType,nickname,bio,avatar,backgroundImage,gender,birthdate,province,city);

@override
String toString() {
  return 'ProfileEvent.updateProfile(nickname: $nickname, bio: $bio, avatar: $avatar, backgroundImage: $backgroundImage, gender: $gender, birthdate: $birthdate, province: $province, city: $city)';
}


}

/// @nodoc
abstract mixin class _$UpdateProfileCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$UpdateProfileCopyWith(_UpdateProfile value, $Res Function(_UpdateProfile) _then) = __$UpdateProfileCopyWithImpl;
@useResult
$Res call({
 String? nickname, String? bio, String? avatar, String? backgroundImage, int? gender, DateTime? birthdate, String? province, String? city
});




}
/// @nodoc
class __$UpdateProfileCopyWithImpl<$Res>
    implements _$UpdateProfileCopyWith<$Res> {
  __$UpdateProfileCopyWithImpl(this._self, this._then);

  final _UpdateProfile _self;
  final $Res Function(_UpdateProfile) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? nickname = freezed,Object? bio = freezed,Object? avatar = freezed,Object? backgroundImage = freezed,Object? gender = freezed,Object? birthdate = freezed,Object? province = freezed,Object? city = freezed,}) {
  return _then(_UpdateProfile(
nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,backgroundImage: freezed == backgroundImage ? _self.backgroundImage : backgroundImage // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,birthdate: freezed == birthdate ? _self.birthdate : birthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _UpdatePrivacy implements ProfileEvent {
  const _UpdatePrivacy({this.showFavorites, this.showLikes, this.showFollowing, this.showFollowers});
  

 final  bool? showFavorites;
 final  bool? showLikes;
 final  bool? showFollowing;
 final  bool? showFollowers;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePrivacyCopyWith<_UpdatePrivacy> get copyWith => __$UpdatePrivacyCopyWithImpl<_UpdatePrivacy>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePrivacy&&(identical(other.showFavorites, showFavorites) || other.showFavorites == showFavorites)&&(identical(other.showLikes, showLikes) || other.showLikes == showLikes)&&(identical(other.showFollowing, showFollowing) || other.showFollowing == showFollowing)&&(identical(other.showFollowers, showFollowers) || other.showFollowers == showFollowers));
}


@override
int get hashCode => Object.hash(runtimeType,showFavorites,showLikes,showFollowing,showFollowers);

@override
String toString() {
  return 'ProfileEvent.updatePrivacy(showFavorites: $showFavorites, showLikes: $showLikes, showFollowing: $showFollowing, showFollowers: $showFollowers)';
}


}

/// @nodoc
abstract mixin class _$UpdatePrivacyCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$UpdatePrivacyCopyWith(_UpdatePrivacy value, $Res Function(_UpdatePrivacy) _then) = __$UpdatePrivacyCopyWithImpl;
@useResult
$Res call({
 bool? showFavorites, bool? showLikes, bool? showFollowing, bool? showFollowers
});




}
/// @nodoc
class __$UpdatePrivacyCopyWithImpl<$Res>
    implements _$UpdatePrivacyCopyWith<$Res> {
  __$UpdatePrivacyCopyWithImpl(this._self, this._then);

  final _UpdatePrivacy _self;
  final $Res Function(_UpdatePrivacy) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showFavorites = freezed,Object? showLikes = freezed,Object? showFollowing = freezed,Object? showFollowers = freezed,}) {
  return _then(_UpdatePrivacy(
showFavorites: freezed == showFavorites ? _self.showFavorites : showFavorites // ignore: cast_nullable_to_non_nullable
as bool?,showLikes: freezed == showLikes ? _self.showLikes : showLikes // ignore: cast_nullable_to_non_nullable
as bool?,showFollowing: freezed == showFollowing ? _self.showFollowing : showFollowing // ignore: cast_nullable_to_non_nullable
as bool?,showFollowers: freezed == showFollowers ? _self.showFollowers : showFollowers // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class _UpdateAvatar implements ProfileEvent {
  const _UpdateAvatar();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateAvatar);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.updateAvatar()';
}


}




/// @nodoc


class _UpdateBackgroundImage implements ProfileEvent {
  const _UpdateBackgroundImage();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateBackgroundImage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.updateBackgroundImage()';
}


}




/// @nodoc
mixin _$ProfileState {

 ProfileStatus get status; UserEntity? get user; int get currentTabIndex; String? get errorMessage;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.status, status) || other.status == status)&&(identical(other.user, user) || other.user == user)&&(identical(other.currentTabIndex, currentTabIndex) || other.currentTabIndex == currentTabIndex)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,user,currentTabIndex,errorMessage);

@override
String toString() {
  return 'ProfileState(status: $status, user: $user, currentTabIndex: $currentTabIndex, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 ProfileStatus status, UserEntity? user, int currentTabIndex, String? errorMessage
});


$UserEntityCopyWith<$Res>? get user;

}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? user = freezed,Object? currentTabIndex = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProfileStatus,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity?,currentTabIndex: null == currentTabIndex ? _self.currentTabIndex : currentTabIndex // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProfileStatus status,  UserEntity? user,  int currentTabIndex,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.user,_that.currentTabIndex,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProfileStatus status,  UserEntity? user,  int currentTabIndex,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.status,_that.user,_that.currentTabIndex,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProfileStatus status,  UserEntity? user,  int currentTabIndex,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.user,_that.currentTabIndex,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.status = ProfileStatus.initial, this.user, this.currentTabIndex = 0, this.errorMessage});
  

@override@JsonKey() final  ProfileStatus status;
@override final  UserEntity? user;
@override@JsonKey() final  int currentTabIndex;
@override final  String? errorMessage;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.status, status) || other.status == status)&&(identical(other.user, user) || other.user == user)&&(identical(other.currentTabIndex, currentTabIndex) || other.currentTabIndex == currentTabIndex)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,user,currentTabIndex,errorMessage);

@override
String toString() {
  return 'ProfileState(status: $status, user: $user, currentTabIndex: $currentTabIndex, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 ProfileStatus status, UserEntity? user, int currentTabIndex, String? errorMessage
});


@override $UserEntityCopyWith<$Res>? get user;

}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? user = freezed,Object? currentTabIndex = null,Object? errorMessage = freezed,}) {
  return _then(_ProfileState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProfileStatus,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity?,currentTabIndex: null == currentTabIndex ? _self.currentTabIndex : currentTabIndex // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserEntityCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserEntityCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
