// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_profile_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateProfileRequest {

 String? get nickname; String? get bio; String? get avatar;@JsonKey(name: 'background_image') String? get backgroundImage; int? get gender;@JsonKey(name: 'birthday') DateTime? get birthdate; String? get province; String? get city;@JsonKey(name: 'show_favorites') bool? get showFavorites;@JsonKey(name: 'show_likes') bool? get showLikes;@JsonKey(name: 'show_following') bool? get showFollowing;@JsonKey(name: 'show_followers') bool? get showFollowers;
/// Create a copy of UpdateProfileRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProfileRequestCopyWith<UpdateProfileRequest> get copyWith => _$UpdateProfileRequestCopyWithImpl<UpdateProfileRequest>(this as UpdateProfileRequest, _$identity);

  /// Serializes this UpdateProfileRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProfileRequest&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthdate, birthdate) || other.birthdate == birthdate)&&(identical(other.province, province) || other.province == province)&&(identical(other.city, city) || other.city == city)&&(identical(other.showFavorites, showFavorites) || other.showFavorites == showFavorites)&&(identical(other.showLikes, showLikes) || other.showLikes == showLikes)&&(identical(other.showFollowing, showFollowing) || other.showFollowing == showFollowing)&&(identical(other.showFollowers, showFollowers) || other.showFollowers == showFollowers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nickname,bio,avatar,backgroundImage,gender,birthdate,province,city,showFavorites,showLikes,showFollowing,showFollowers);

@override
String toString() {
  return 'UpdateProfileRequest(nickname: $nickname, bio: $bio, avatar: $avatar, backgroundImage: $backgroundImage, gender: $gender, birthdate: $birthdate, province: $province, city: $city, showFavorites: $showFavorites, showLikes: $showLikes, showFollowing: $showFollowing, showFollowers: $showFollowers)';
}


}

/// @nodoc
abstract mixin class $UpdateProfileRequestCopyWith<$Res>  {
  factory $UpdateProfileRequestCopyWith(UpdateProfileRequest value, $Res Function(UpdateProfileRequest) _then) = _$UpdateProfileRequestCopyWithImpl;
@useResult
$Res call({
 String? nickname, String? bio, String? avatar,@JsonKey(name: 'background_image') String? backgroundImage, int? gender,@JsonKey(name: 'birthday') DateTime? birthdate, String? province, String? city,@JsonKey(name: 'show_favorites') bool? showFavorites,@JsonKey(name: 'show_likes') bool? showLikes,@JsonKey(name: 'show_following') bool? showFollowing,@JsonKey(name: 'show_followers') bool? showFollowers
});




}
/// @nodoc
class _$UpdateProfileRequestCopyWithImpl<$Res>
    implements $UpdateProfileRequestCopyWith<$Res> {
  _$UpdateProfileRequestCopyWithImpl(this._self, this._then);

  final UpdateProfileRequest _self;
  final $Res Function(UpdateProfileRequest) _then;

/// Create a copy of UpdateProfileRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = freezed,Object? bio = freezed,Object? avatar = freezed,Object? backgroundImage = freezed,Object? gender = freezed,Object? birthdate = freezed,Object? province = freezed,Object? city = freezed,Object? showFavorites = freezed,Object? showLikes = freezed,Object? showFollowing = freezed,Object? showFollowers = freezed,}) {
  return _then(_self.copyWith(
nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,backgroundImage: freezed == backgroundImage ? _self.backgroundImage : backgroundImage // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,birthdate: freezed == birthdate ? _self.birthdate : birthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,showFavorites: freezed == showFavorites ? _self.showFavorites : showFavorites // ignore: cast_nullable_to_non_nullable
as bool?,showLikes: freezed == showLikes ? _self.showLikes : showLikes // ignore: cast_nullable_to_non_nullable
as bool?,showFollowing: freezed == showFollowing ? _self.showFollowing : showFollowing // ignore: cast_nullable_to_non_nullable
as bool?,showFollowers: freezed == showFollowers ? _self.showFollowers : showFollowers // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdateProfileRequest].
extension UpdateProfileRequestPatterns on UpdateProfileRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdateProfileRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProfileRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdateProfileRequest value)  $default,){
final _that = this;
switch (_that) {
case _UpdateProfileRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdateProfileRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UpdateProfileRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? nickname,  String? bio,  String? avatar, @JsonKey(name: 'background_image')  String? backgroundImage,  int? gender, @JsonKey(name: 'birthday')  DateTime? birthdate,  String? province,  String? city, @JsonKey(name: 'show_favorites')  bool? showFavorites, @JsonKey(name: 'show_likes')  bool? showLikes, @JsonKey(name: 'show_following')  bool? showFollowing, @JsonKey(name: 'show_followers')  bool? showFollowers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProfileRequest() when $default != null:
return $default(_that.nickname,_that.bio,_that.avatar,_that.backgroundImage,_that.gender,_that.birthdate,_that.province,_that.city,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? nickname,  String? bio,  String? avatar, @JsonKey(name: 'background_image')  String? backgroundImage,  int? gender, @JsonKey(name: 'birthday')  DateTime? birthdate,  String? province,  String? city, @JsonKey(name: 'show_favorites')  bool? showFavorites, @JsonKey(name: 'show_likes')  bool? showLikes, @JsonKey(name: 'show_following')  bool? showFollowing, @JsonKey(name: 'show_followers')  bool? showFollowers)  $default,) {final _that = this;
switch (_that) {
case _UpdateProfileRequest():
return $default(_that.nickname,_that.bio,_that.avatar,_that.backgroundImage,_that.gender,_that.birthdate,_that.province,_that.city,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? nickname,  String? bio,  String? avatar, @JsonKey(name: 'background_image')  String? backgroundImage,  int? gender, @JsonKey(name: 'birthday')  DateTime? birthdate,  String? province,  String? city, @JsonKey(name: 'show_favorites')  bool? showFavorites, @JsonKey(name: 'show_likes')  bool? showLikes, @JsonKey(name: 'show_following')  bool? showFollowing, @JsonKey(name: 'show_followers')  bool? showFollowers)?  $default,) {final _that = this;
switch (_that) {
case _UpdateProfileRequest() when $default != null:
return $default(_that.nickname,_that.bio,_that.avatar,_that.backgroundImage,_that.gender,_that.birthdate,_that.province,_that.city,_that.showFavorites,_that.showLikes,_that.showFollowing,_that.showFollowers);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _UpdateProfileRequest extends UpdateProfileRequest {
  const _UpdateProfileRequest({this.nickname, this.bio, this.avatar, @JsonKey(name: 'background_image') this.backgroundImage, this.gender, @JsonKey(name: 'birthday') this.birthdate, this.province, this.city, @JsonKey(name: 'show_favorites') this.showFavorites, @JsonKey(name: 'show_likes') this.showLikes, @JsonKey(name: 'show_following') this.showFollowing, @JsonKey(name: 'show_followers') this.showFollowers}): super._();
  factory _UpdateProfileRequest.fromJson(Map<String, dynamic> json) => _$UpdateProfileRequestFromJson(json);

@override final  String? nickname;
@override final  String? bio;
@override final  String? avatar;
@override@JsonKey(name: 'background_image') final  String? backgroundImage;
@override final  int? gender;
@override@JsonKey(name: 'birthday') final  DateTime? birthdate;
@override final  String? province;
@override final  String? city;
@override@JsonKey(name: 'show_favorites') final  bool? showFavorites;
@override@JsonKey(name: 'show_likes') final  bool? showLikes;
@override@JsonKey(name: 'show_following') final  bool? showFollowing;
@override@JsonKey(name: 'show_followers') final  bool? showFollowers;

/// Create a copy of UpdateProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProfileRequestCopyWith<_UpdateProfileRequest> get copyWith => __$UpdateProfileRequestCopyWithImpl<_UpdateProfileRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdateProfileRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfileRequest&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.backgroundImage, backgroundImage) || other.backgroundImage == backgroundImage)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthdate, birthdate) || other.birthdate == birthdate)&&(identical(other.province, province) || other.province == province)&&(identical(other.city, city) || other.city == city)&&(identical(other.showFavorites, showFavorites) || other.showFavorites == showFavorites)&&(identical(other.showLikes, showLikes) || other.showLikes == showLikes)&&(identical(other.showFollowing, showFollowing) || other.showFollowing == showFollowing)&&(identical(other.showFollowers, showFollowers) || other.showFollowers == showFollowers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nickname,bio,avatar,backgroundImage,gender,birthdate,province,city,showFavorites,showLikes,showFollowing,showFollowers);

@override
String toString() {
  return 'UpdateProfileRequest(nickname: $nickname, bio: $bio, avatar: $avatar, backgroundImage: $backgroundImage, gender: $gender, birthdate: $birthdate, province: $province, city: $city, showFavorites: $showFavorites, showLikes: $showLikes, showFollowing: $showFollowing, showFollowers: $showFollowers)';
}


}

/// @nodoc
abstract mixin class _$UpdateProfileRequestCopyWith<$Res> implements $UpdateProfileRequestCopyWith<$Res> {
  factory _$UpdateProfileRequestCopyWith(_UpdateProfileRequest value, $Res Function(_UpdateProfileRequest) _then) = __$UpdateProfileRequestCopyWithImpl;
@override @useResult
$Res call({
 String? nickname, String? bio, String? avatar,@JsonKey(name: 'background_image') String? backgroundImage, int? gender,@JsonKey(name: 'birthday') DateTime? birthdate, String? province, String? city,@JsonKey(name: 'show_favorites') bool? showFavorites,@JsonKey(name: 'show_likes') bool? showLikes,@JsonKey(name: 'show_following') bool? showFollowing,@JsonKey(name: 'show_followers') bool? showFollowers
});




}
/// @nodoc
class __$UpdateProfileRequestCopyWithImpl<$Res>
    implements _$UpdateProfileRequestCopyWith<$Res> {
  __$UpdateProfileRequestCopyWithImpl(this._self, this._then);

  final _UpdateProfileRequest _self;
  final $Res Function(_UpdateProfileRequest) _then;

/// Create a copy of UpdateProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = freezed,Object? bio = freezed,Object? avatar = freezed,Object? backgroundImage = freezed,Object? gender = freezed,Object? birthdate = freezed,Object? province = freezed,Object? city = freezed,Object? showFavorites = freezed,Object? showLikes = freezed,Object? showFollowing = freezed,Object? showFollowers = freezed,}) {
  return _then(_UpdateProfileRequest(
nickname: freezed == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,backgroundImage: freezed == backgroundImage ? _self.backgroundImage : backgroundImage // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,birthdate: freezed == birthdate ? _self.birthdate : birthdate // ignore: cast_nullable_to_non_nullable
as DateTime?,province: freezed == province ? _self.province : province // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,showFavorites: freezed == showFavorites ? _self.showFavorites : showFavorites // ignore: cast_nullable_to_non_nullable
as bool?,showLikes: freezed == showLikes ? _self.showLikes : showLikes // ignore: cast_nullable_to_non_nullable
as bool?,showFollowing: freezed == showFollowing ? _self.showFollowing : showFollowing // ignore: cast_nullable_to_non_nullable
as bool?,showFollowers: freezed == showFollowers ? _self.showFollowers : showFollowers // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
