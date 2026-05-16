// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatorStats {

@JsonKey(name: 'total_play_count') int get totalPlayCount;@JsonKey(name: 'total_like_count') int get totalLikeCount;@JsonKey(name: 'total_comment_count') int get totalCommentCount;@JsonKey(name: 'total_favorite_count') int get totalFavoriteCount;@JsonKey(name: 'total_share_count') int get totalShareCount;@JsonKey(name: 'total_videos') int get totalVideoCount;@JsonKey(name: 'follower_count') int get followerCount;
/// Create a copy of CreatorStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorStatsCopyWith<CreatorStats> get copyWith => _$CreatorStatsCopyWithImpl<CreatorStats>(this as CreatorStats, _$identity);

  /// Serializes this CreatorStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorStats&&(identical(other.totalPlayCount, totalPlayCount) || other.totalPlayCount == totalPlayCount)&&(identical(other.totalLikeCount, totalLikeCount) || other.totalLikeCount == totalLikeCount)&&(identical(other.totalCommentCount, totalCommentCount) || other.totalCommentCount == totalCommentCount)&&(identical(other.totalFavoriteCount, totalFavoriteCount) || other.totalFavoriteCount == totalFavoriteCount)&&(identical(other.totalShareCount, totalShareCount) || other.totalShareCount == totalShareCount)&&(identical(other.totalVideoCount, totalVideoCount) || other.totalVideoCount == totalVideoCount)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalPlayCount,totalLikeCount,totalCommentCount,totalFavoriteCount,totalShareCount,totalVideoCount,followerCount);

@override
String toString() {
  return 'CreatorStats(totalPlayCount: $totalPlayCount, totalLikeCount: $totalLikeCount, totalCommentCount: $totalCommentCount, totalFavoriteCount: $totalFavoriteCount, totalShareCount: $totalShareCount, totalVideoCount: $totalVideoCount, followerCount: $followerCount)';
}


}

/// @nodoc
abstract mixin class $CreatorStatsCopyWith<$Res>  {
  factory $CreatorStatsCopyWith(CreatorStats value, $Res Function(CreatorStats) _then) = _$CreatorStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_play_count') int totalPlayCount,@JsonKey(name: 'total_like_count') int totalLikeCount,@JsonKey(name: 'total_comment_count') int totalCommentCount,@JsonKey(name: 'total_favorite_count') int totalFavoriteCount,@JsonKey(name: 'total_share_count') int totalShareCount,@JsonKey(name: 'total_videos') int totalVideoCount,@JsonKey(name: 'follower_count') int followerCount
});




}
/// @nodoc
class _$CreatorStatsCopyWithImpl<$Res>
    implements $CreatorStatsCopyWith<$Res> {
  _$CreatorStatsCopyWithImpl(this._self, this._then);

  final CreatorStats _self;
  final $Res Function(CreatorStats) _then;

/// Create a copy of CreatorStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalPlayCount = null,Object? totalLikeCount = null,Object? totalCommentCount = null,Object? totalFavoriteCount = null,Object? totalShareCount = null,Object? totalVideoCount = null,Object? followerCount = null,}) {
  return _then(_self.copyWith(
totalPlayCount: null == totalPlayCount ? _self.totalPlayCount : totalPlayCount // ignore: cast_nullable_to_non_nullable
as int,totalLikeCount: null == totalLikeCount ? _self.totalLikeCount : totalLikeCount // ignore: cast_nullable_to_non_nullable
as int,totalCommentCount: null == totalCommentCount ? _self.totalCommentCount : totalCommentCount // ignore: cast_nullable_to_non_nullable
as int,totalFavoriteCount: null == totalFavoriteCount ? _self.totalFavoriteCount : totalFavoriteCount // ignore: cast_nullable_to_non_nullable
as int,totalShareCount: null == totalShareCount ? _self.totalShareCount : totalShareCount // ignore: cast_nullable_to_non_nullable
as int,totalVideoCount: null == totalVideoCount ? _self.totalVideoCount : totalVideoCount // ignore: cast_nullable_to_non_nullable
as int,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorStats].
extension CreatorStatsPatterns on CreatorStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorStats value)  $default,){
final _that = this;
switch (_that) {
case _CreatorStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorStats value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_play_count')  int totalPlayCount, @JsonKey(name: 'total_like_count')  int totalLikeCount, @JsonKey(name: 'total_comment_count')  int totalCommentCount, @JsonKey(name: 'total_favorite_count')  int totalFavoriteCount, @JsonKey(name: 'total_share_count')  int totalShareCount, @JsonKey(name: 'total_videos')  int totalVideoCount, @JsonKey(name: 'follower_count')  int followerCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorStats() when $default != null:
return $default(_that.totalPlayCount,_that.totalLikeCount,_that.totalCommentCount,_that.totalFavoriteCount,_that.totalShareCount,_that.totalVideoCount,_that.followerCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_play_count')  int totalPlayCount, @JsonKey(name: 'total_like_count')  int totalLikeCount, @JsonKey(name: 'total_comment_count')  int totalCommentCount, @JsonKey(name: 'total_favorite_count')  int totalFavoriteCount, @JsonKey(name: 'total_share_count')  int totalShareCount, @JsonKey(name: 'total_videos')  int totalVideoCount, @JsonKey(name: 'follower_count')  int followerCount)  $default,) {final _that = this;
switch (_that) {
case _CreatorStats():
return $default(_that.totalPlayCount,_that.totalLikeCount,_that.totalCommentCount,_that.totalFavoriteCount,_that.totalShareCount,_that.totalVideoCount,_that.followerCount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_play_count')  int totalPlayCount, @JsonKey(name: 'total_like_count')  int totalLikeCount, @JsonKey(name: 'total_comment_count')  int totalCommentCount, @JsonKey(name: 'total_favorite_count')  int totalFavoriteCount, @JsonKey(name: 'total_share_count')  int totalShareCount, @JsonKey(name: 'total_videos')  int totalVideoCount, @JsonKey(name: 'follower_count')  int followerCount)?  $default,) {final _that = this;
switch (_that) {
case _CreatorStats() when $default != null:
return $default(_that.totalPlayCount,_that.totalLikeCount,_that.totalCommentCount,_that.totalFavoriteCount,_that.totalShareCount,_that.totalVideoCount,_that.followerCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatorStats implements CreatorStats {
  const _CreatorStats({@JsonKey(name: 'total_play_count') required this.totalPlayCount, @JsonKey(name: 'total_like_count') required this.totalLikeCount, @JsonKey(name: 'total_comment_count') required this.totalCommentCount, @JsonKey(name: 'total_favorite_count') required this.totalFavoriteCount, @JsonKey(name: 'total_share_count') required this.totalShareCount, @JsonKey(name: 'total_videos') required this.totalVideoCount, @JsonKey(name: 'follower_count') required this.followerCount});
  factory _CreatorStats.fromJson(Map<String, dynamic> json) => _$CreatorStatsFromJson(json);

@override@JsonKey(name: 'total_play_count') final  int totalPlayCount;
@override@JsonKey(name: 'total_like_count') final  int totalLikeCount;
@override@JsonKey(name: 'total_comment_count') final  int totalCommentCount;
@override@JsonKey(name: 'total_favorite_count') final  int totalFavoriteCount;
@override@JsonKey(name: 'total_share_count') final  int totalShareCount;
@override@JsonKey(name: 'total_videos') final  int totalVideoCount;
@override@JsonKey(name: 'follower_count') final  int followerCount;

/// Create a copy of CreatorStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorStatsCopyWith<_CreatorStats> get copyWith => __$CreatorStatsCopyWithImpl<_CreatorStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorStats&&(identical(other.totalPlayCount, totalPlayCount) || other.totalPlayCount == totalPlayCount)&&(identical(other.totalLikeCount, totalLikeCount) || other.totalLikeCount == totalLikeCount)&&(identical(other.totalCommentCount, totalCommentCount) || other.totalCommentCount == totalCommentCount)&&(identical(other.totalFavoriteCount, totalFavoriteCount) || other.totalFavoriteCount == totalFavoriteCount)&&(identical(other.totalShareCount, totalShareCount) || other.totalShareCount == totalShareCount)&&(identical(other.totalVideoCount, totalVideoCount) || other.totalVideoCount == totalVideoCount)&&(identical(other.followerCount, followerCount) || other.followerCount == followerCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalPlayCount,totalLikeCount,totalCommentCount,totalFavoriteCount,totalShareCount,totalVideoCount,followerCount);

@override
String toString() {
  return 'CreatorStats(totalPlayCount: $totalPlayCount, totalLikeCount: $totalLikeCount, totalCommentCount: $totalCommentCount, totalFavoriteCount: $totalFavoriteCount, totalShareCount: $totalShareCount, totalVideoCount: $totalVideoCount, followerCount: $followerCount)';
}


}

/// @nodoc
abstract mixin class _$CreatorStatsCopyWith<$Res> implements $CreatorStatsCopyWith<$Res> {
  factory _$CreatorStatsCopyWith(_CreatorStats value, $Res Function(_CreatorStats) _then) = __$CreatorStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_play_count') int totalPlayCount,@JsonKey(name: 'total_like_count') int totalLikeCount,@JsonKey(name: 'total_comment_count') int totalCommentCount,@JsonKey(name: 'total_favorite_count') int totalFavoriteCount,@JsonKey(name: 'total_share_count') int totalShareCount,@JsonKey(name: 'total_videos') int totalVideoCount,@JsonKey(name: 'follower_count') int followerCount
});




}
/// @nodoc
class __$CreatorStatsCopyWithImpl<$Res>
    implements _$CreatorStatsCopyWith<$Res> {
  __$CreatorStatsCopyWithImpl(this._self, this._then);

  final _CreatorStats _self;
  final $Res Function(_CreatorStats) _then;

/// Create a copy of CreatorStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalPlayCount = null,Object? totalLikeCount = null,Object? totalCommentCount = null,Object? totalFavoriteCount = null,Object? totalShareCount = null,Object? totalVideoCount = null,Object? followerCount = null,}) {
  return _then(_CreatorStats(
totalPlayCount: null == totalPlayCount ? _self.totalPlayCount : totalPlayCount // ignore: cast_nullable_to_non_nullable
as int,totalLikeCount: null == totalLikeCount ? _self.totalLikeCount : totalLikeCount // ignore: cast_nullable_to_non_nullable
as int,totalCommentCount: null == totalCommentCount ? _self.totalCommentCount : totalCommentCount // ignore: cast_nullable_to_non_nullable
as int,totalFavoriteCount: null == totalFavoriteCount ? _self.totalFavoriteCount : totalFavoriteCount // ignore: cast_nullable_to_non_nullable
as int,totalShareCount: null == totalShareCount ? _self.totalShareCount : totalShareCount // ignore: cast_nullable_to_non_nullable
as int,totalVideoCount: null == totalVideoCount ? _self.totalVideoCount : totalVideoCount // ignore: cast_nullable_to_non_nullable
as int,followerCount: null == followerCount ? _self.followerCount : followerCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CreatorTrendingData {

 String get date;@JsonKey(name: 'new_play') int get newPlay;@JsonKey(name: 'new_like') int get newLike;@JsonKey(name: 'new_comment') int get newComment;@JsonKey(name: 'new_favorite') int get newFavorite;
/// Create a copy of CreatorTrendingData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorTrendingDataCopyWith<CreatorTrendingData> get copyWith => _$CreatorTrendingDataCopyWithImpl<CreatorTrendingData>(this as CreatorTrendingData, _$identity);

  /// Serializes this CreatorTrendingData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorTrendingData&&(identical(other.date, date) || other.date == date)&&(identical(other.newPlay, newPlay) || other.newPlay == newPlay)&&(identical(other.newLike, newLike) || other.newLike == newLike)&&(identical(other.newComment, newComment) || other.newComment == newComment)&&(identical(other.newFavorite, newFavorite) || other.newFavorite == newFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,newPlay,newLike,newComment,newFavorite);

@override
String toString() {
  return 'CreatorTrendingData(date: $date, newPlay: $newPlay, newLike: $newLike, newComment: $newComment, newFavorite: $newFavorite)';
}


}

/// @nodoc
abstract mixin class $CreatorTrendingDataCopyWith<$Res>  {
  factory $CreatorTrendingDataCopyWith(CreatorTrendingData value, $Res Function(CreatorTrendingData) _then) = _$CreatorTrendingDataCopyWithImpl;
@useResult
$Res call({
 String date,@JsonKey(name: 'new_play') int newPlay,@JsonKey(name: 'new_like') int newLike,@JsonKey(name: 'new_comment') int newComment,@JsonKey(name: 'new_favorite') int newFavorite
});




}
/// @nodoc
class _$CreatorTrendingDataCopyWithImpl<$Res>
    implements $CreatorTrendingDataCopyWith<$Res> {
  _$CreatorTrendingDataCopyWithImpl(this._self, this._then);

  final CreatorTrendingData _self;
  final $Res Function(CreatorTrendingData) _then;

/// Create a copy of CreatorTrendingData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? newPlay = null,Object? newLike = null,Object? newComment = null,Object? newFavorite = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,newPlay: null == newPlay ? _self.newPlay : newPlay // ignore: cast_nullable_to_non_nullable
as int,newLike: null == newLike ? _self.newLike : newLike // ignore: cast_nullable_to_non_nullable
as int,newComment: null == newComment ? _self.newComment : newComment // ignore: cast_nullable_to_non_nullable
as int,newFavorite: null == newFavorite ? _self.newFavorite : newFavorite // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorTrendingData].
extension CreatorTrendingDataPatterns on CreatorTrendingData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorTrendingData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorTrendingData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorTrendingData value)  $default,){
final _that = this;
switch (_that) {
case _CreatorTrendingData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorTrendingData value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorTrendingData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'new_play')  int newPlay, @JsonKey(name: 'new_like')  int newLike, @JsonKey(name: 'new_comment')  int newComment, @JsonKey(name: 'new_favorite')  int newFavorite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorTrendingData() when $default != null:
return $default(_that.date,_that.newPlay,_that.newLike,_that.newComment,_that.newFavorite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date, @JsonKey(name: 'new_play')  int newPlay, @JsonKey(name: 'new_like')  int newLike, @JsonKey(name: 'new_comment')  int newComment, @JsonKey(name: 'new_favorite')  int newFavorite)  $default,) {final _that = this;
switch (_that) {
case _CreatorTrendingData():
return $default(_that.date,_that.newPlay,_that.newLike,_that.newComment,_that.newFavorite);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date, @JsonKey(name: 'new_play')  int newPlay, @JsonKey(name: 'new_like')  int newLike, @JsonKey(name: 'new_comment')  int newComment, @JsonKey(name: 'new_favorite')  int newFavorite)?  $default,) {final _that = this;
switch (_that) {
case _CreatorTrendingData() when $default != null:
return $default(_that.date,_that.newPlay,_that.newLike,_that.newComment,_that.newFavorite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatorTrendingData implements CreatorTrendingData {
  const _CreatorTrendingData({required this.date, @JsonKey(name: 'new_play') required this.newPlay, @JsonKey(name: 'new_like') required this.newLike, @JsonKey(name: 'new_comment') required this.newComment, @JsonKey(name: 'new_favorite') required this.newFavorite});
  factory _CreatorTrendingData.fromJson(Map<String, dynamic> json) => _$CreatorTrendingDataFromJson(json);

@override final  String date;
@override@JsonKey(name: 'new_play') final  int newPlay;
@override@JsonKey(name: 'new_like') final  int newLike;
@override@JsonKey(name: 'new_comment') final  int newComment;
@override@JsonKey(name: 'new_favorite') final  int newFavorite;

/// Create a copy of CreatorTrendingData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorTrendingDataCopyWith<_CreatorTrendingData> get copyWith => __$CreatorTrendingDataCopyWithImpl<_CreatorTrendingData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorTrendingDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorTrendingData&&(identical(other.date, date) || other.date == date)&&(identical(other.newPlay, newPlay) || other.newPlay == newPlay)&&(identical(other.newLike, newLike) || other.newLike == newLike)&&(identical(other.newComment, newComment) || other.newComment == newComment)&&(identical(other.newFavorite, newFavorite) || other.newFavorite == newFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,newPlay,newLike,newComment,newFavorite);

@override
String toString() {
  return 'CreatorTrendingData(date: $date, newPlay: $newPlay, newLike: $newLike, newComment: $newComment, newFavorite: $newFavorite)';
}


}

/// @nodoc
abstract mixin class _$CreatorTrendingDataCopyWith<$Res> implements $CreatorTrendingDataCopyWith<$Res> {
  factory _$CreatorTrendingDataCopyWith(_CreatorTrendingData value, $Res Function(_CreatorTrendingData) _then) = __$CreatorTrendingDataCopyWithImpl;
@override @useResult
$Res call({
 String date,@JsonKey(name: 'new_play') int newPlay,@JsonKey(name: 'new_like') int newLike,@JsonKey(name: 'new_comment') int newComment,@JsonKey(name: 'new_favorite') int newFavorite
});




}
/// @nodoc
class __$CreatorTrendingDataCopyWithImpl<$Res>
    implements _$CreatorTrendingDataCopyWith<$Res> {
  __$CreatorTrendingDataCopyWithImpl(this._self, this._then);

  final _CreatorTrendingData _self;
  final $Res Function(_CreatorTrendingData) _then;

/// Create a copy of CreatorTrendingData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? newPlay = null,Object? newLike = null,Object? newComment = null,Object? newFavorite = null,}) {
  return _then(_CreatorTrendingData(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,newPlay: null == newPlay ? _self.newPlay : newPlay // ignore: cast_nullable_to_non_nullable
as int,newLike: null == newLike ? _self.newLike : newLike // ignore: cast_nullable_to_non_nullable
as int,newComment: null == newComment ? _self.newComment : newComment // ignore: cast_nullable_to_non_nullable
as int,newFavorite: null == newFavorite ? _self.newFavorite : newFavorite // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
