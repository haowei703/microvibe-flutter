// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HistoryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HistoryEvent()';
}


}

/// @nodoc
class $HistoryEventCopyWith<$Res>  {
$HistoryEventCopyWith(HistoryEvent _, $Res Function(HistoryEvent) __);
}


/// Adds pattern-matching-related methods to [HistoryEvent].
extension HistoryEventPatterns on HistoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadVideoHistory value)?  loadVideoHistory,TResult Function( _LoadVisitorHistory value)?  loadVisitorHistory,TResult Function( _DeleteVideoHistory value)?  deleteVideoHistory,TResult Function( _ClearVideoHistory value)?  clearVideoHistory,TResult Function( _TabChanged value)?  tabChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadVideoHistory() when loadVideoHistory != null:
return loadVideoHistory(_that);case _LoadVisitorHistory() when loadVisitorHistory != null:
return loadVisitorHistory(_that);case _DeleteVideoHistory() when deleteVideoHistory != null:
return deleteVideoHistory(_that);case _ClearVideoHistory() when clearVideoHistory != null:
return clearVideoHistory(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadVideoHistory value)  loadVideoHistory,required TResult Function( _LoadVisitorHistory value)  loadVisitorHistory,required TResult Function( _DeleteVideoHistory value)  deleteVideoHistory,required TResult Function( _ClearVideoHistory value)  clearVideoHistory,required TResult Function( _TabChanged value)  tabChanged,}){
final _that = this;
switch (_that) {
case _LoadVideoHistory():
return loadVideoHistory(_that);case _LoadVisitorHistory():
return loadVisitorHistory(_that);case _DeleteVideoHistory():
return deleteVideoHistory(_that);case _ClearVideoHistory():
return clearVideoHistory(_that);case _TabChanged():
return tabChanged(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadVideoHistory value)?  loadVideoHistory,TResult? Function( _LoadVisitorHistory value)?  loadVisitorHistory,TResult? Function( _DeleteVideoHistory value)?  deleteVideoHistory,TResult? Function( _ClearVideoHistory value)?  clearVideoHistory,TResult? Function( _TabChanged value)?  tabChanged,}){
final _that = this;
switch (_that) {
case _LoadVideoHistory() when loadVideoHistory != null:
return loadVideoHistory(_that);case _LoadVisitorHistory() when loadVisitorHistory != null:
return loadVisitorHistory(_that);case _DeleteVideoHistory() when deleteVideoHistory != null:
return deleteVideoHistory(_that);case _ClearVideoHistory() when clearVideoHistory != null:
return clearVideoHistory(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool refresh,  bool? finished)?  loadVideoHistory,TResult Function( bool refresh,  bool visited)?  loadVisitorHistory,TResult Function( int id)?  deleteVideoHistory,TResult Function()?  clearVideoHistory,TResult Function( int index)?  tabChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadVideoHistory() when loadVideoHistory != null:
return loadVideoHistory(_that.refresh,_that.finished);case _LoadVisitorHistory() when loadVisitorHistory != null:
return loadVisitorHistory(_that.refresh,_that.visited);case _DeleteVideoHistory() when deleteVideoHistory != null:
return deleteVideoHistory(_that.id);case _ClearVideoHistory() when clearVideoHistory != null:
return clearVideoHistory();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool refresh,  bool? finished)  loadVideoHistory,required TResult Function( bool refresh,  bool visited)  loadVisitorHistory,required TResult Function( int id)  deleteVideoHistory,required TResult Function()  clearVideoHistory,required TResult Function( int index)  tabChanged,}) {final _that = this;
switch (_that) {
case _LoadVideoHistory():
return loadVideoHistory(_that.refresh,_that.finished);case _LoadVisitorHistory():
return loadVisitorHistory(_that.refresh,_that.visited);case _DeleteVideoHistory():
return deleteVideoHistory(_that.id);case _ClearVideoHistory():
return clearVideoHistory();case _TabChanged():
return tabChanged(_that.index);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool refresh,  bool? finished)?  loadVideoHistory,TResult? Function( bool refresh,  bool visited)?  loadVisitorHistory,TResult? Function( int id)?  deleteVideoHistory,TResult? Function()?  clearVideoHistory,TResult? Function( int index)?  tabChanged,}) {final _that = this;
switch (_that) {
case _LoadVideoHistory() when loadVideoHistory != null:
return loadVideoHistory(_that.refresh,_that.finished);case _LoadVisitorHistory() when loadVisitorHistory != null:
return loadVisitorHistory(_that.refresh,_that.visited);case _DeleteVideoHistory() when deleteVideoHistory != null:
return deleteVideoHistory(_that.id);case _ClearVideoHistory() when clearVideoHistory != null:
return clearVideoHistory();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _:
  return null;

}
}

}

/// @nodoc


class _LoadVideoHistory implements HistoryEvent {
  const _LoadVideoHistory({this.refresh = false, this.finished});
  

@JsonKey() final  bool refresh;
 final  bool? finished;

/// Create a copy of HistoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadVideoHistoryCopyWith<_LoadVideoHistory> get copyWith => __$LoadVideoHistoryCopyWithImpl<_LoadVideoHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadVideoHistory&&(identical(other.refresh, refresh) || other.refresh == refresh)&&(identical(other.finished, finished) || other.finished == finished));
}


@override
int get hashCode => Object.hash(runtimeType,refresh,finished);

@override
String toString() {
  return 'HistoryEvent.loadVideoHistory(refresh: $refresh, finished: $finished)';
}


}

/// @nodoc
abstract mixin class _$LoadVideoHistoryCopyWith<$Res> implements $HistoryEventCopyWith<$Res> {
  factory _$LoadVideoHistoryCopyWith(_LoadVideoHistory value, $Res Function(_LoadVideoHistory) _then) = __$LoadVideoHistoryCopyWithImpl;
@useResult
$Res call({
 bool refresh, bool? finished
});




}
/// @nodoc
class __$LoadVideoHistoryCopyWithImpl<$Res>
    implements _$LoadVideoHistoryCopyWith<$Res> {
  __$LoadVideoHistoryCopyWithImpl(this._self, this._then);

  final _LoadVideoHistory _self;
  final $Res Function(_LoadVideoHistory) _then;

/// Create a copy of HistoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? refresh = null,Object? finished = freezed,}) {
  return _then(_LoadVideoHistory(
refresh: null == refresh ? _self.refresh : refresh // ignore: cast_nullable_to_non_nullable
as bool,finished: freezed == finished ? _self.finished : finished // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class _LoadVisitorHistory implements HistoryEvent {
  const _LoadVisitorHistory({this.refresh = false, this.visited = true});
  

@JsonKey() final  bool refresh;
@JsonKey() final  bool visited;

/// Create a copy of HistoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadVisitorHistoryCopyWith<_LoadVisitorHistory> get copyWith => __$LoadVisitorHistoryCopyWithImpl<_LoadVisitorHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadVisitorHistory&&(identical(other.refresh, refresh) || other.refresh == refresh)&&(identical(other.visited, visited) || other.visited == visited));
}


@override
int get hashCode => Object.hash(runtimeType,refresh,visited);

@override
String toString() {
  return 'HistoryEvent.loadVisitorHistory(refresh: $refresh, visited: $visited)';
}


}

/// @nodoc
abstract mixin class _$LoadVisitorHistoryCopyWith<$Res> implements $HistoryEventCopyWith<$Res> {
  factory _$LoadVisitorHistoryCopyWith(_LoadVisitorHistory value, $Res Function(_LoadVisitorHistory) _then) = __$LoadVisitorHistoryCopyWithImpl;
@useResult
$Res call({
 bool refresh, bool visited
});




}
/// @nodoc
class __$LoadVisitorHistoryCopyWithImpl<$Res>
    implements _$LoadVisitorHistoryCopyWith<$Res> {
  __$LoadVisitorHistoryCopyWithImpl(this._self, this._then);

  final _LoadVisitorHistory _self;
  final $Res Function(_LoadVisitorHistory) _then;

/// Create a copy of HistoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? refresh = null,Object? visited = null,}) {
  return _then(_LoadVisitorHistory(
refresh: null == refresh ? _self.refresh : refresh // ignore: cast_nullable_to_non_nullable
as bool,visited: null == visited ? _self.visited : visited // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _DeleteVideoHistory implements HistoryEvent {
  const _DeleteVideoHistory(this.id);
  

 final  int id;

/// Create a copy of HistoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteVideoHistoryCopyWith<_DeleteVideoHistory> get copyWith => __$DeleteVideoHistoryCopyWithImpl<_DeleteVideoHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteVideoHistory&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'HistoryEvent.deleteVideoHistory(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteVideoHistoryCopyWith<$Res> implements $HistoryEventCopyWith<$Res> {
  factory _$DeleteVideoHistoryCopyWith(_DeleteVideoHistory value, $Res Function(_DeleteVideoHistory) _then) = __$DeleteVideoHistoryCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$DeleteVideoHistoryCopyWithImpl<$Res>
    implements _$DeleteVideoHistoryCopyWith<$Res> {
  __$DeleteVideoHistoryCopyWithImpl(this._self, this._then);

  final _DeleteVideoHistory _self;
  final $Res Function(_DeleteVideoHistory) _then;

/// Create a copy of HistoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteVideoHistory(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ClearVideoHistory implements HistoryEvent {
  const _ClearVideoHistory();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearVideoHistory);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HistoryEvent.clearVideoHistory()';
}


}




/// @nodoc


class _TabChanged implements HistoryEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of HistoryEvent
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
  return 'HistoryEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $HistoryEventCopyWith<$Res> {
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

/// Create a copy of HistoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$HistoryState {

// 视频历史 - 不同筛选状态的分页缓存
 PagingState<int, VideoHistoryEntity> get allVideos; PagingState<int, VideoHistoryEntity> get unfinishedVideos; PagingState<int, VideoHistoryEntity> get finishedVideos; bool? get videoFilterFinished;// null: all, true: finished, false: unfinished
// 访客历史 - 不同类型的分页缓存
 PagingState<int, VisitorEntity> get visitedHistory; PagingState<int, VisitorEntity> get visitorsHistory; bool get isShowingVisited;// true: 我看过谁, false: 谁看过我
 int get currentTabIndex; String? get errorMessage;
/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryStateCopyWith<HistoryState> get copyWith => _$HistoryStateCopyWithImpl<HistoryState>(this as HistoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryState&&(identical(other.allVideos, allVideos) || other.allVideos == allVideos)&&(identical(other.unfinishedVideos, unfinishedVideos) || other.unfinishedVideos == unfinishedVideos)&&(identical(other.finishedVideos, finishedVideos) || other.finishedVideos == finishedVideos)&&(identical(other.videoFilterFinished, videoFilterFinished) || other.videoFilterFinished == videoFilterFinished)&&(identical(other.visitedHistory, visitedHistory) || other.visitedHistory == visitedHistory)&&(identical(other.visitorsHistory, visitorsHistory) || other.visitorsHistory == visitorsHistory)&&(identical(other.isShowingVisited, isShowingVisited) || other.isShowingVisited == isShowingVisited)&&(identical(other.currentTabIndex, currentTabIndex) || other.currentTabIndex == currentTabIndex)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,allVideos,unfinishedVideos,finishedVideos,videoFilterFinished,visitedHistory,visitorsHistory,isShowingVisited,currentTabIndex,errorMessage);

@override
String toString() {
  return 'HistoryState(allVideos: $allVideos, unfinishedVideos: $unfinishedVideos, finishedVideos: $finishedVideos, videoFilterFinished: $videoFilterFinished, visitedHistory: $visitedHistory, visitorsHistory: $visitorsHistory, isShowingVisited: $isShowingVisited, currentTabIndex: $currentTabIndex, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $HistoryStateCopyWith<$Res>  {
  factory $HistoryStateCopyWith(HistoryState value, $Res Function(HistoryState) _then) = _$HistoryStateCopyWithImpl;
@useResult
$Res call({
 PagingState<int, VideoHistoryEntity> allVideos, PagingState<int, VideoHistoryEntity> unfinishedVideos, PagingState<int, VideoHistoryEntity> finishedVideos, bool? videoFilterFinished, PagingState<int, VisitorEntity> visitedHistory, PagingState<int, VisitorEntity> visitorsHistory, bool isShowingVisited, int currentTabIndex, String? errorMessage
});




}
/// @nodoc
class _$HistoryStateCopyWithImpl<$Res>
    implements $HistoryStateCopyWith<$Res> {
  _$HistoryStateCopyWithImpl(this._self, this._then);

  final HistoryState _self;
  final $Res Function(HistoryState) _then;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allVideos = null,Object? unfinishedVideos = null,Object? finishedVideos = null,Object? videoFilterFinished = freezed,Object? visitedHistory = null,Object? visitorsHistory = null,Object? isShowingVisited = null,Object? currentTabIndex = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
allVideos: null == allVideos ? _self.allVideos : allVideos // ignore: cast_nullable_to_non_nullable
as PagingState<int, VideoHistoryEntity>,unfinishedVideos: null == unfinishedVideos ? _self.unfinishedVideos : unfinishedVideos // ignore: cast_nullable_to_non_nullable
as PagingState<int, VideoHistoryEntity>,finishedVideos: null == finishedVideos ? _self.finishedVideos : finishedVideos // ignore: cast_nullable_to_non_nullable
as PagingState<int, VideoHistoryEntity>,videoFilterFinished: freezed == videoFilterFinished ? _self.videoFilterFinished : videoFilterFinished // ignore: cast_nullable_to_non_nullable
as bool?,visitedHistory: null == visitedHistory ? _self.visitedHistory : visitedHistory // ignore: cast_nullable_to_non_nullable
as PagingState<int, VisitorEntity>,visitorsHistory: null == visitorsHistory ? _self.visitorsHistory : visitorsHistory // ignore: cast_nullable_to_non_nullable
as PagingState<int, VisitorEntity>,isShowingVisited: null == isShowingVisited ? _self.isShowingVisited : isShowingVisited // ignore: cast_nullable_to_non_nullable
as bool,currentTabIndex: null == currentTabIndex ? _self.currentTabIndex : currentTabIndex // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryState].
extension HistoryStatePatterns on HistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryState value)  $default,){
final _that = this;
switch (_that) {
case _HistoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryState value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PagingState<int, VideoHistoryEntity> allVideos,  PagingState<int, VideoHistoryEntity> unfinishedVideos,  PagingState<int, VideoHistoryEntity> finishedVideos,  bool? videoFilterFinished,  PagingState<int, VisitorEntity> visitedHistory,  PagingState<int, VisitorEntity> visitorsHistory,  bool isShowingVisited,  int currentTabIndex,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
return $default(_that.allVideos,_that.unfinishedVideos,_that.finishedVideos,_that.videoFilterFinished,_that.visitedHistory,_that.visitorsHistory,_that.isShowingVisited,_that.currentTabIndex,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PagingState<int, VideoHistoryEntity> allVideos,  PagingState<int, VideoHistoryEntity> unfinishedVideos,  PagingState<int, VideoHistoryEntity> finishedVideos,  bool? videoFilterFinished,  PagingState<int, VisitorEntity> visitedHistory,  PagingState<int, VisitorEntity> visitorsHistory,  bool isShowingVisited,  int currentTabIndex,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _HistoryState():
return $default(_that.allVideos,_that.unfinishedVideos,_that.finishedVideos,_that.videoFilterFinished,_that.visitedHistory,_that.visitorsHistory,_that.isShowingVisited,_that.currentTabIndex,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PagingState<int, VideoHistoryEntity> allVideos,  PagingState<int, VideoHistoryEntity> unfinishedVideos,  PagingState<int, VideoHistoryEntity> finishedVideos,  bool? videoFilterFinished,  PagingState<int, VisitorEntity> visitedHistory,  PagingState<int, VisitorEntity> visitorsHistory,  bool isShowingVisited,  int currentTabIndex,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _HistoryState() when $default != null:
return $default(_that.allVideos,_that.unfinishedVideos,_that.finishedVideos,_that.videoFilterFinished,_that.visitedHistory,_that.visitorsHistory,_that.isShowingVisited,_that.currentTabIndex,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryState implements HistoryState {
  const _HistoryState({required this.allVideos, required this.unfinishedVideos, required this.finishedVideos, this.videoFilterFinished, required this.visitedHistory, required this.visitorsHistory, this.isShowingVisited = true, this.currentTabIndex = 0, this.errorMessage});
  

// 视频历史 - 不同筛选状态的分页缓存
@override final  PagingState<int, VideoHistoryEntity> allVideos;
@override final  PagingState<int, VideoHistoryEntity> unfinishedVideos;
@override final  PagingState<int, VideoHistoryEntity> finishedVideos;
@override final  bool? videoFilterFinished;
// null: all, true: finished, false: unfinished
// 访客历史 - 不同类型的分页缓存
@override final  PagingState<int, VisitorEntity> visitedHistory;
@override final  PagingState<int, VisitorEntity> visitorsHistory;
@override@JsonKey() final  bool isShowingVisited;
// true: 我看过谁, false: 谁看过我
@override@JsonKey() final  int currentTabIndex;
@override final  String? errorMessage;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryStateCopyWith<_HistoryState> get copyWith => __$HistoryStateCopyWithImpl<_HistoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryState&&(identical(other.allVideos, allVideos) || other.allVideos == allVideos)&&(identical(other.unfinishedVideos, unfinishedVideos) || other.unfinishedVideos == unfinishedVideos)&&(identical(other.finishedVideos, finishedVideos) || other.finishedVideos == finishedVideos)&&(identical(other.videoFilterFinished, videoFilterFinished) || other.videoFilterFinished == videoFilterFinished)&&(identical(other.visitedHistory, visitedHistory) || other.visitedHistory == visitedHistory)&&(identical(other.visitorsHistory, visitorsHistory) || other.visitorsHistory == visitorsHistory)&&(identical(other.isShowingVisited, isShowingVisited) || other.isShowingVisited == isShowingVisited)&&(identical(other.currentTabIndex, currentTabIndex) || other.currentTabIndex == currentTabIndex)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,allVideos,unfinishedVideos,finishedVideos,videoFilterFinished,visitedHistory,visitorsHistory,isShowingVisited,currentTabIndex,errorMessage);

@override
String toString() {
  return 'HistoryState(allVideos: $allVideos, unfinishedVideos: $unfinishedVideos, finishedVideos: $finishedVideos, videoFilterFinished: $videoFilterFinished, visitedHistory: $visitedHistory, visitorsHistory: $visitorsHistory, isShowingVisited: $isShowingVisited, currentTabIndex: $currentTabIndex, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$HistoryStateCopyWith<$Res> implements $HistoryStateCopyWith<$Res> {
  factory _$HistoryStateCopyWith(_HistoryState value, $Res Function(_HistoryState) _then) = __$HistoryStateCopyWithImpl;
@override @useResult
$Res call({
 PagingState<int, VideoHistoryEntity> allVideos, PagingState<int, VideoHistoryEntity> unfinishedVideos, PagingState<int, VideoHistoryEntity> finishedVideos, bool? videoFilterFinished, PagingState<int, VisitorEntity> visitedHistory, PagingState<int, VisitorEntity> visitorsHistory, bool isShowingVisited, int currentTabIndex, String? errorMessage
});




}
/// @nodoc
class __$HistoryStateCopyWithImpl<$Res>
    implements _$HistoryStateCopyWith<$Res> {
  __$HistoryStateCopyWithImpl(this._self, this._then);

  final _HistoryState _self;
  final $Res Function(_HistoryState) _then;

/// Create a copy of HistoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allVideos = null,Object? unfinishedVideos = null,Object? finishedVideos = null,Object? videoFilterFinished = freezed,Object? visitedHistory = null,Object? visitorsHistory = null,Object? isShowingVisited = null,Object? currentTabIndex = null,Object? errorMessage = freezed,}) {
  return _then(_HistoryState(
allVideos: null == allVideos ? _self.allVideos : allVideos // ignore: cast_nullable_to_non_nullable
as PagingState<int, VideoHistoryEntity>,unfinishedVideos: null == unfinishedVideos ? _self.unfinishedVideos : unfinishedVideos // ignore: cast_nullable_to_non_nullable
as PagingState<int, VideoHistoryEntity>,finishedVideos: null == finishedVideos ? _self.finishedVideos : finishedVideos // ignore: cast_nullable_to_non_nullable
as PagingState<int, VideoHistoryEntity>,videoFilterFinished: freezed == videoFilterFinished ? _self.videoFilterFinished : videoFilterFinished // ignore: cast_nullable_to_non_nullable
as bool?,visitedHistory: null == visitedHistory ? _self.visitedHistory : visitedHistory // ignore: cast_nullable_to_non_nullable
as PagingState<int, VisitorEntity>,visitorsHistory: null == visitorsHistory ? _self.visitorsHistory : visitorsHistory // ignore: cast_nullable_to_non_nullable
as PagingState<int, VisitorEntity>,isShowingVisited: null == isShowingVisited ? _self.isShowingVisited : isShowingVisited // ignore: cast_nullable_to_non_nullable
as bool,currentTabIndex: null == currentTabIndex ? _self.currentTabIndex : currentTabIndex // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
