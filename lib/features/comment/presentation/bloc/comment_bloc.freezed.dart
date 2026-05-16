// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comment_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CommentEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommentEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CommentEvent()';
}


}

/// @nodoc
class $CommentEventCopyWith<$Res>  {
$CommentEventCopyWith(CommentEvent _, $Res Function(CommentEvent) __);
}


/// Adds pattern-matching-related methods to [CommentEvent].
extension CommentEventPatterns on CommentEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchComments value)?  fetchComments,TResult Function( _PostComment value)?  postComment,TResult Function( _LikeComment value)?  likeComment,TResult Function( _FetchReplies value)?  fetchReplies,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchComments() when fetchComments != null:
return fetchComments(_that);case _PostComment() when postComment != null:
return postComment(_that);case _LikeComment() when likeComment != null:
return likeComment(_that);case _FetchReplies() when fetchReplies != null:
return fetchReplies(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchComments value)  fetchComments,required TResult Function( _PostComment value)  postComment,required TResult Function( _LikeComment value)  likeComment,required TResult Function( _FetchReplies value)  fetchReplies,}){
final _that = this;
switch (_that) {
case _FetchComments():
return fetchComments(_that);case _PostComment():
return postComment(_that);case _LikeComment():
return likeComment(_that);case _FetchReplies():
return fetchReplies(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchComments value)?  fetchComments,TResult? Function( _PostComment value)?  postComment,TResult? Function( _LikeComment value)?  likeComment,TResult? Function( _FetchReplies value)?  fetchReplies,}){
final _that = this;
switch (_that) {
case _FetchComments() when fetchComments != null:
return fetchComments(_that);case _PostComment() when postComment != null:
return postComment(_that);case _LikeComment() when likeComment != null:
return likeComment(_that);case _FetchReplies() when fetchReplies != null:
return fetchReplies(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int videoId,  bool isRefresh)?  fetchComments,TResult Function( int videoId,  String content,  int? parentId,  int? replyToUserId)?  postComment,TResult Function( int commentId)?  likeComment,TResult Function( int commentId,  int page,  int pageSize)?  fetchReplies,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchComments() when fetchComments != null:
return fetchComments(_that.videoId,_that.isRefresh);case _PostComment() when postComment != null:
return postComment(_that.videoId,_that.content,_that.parentId,_that.replyToUserId);case _LikeComment() when likeComment != null:
return likeComment(_that.commentId);case _FetchReplies() when fetchReplies != null:
return fetchReplies(_that.commentId,_that.page,_that.pageSize);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int videoId,  bool isRefresh)  fetchComments,required TResult Function( int videoId,  String content,  int? parentId,  int? replyToUserId)  postComment,required TResult Function( int commentId)  likeComment,required TResult Function( int commentId,  int page,  int pageSize)  fetchReplies,}) {final _that = this;
switch (_that) {
case _FetchComments():
return fetchComments(_that.videoId,_that.isRefresh);case _PostComment():
return postComment(_that.videoId,_that.content,_that.parentId,_that.replyToUserId);case _LikeComment():
return likeComment(_that.commentId);case _FetchReplies():
return fetchReplies(_that.commentId,_that.page,_that.pageSize);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int videoId,  bool isRefresh)?  fetchComments,TResult? Function( int videoId,  String content,  int? parentId,  int? replyToUserId)?  postComment,TResult? Function( int commentId)?  likeComment,TResult? Function( int commentId,  int page,  int pageSize)?  fetchReplies,}) {final _that = this;
switch (_that) {
case _FetchComments() when fetchComments != null:
return fetchComments(_that.videoId,_that.isRefresh);case _PostComment() when postComment != null:
return postComment(_that.videoId,_that.content,_that.parentId,_that.replyToUserId);case _LikeComment() when likeComment != null:
return likeComment(_that.commentId);case _FetchReplies() when fetchReplies != null:
return fetchReplies(_that.commentId,_that.page,_that.pageSize);case _:
  return null;

}
}

}

/// @nodoc


class _FetchComments implements CommentEvent {
  const _FetchComments({required this.videoId, this.isRefresh = false});
  

 final  int videoId;
@JsonKey() final  bool isRefresh;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchCommentsCopyWith<_FetchComments> get copyWith => __$FetchCommentsCopyWithImpl<_FetchComments>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchComments&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.isRefresh, isRefresh) || other.isRefresh == isRefresh));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,isRefresh);

@override
String toString() {
  return 'CommentEvent.fetchComments(videoId: $videoId, isRefresh: $isRefresh)';
}


}

/// @nodoc
abstract mixin class _$FetchCommentsCopyWith<$Res> implements $CommentEventCopyWith<$Res> {
  factory _$FetchCommentsCopyWith(_FetchComments value, $Res Function(_FetchComments) _then) = __$FetchCommentsCopyWithImpl;
@useResult
$Res call({
 int videoId, bool isRefresh
});




}
/// @nodoc
class __$FetchCommentsCopyWithImpl<$Res>
    implements _$FetchCommentsCopyWith<$Res> {
  __$FetchCommentsCopyWithImpl(this._self, this._then);

  final _FetchComments _self;
  final $Res Function(_FetchComments) _then;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? isRefresh = null,}) {
  return _then(_FetchComments(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,isRefresh: null == isRefresh ? _self.isRefresh : isRefresh // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _PostComment implements CommentEvent {
  const _PostComment({required this.videoId, required this.content, this.parentId, this.replyToUserId});
  

 final  int videoId;
 final  String content;
 final  int? parentId;
 final  int? replyToUserId;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostCommentCopyWith<_PostComment> get copyWith => __$PostCommentCopyWithImpl<_PostComment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostComment&&(identical(other.videoId, videoId) || other.videoId == videoId)&&(identical(other.content, content) || other.content == content)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.replyToUserId, replyToUserId) || other.replyToUserId == replyToUserId));
}


@override
int get hashCode => Object.hash(runtimeType,videoId,content,parentId,replyToUserId);

@override
String toString() {
  return 'CommentEvent.postComment(videoId: $videoId, content: $content, parentId: $parentId, replyToUserId: $replyToUserId)';
}


}

/// @nodoc
abstract mixin class _$PostCommentCopyWith<$Res> implements $CommentEventCopyWith<$Res> {
  factory _$PostCommentCopyWith(_PostComment value, $Res Function(_PostComment) _then) = __$PostCommentCopyWithImpl;
@useResult
$Res call({
 int videoId, String content, int? parentId, int? replyToUserId
});




}
/// @nodoc
class __$PostCommentCopyWithImpl<$Res>
    implements _$PostCommentCopyWith<$Res> {
  __$PostCommentCopyWithImpl(this._self, this._then);

  final _PostComment _self;
  final $Res Function(_PostComment) _then;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? videoId = null,Object? content = null,Object? parentId = freezed,Object? replyToUserId = freezed,}) {
  return _then(_PostComment(
videoId: null == videoId ? _self.videoId : videoId // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as int?,replyToUserId: freezed == replyToUserId ? _self.replyToUserId : replyToUserId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class _LikeComment implements CommentEvent {
  const _LikeComment({required this.commentId});
  

 final  int commentId;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LikeCommentCopyWith<_LikeComment> get copyWith => __$LikeCommentCopyWithImpl<_LikeComment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LikeComment&&(identical(other.commentId, commentId) || other.commentId == commentId));
}


@override
int get hashCode => Object.hash(runtimeType,commentId);

@override
String toString() {
  return 'CommentEvent.likeComment(commentId: $commentId)';
}


}

/// @nodoc
abstract mixin class _$LikeCommentCopyWith<$Res> implements $CommentEventCopyWith<$Res> {
  factory _$LikeCommentCopyWith(_LikeComment value, $Res Function(_LikeComment) _then) = __$LikeCommentCopyWithImpl;
@useResult
$Res call({
 int commentId
});




}
/// @nodoc
class __$LikeCommentCopyWithImpl<$Res>
    implements _$LikeCommentCopyWith<$Res> {
  __$LikeCommentCopyWithImpl(this._self, this._then);

  final _LikeComment _self;
  final $Res Function(_LikeComment) _then;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? commentId = null,}) {
  return _then(_LikeComment(
commentId: null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _FetchReplies implements CommentEvent {
  const _FetchReplies({required this.commentId, this.page = 1, this.pageSize = 3});
  

 final  int commentId;
@JsonKey() final  int page;
@JsonKey() final  int pageSize;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchRepliesCopyWith<_FetchReplies> get copyWith => __$FetchRepliesCopyWithImpl<_FetchReplies>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchReplies&&(identical(other.commentId, commentId) || other.commentId == commentId)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize));
}


@override
int get hashCode => Object.hash(runtimeType,commentId,page,pageSize);

@override
String toString() {
  return 'CommentEvent.fetchReplies(commentId: $commentId, page: $page, pageSize: $pageSize)';
}


}

/// @nodoc
abstract mixin class _$FetchRepliesCopyWith<$Res> implements $CommentEventCopyWith<$Res> {
  factory _$FetchRepliesCopyWith(_FetchReplies value, $Res Function(_FetchReplies) _then) = __$FetchRepliesCopyWithImpl;
@useResult
$Res call({
 int commentId, int page, int pageSize
});




}
/// @nodoc
class __$FetchRepliesCopyWithImpl<$Res>
    implements _$FetchRepliesCopyWith<$Res> {
  __$FetchRepliesCopyWithImpl(this._self, this._then);

  final _FetchReplies _self;
  final $Res Function(_FetchReplies) _then;

/// Create a copy of CommentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? commentId = null,Object? page = null,Object? pageSize = null,}) {
  return _then(_FetchReplies(
commentId: null == commentId ? _self.commentId : commentId // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$CommentState {

 CommentBlocStatus get status; List<CommentEntity> get comments; String? get errorMessage; bool get hasMore; int get currentPage;
/// Create a copy of CommentState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentStateCopyWith<CommentState> get copyWith => _$CommentStateCopyWithImpl<CommentState>(this as CommentState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommentState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.comments, comments)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(comments),errorMessage,hasMore,currentPage);

@override
String toString() {
  return 'CommentState(status: $status, comments: $comments, errorMessage: $errorMessage, hasMore: $hasMore, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class $CommentStateCopyWith<$Res>  {
  factory $CommentStateCopyWith(CommentState value, $Res Function(CommentState) _then) = _$CommentStateCopyWithImpl;
@useResult
$Res call({
 CommentBlocStatus status, List<CommentEntity> comments, String? errorMessage, bool hasMore, int currentPage
});




}
/// @nodoc
class _$CommentStateCopyWithImpl<$Res>
    implements $CommentStateCopyWith<$Res> {
  _$CommentStateCopyWithImpl(this._self, this._then);

  final CommentState _self;
  final $Res Function(CommentState) _then;

/// Create a copy of CommentState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? comments = null,Object? errorMessage = freezed,Object? hasMore = null,Object? currentPage = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommentBlocStatus,comments: null == comments ? _self.comments : comments // ignore: cast_nullable_to_non_nullable
as List<CommentEntity>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CommentState].
extension CommentStatePatterns on CommentState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommentState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommentState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommentState value)  $default,){
final _that = this;
switch (_that) {
case _CommentState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommentState value)?  $default,){
final _that = this;
switch (_that) {
case _CommentState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CommentBlocStatus status,  List<CommentEntity> comments,  String? errorMessage,  bool hasMore,  int currentPage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommentState() when $default != null:
return $default(_that.status,_that.comments,_that.errorMessage,_that.hasMore,_that.currentPage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CommentBlocStatus status,  List<CommentEntity> comments,  String? errorMessage,  bool hasMore,  int currentPage)  $default,) {final _that = this;
switch (_that) {
case _CommentState():
return $default(_that.status,_that.comments,_that.errorMessage,_that.hasMore,_that.currentPage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CommentBlocStatus status,  List<CommentEntity> comments,  String? errorMessage,  bool hasMore,  int currentPage)?  $default,) {final _that = this;
switch (_that) {
case _CommentState() when $default != null:
return $default(_that.status,_that.comments,_that.errorMessage,_that.hasMore,_that.currentPage);case _:
  return null;

}
}

}

/// @nodoc


class _CommentState implements CommentState {
  const _CommentState({this.status = CommentBlocStatus.initial, final  List<CommentEntity> comments = const [], this.errorMessage, this.hasMore = false, this.currentPage = 1}): _comments = comments;
  

@override@JsonKey() final  CommentBlocStatus status;
 final  List<CommentEntity> _comments;
@override@JsonKey() List<CommentEntity> get comments {
  if (_comments is EqualUnmodifiableListView) return _comments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comments);
}

@override final  String? errorMessage;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  int currentPage;

/// Create a copy of CommentState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentStateCopyWith<_CommentState> get copyWith => __$CommentStateCopyWithImpl<_CommentState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommentState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._comments, _comments)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_comments),errorMessage,hasMore,currentPage);

@override
String toString() {
  return 'CommentState(status: $status, comments: $comments, errorMessage: $errorMessage, hasMore: $hasMore, currentPage: $currentPage)';
}


}

/// @nodoc
abstract mixin class _$CommentStateCopyWith<$Res> implements $CommentStateCopyWith<$Res> {
  factory _$CommentStateCopyWith(_CommentState value, $Res Function(_CommentState) _then) = __$CommentStateCopyWithImpl;
@override @useResult
$Res call({
 CommentBlocStatus status, List<CommentEntity> comments, String? errorMessage, bool hasMore, int currentPage
});




}
/// @nodoc
class __$CommentStateCopyWithImpl<$Res>
    implements _$CommentStateCopyWith<$Res> {
  __$CommentStateCopyWithImpl(this._self, this._then);

  final _CommentState _self;
  final $Res Function(_CommentState) _then;

/// Create a copy of CommentState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? comments = null,Object? errorMessage = freezed,Object? hasMore = null,Object? currentPage = null,}) {
  return _then(_CommentState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CommentBlocStatus,comments: null == comments ? _self._comments : comments // ignore: cast_nullable_to_non_nullable
as List<CommentEntity>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
