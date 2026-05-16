// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_suggestions_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchSuggestionsModel {

 List<dynamic> get suggestions;
/// Create a copy of SearchSuggestionsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchSuggestionsModelCopyWith<SearchSuggestionsModel> get copyWith => _$SearchSuggestionsModelCopyWithImpl<SearchSuggestionsModel>(this as SearchSuggestionsModel, _$identity);

  /// Serializes this SearchSuggestionsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchSuggestionsModel&&const DeepCollectionEquality().equals(other.suggestions, suggestions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(suggestions));

@override
String toString() {
  return 'SearchSuggestionsModel(suggestions: $suggestions)';
}


}

/// @nodoc
abstract mixin class $SearchSuggestionsModelCopyWith<$Res>  {
  factory $SearchSuggestionsModelCopyWith(SearchSuggestionsModel value, $Res Function(SearchSuggestionsModel) _then) = _$SearchSuggestionsModelCopyWithImpl;
@useResult
$Res call({
 List<dynamic> suggestions
});




}
/// @nodoc
class _$SearchSuggestionsModelCopyWithImpl<$Res>
    implements $SearchSuggestionsModelCopyWith<$Res> {
  _$SearchSuggestionsModelCopyWithImpl(this._self, this._then);

  final SearchSuggestionsModel _self;
  final $Res Function(SearchSuggestionsModel) _then;

/// Create a copy of SearchSuggestionsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? suggestions = null,}) {
  return _then(_self.copyWith(
suggestions: null == suggestions ? _self.suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchSuggestionsModel].
extension SearchSuggestionsModelPatterns on SearchSuggestionsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchSuggestionsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchSuggestionsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchSuggestionsModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchSuggestionsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchSuggestionsModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchSuggestionsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<dynamic> suggestions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchSuggestionsModel() when $default != null:
return $default(_that.suggestions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<dynamic> suggestions)  $default,) {final _that = this;
switch (_that) {
case _SearchSuggestionsModel():
return $default(_that.suggestions);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<dynamic> suggestions)?  $default,) {final _that = this;
switch (_that) {
case _SearchSuggestionsModel() when $default != null:
return $default(_that.suggestions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchSuggestionsModel implements SearchSuggestionsModel {
  const _SearchSuggestionsModel({required final  List<dynamic> suggestions}): _suggestions = suggestions;
  factory _SearchSuggestionsModel.fromJson(Map<String, dynamic> json) => _$SearchSuggestionsModelFromJson(json);

 final  List<dynamic> _suggestions;
@override List<dynamic> get suggestions {
  if (_suggestions is EqualUnmodifiableListView) return _suggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestions);
}


/// Create a copy of SearchSuggestionsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchSuggestionsModelCopyWith<_SearchSuggestionsModel> get copyWith => __$SearchSuggestionsModelCopyWithImpl<_SearchSuggestionsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchSuggestionsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchSuggestionsModel&&const DeepCollectionEquality().equals(other._suggestions, _suggestions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_suggestions));

@override
String toString() {
  return 'SearchSuggestionsModel(suggestions: $suggestions)';
}


}

/// @nodoc
abstract mixin class _$SearchSuggestionsModelCopyWith<$Res> implements $SearchSuggestionsModelCopyWith<$Res> {
  factory _$SearchSuggestionsModelCopyWith(_SearchSuggestionsModel value, $Res Function(_SearchSuggestionsModel) _then) = __$SearchSuggestionsModelCopyWithImpl;
@override @useResult
$Res call({
 List<dynamic> suggestions
});




}
/// @nodoc
class __$SearchSuggestionsModelCopyWithImpl<$Res>
    implements _$SearchSuggestionsModelCopyWith<$Res> {
  __$SearchSuggestionsModelCopyWithImpl(this._self, this._then);

  final _SearchSuggestionsModel _self;
  final $Res Function(_SearchSuggestionsModel) _then;

/// Create a copy of SearchSuggestionsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? suggestions = null,}) {
  return _then(_SearchSuggestionsModel(
suggestions: null == suggestions ? _self._suggestions : suggestions // ignore: cast_nullable_to_non_nullable
as List<dynamic>,
  ));
}


}

// dart format on
