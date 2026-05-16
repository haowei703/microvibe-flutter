// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_follow_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserFollowModel {

 int get id; String get username; String get nickname; String? get avatar; String? get introduction;@JsonKey(name: 'is_followed') bool get isFollowed;
/// Create a copy of UserFollowModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserFollowModelCopyWith<UserFollowModel> get copyWith => _$UserFollowModelCopyWithImpl<UserFollowModel>(this as UserFollowModel, _$identity);

  /// Serializes this UserFollowModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserFollowModel&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.introduction, introduction) || other.introduction == introduction)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,nickname,avatar,introduction,isFollowed);

@override
String toString() {
  return 'UserFollowModel(id: $id, username: $username, nickname: $nickname, avatar: $avatar, introduction: $introduction, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class $UserFollowModelCopyWith<$Res>  {
  factory $UserFollowModelCopyWith(UserFollowModel value, $Res Function(UserFollowModel) _then) = _$UserFollowModelCopyWithImpl;
@useResult
$Res call({
 int id, String username, String nickname, String? avatar, String? introduction,@JsonKey(name: 'is_followed') bool isFollowed
});




}
/// @nodoc
class _$UserFollowModelCopyWithImpl<$Res>
    implements $UserFollowModelCopyWith<$Res> {
  _$UserFollowModelCopyWithImpl(this._self, this._then);

  final UserFollowModel _self;
  final $Res Function(UserFollowModel) _then;

/// Create a copy of UserFollowModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? nickname = null,Object? avatar = freezed,Object? introduction = freezed,Object? isFollowed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,introduction: freezed == introduction ? _self.introduction : introduction // ignore: cast_nullable_to_non_nullable
as String?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserFollowModel].
extension UserFollowModelPatterns on UserFollowModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserFollowModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserFollowModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserFollowModel value)  $default,){
final _that = this;
switch (_that) {
case _UserFollowModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserFollowModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserFollowModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String username,  String nickname,  String? avatar,  String? introduction, @JsonKey(name: 'is_followed')  bool isFollowed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserFollowModel() when $default != null:
return $default(_that.id,_that.username,_that.nickname,_that.avatar,_that.introduction,_that.isFollowed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String username,  String nickname,  String? avatar,  String? introduction, @JsonKey(name: 'is_followed')  bool isFollowed)  $default,) {final _that = this;
switch (_that) {
case _UserFollowModel():
return $default(_that.id,_that.username,_that.nickname,_that.avatar,_that.introduction,_that.isFollowed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String username,  String nickname,  String? avatar,  String? introduction, @JsonKey(name: 'is_followed')  bool isFollowed)?  $default,) {final _that = this;
switch (_that) {
case _UserFollowModel() when $default != null:
return $default(_that.id,_that.username,_that.nickname,_that.avatar,_that.introduction,_that.isFollowed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserFollowModel extends UserFollowModel {
  const _UserFollowModel({required this.id, required this.username, required this.nickname, this.avatar, this.introduction, @JsonKey(name: 'is_followed') this.isFollowed = false}): super._();
  factory _UserFollowModel.fromJson(Map<String, dynamic> json) => _$UserFollowModelFromJson(json);

@override final  int id;
@override final  String username;
@override final  String nickname;
@override final  String? avatar;
@override final  String? introduction;
@override@JsonKey(name: 'is_followed') final  bool isFollowed;

/// Create a copy of UserFollowModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserFollowModelCopyWith<_UserFollowModel> get copyWith => __$UserFollowModelCopyWithImpl<_UserFollowModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserFollowModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserFollowModel&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.introduction, introduction) || other.introduction == introduction)&&(identical(other.isFollowed, isFollowed) || other.isFollowed == isFollowed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,nickname,avatar,introduction,isFollowed);

@override
String toString() {
  return 'UserFollowModel(id: $id, username: $username, nickname: $nickname, avatar: $avatar, introduction: $introduction, isFollowed: $isFollowed)';
}


}

/// @nodoc
abstract mixin class _$UserFollowModelCopyWith<$Res> implements $UserFollowModelCopyWith<$Res> {
  factory _$UserFollowModelCopyWith(_UserFollowModel value, $Res Function(_UserFollowModel) _then) = __$UserFollowModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String username, String nickname, String? avatar, String? introduction,@JsonKey(name: 'is_followed') bool isFollowed
});




}
/// @nodoc
class __$UserFollowModelCopyWithImpl<$Res>
    implements _$UserFollowModelCopyWith<$Res> {
  __$UserFollowModelCopyWithImpl(this._self, this._then);

  final _UserFollowModel _self;
  final $Res Function(_UserFollowModel) _then;

/// Create a copy of UserFollowModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? nickname = null,Object? avatar = freezed,Object? introduction = freezed,Object? isFollowed = null,}) {
  return _then(_UserFollowModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,introduction: freezed == introduction ? _self.introduction : introduction // ignore: cast_nullable_to_non_nullable
as String?,isFollowed: null == isFollowed ? _self.isFollowed : isFollowed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
