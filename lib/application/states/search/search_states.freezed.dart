// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchData {

 SearchMode get mode; String get query; List<SearchResultEntity> get results; SearchProgressEntity? get progress; List<String> get history; bool get isPartial; int get corpusDays; int get deepLimit; DateTime? get customSince; DateTime? get customUntil;
/// Create a copy of SearchData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchDataCopyWith<SearchData> get copyWith => _$SearchDataCopyWithImpl<SearchData>(this as SearchData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchData&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.results, results)&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.isPartial, isPartial) || other.isPartial == isPartial)&&(identical(other.corpusDays, corpusDays) || other.corpusDays == corpusDays)&&(identical(other.deepLimit, deepLimit) || other.deepLimit == deepLimit)&&(identical(other.customSince, customSince) || other.customSince == customSince)&&(identical(other.customUntil, customUntil) || other.customUntil == customUntil));
}


@override
int get hashCode => Object.hash(runtimeType,mode,query,const DeepCollectionEquality().hash(results),progress,const DeepCollectionEquality().hash(history),isPartial,corpusDays,deepLimit,customSince,customUntil);

@override
String toString() {
  return 'SearchData(mode: $mode, query: $query, results: $results, progress: $progress, history: $history, isPartial: $isPartial, corpusDays: $corpusDays, deepLimit: $deepLimit, customSince: $customSince, customUntil: $customUntil)';
}


}

/// @nodoc
abstract mixin class $SearchDataCopyWith<$Res>  {
  factory $SearchDataCopyWith(SearchData value, $Res Function(SearchData) _then) = _$SearchDataCopyWithImpl;
@useResult
$Res call({
 SearchMode mode, String query, List<SearchResultEntity> results, SearchProgressEntity? progress, List<String> history, bool isPartial, int corpusDays, int deepLimit, DateTime? customSince, DateTime? customUntil
});


$SearchProgressEntityCopyWith<$Res>? get progress;

}
/// @nodoc
class _$SearchDataCopyWithImpl<$Res>
    implements $SearchDataCopyWith<$Res> {
  _$SearchDataCopyWithImpl(this._self, this._then);

  final SearchData _self;
  final $Res Function(SearchData) _then;

/// Create a copy of SearchData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? query = null,Object? results = null,Object? progress = freezed,Object? history = null,Object? isPartial = null,Object? corpusDays = null,Object? deepLimit = null,Object? customSince = freezed,Object? customUntil = freezed,}) {
  return _then(_self.copyWith(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SearchMode,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<SearchResultEntity>,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as SearchProgressEntity?,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<String>,isPartial: null == isPartial ? _self.isPartial : isPartial // ignore: cast_nullable_to_non_nullable
as bool,corpusDays: null == corpusDays ? _self.corpusDays : corpusDays // ignore: cast_nullable_to_non_nullable
as int,deepLimit: null == deepLimit ? _self.deepLimit : deepLimit // ignore: cast_nullable_to_non_nullable
as int,customSince: freezed == customSince ? _self.customSince : customSince // ignore: cast_nullable_to_non_nullable
as DateTime?,customUntil: freezed == customUntil ? _self.customUntil : customUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of SearchData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchProgressEntityCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $SearchProgressEntityCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchData].
extension SearchDataPatterns on SearchData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchData value)  $default,){
final _that = this;
switch (_that) {
case _SearchData():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchData value)?  $default,){
final _that = this;
switch (_that) {
case _SearchData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SearchMode mode,  String query,  List<SearchResultEntity> results,  SearchProgressEntity? progress,  List<String> history,  bool isPartial,  int corpusDays,  int deepLimit,  DateTime? customSince,  DateTime? customUntil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchData() when $default != null:
return $default(_that.mode,_that.query,_that.results,_that.progress,_that.history,_that.isPartial,_that.corpusDays,_that.deepLimit,_that.customSince,_that.customUntil);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SearchMode mode,  String query,  List<SearchResultEntity> results,  SearchProgressEntity? progress,  List<String> history,  bool isPartial,  int corpusDays,  int deepLimit,  DateTime? customSince,  DateTime? customUntil)  $default,) {final _that = this;
switch (_that) {
case _SearchData():
return $default(_that.mode,_that.query,_that.results,_that.progress,_that.history,_that.isPartial,_that.corpusDays,_that.deepLimit,_that.customSince,_that.customUntil);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SearchMode mode,  String query,  List<SearchResultEntity> results,  SearchProgressEntity? progress,  List<String> history,  bool isPartial,  int corpusDays,  int deepLimit,  DateTime? customSince,  DateTime? customUntil)?  $default,) {final _that = this;
switch (_that) {
case _SearchData() when $default != null:
return $default(_that.mode,_that.query,_that.results,_that.progress,_that.history,_that.isPartial,_that.corpusDays,_that.deepLimit,_that.customSince,_that.customUntil);case _:
  return null;

}
}

}

/// @nodoc


class _SearchData implements SearchData {
  const _SearchData({this.mode = SearchMode.quick, this.query = '', final  List<SearchResultEntity> results = const <SearchResultEntity>[], this.progress, final  List<String> history = const <String>[], this.isPartial = false, this.corpusDays = 7, this.deepLimit = 60, this.customSince, this.customUntil}): _results = results,_history = history;
  

@override@JsonKey() final  SearchMode mode;
@override@JsonKey() final  String query;
 final  List<SearchResultEntity> _results;
@override@JsonKey() List<SearchResultEntity> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}

@override final  SearchProgressEntity? progress;
 final  List<String> _history;
@override@JsonKey() List<String> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override@JsonKey() final  bool isPartial;
@override@JsonKey() final  int corpusDays;
@override@JsonKey() final  int deepLimit;
@override final  DateTime? customSince;
@override final  DateTime? customUntil;

/// Create a copy of SearchData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchDataCopyWith<_SearchData> get copyWith => __$SearchDataCopyWithImpl<_SearchData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchData&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other._results, _results)&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.isPartial, isPartial) || other.isPartial == isPartial)&&(identical(other.corpusDays, corpusDays) || other.corpusDays == corpusDays)&&(identical(other.deepLimit, deepLimit) || other.deepLimit == deepLimit)&&(identical(other.customSince, customSince) || other.customSince == customSince)&&(identical(other.customUntil, customUntil) || other.customUntil == customUntil));
}


@override
int get hashCode => Object.hash(runtimeType,mode,query,const DeepCollectionEquality().hash(_results),progress,const DeepCollectionEquality().hash(_history),isPartial,corpusDays,deepLimit,customSince,customUntil);

@override
String toString() {
  return 'SearchData(mode: $mode, query: $query, results: $results, progress: $progress, history: $history, isPartial: $isPartial, corpusDays: $corpusDays, deepLimit: $deepLimit, customSince: $customSince, customUntil: $customUntil)';
}


}

/// @nodoc
abstract mixin class _$SearchDataCopyWith<$Res> implements $SearchDataCopyWith<$Res> {
  factory _$SearchDataCopyWith(_SearchData value, $Res Function(_SearchData) _then) = __$SearchDataCopyWithImpl;
@override @useResult
$Res call({
 SearchMode mode, String query, List<SearchResultEntity> results, SearchProgressEntity? progress, List<String> history, bool isPartial, int corpusDays, int deepLimit, DateTime? customSince, DateTime? customUntil
});


@override $SearchProgressEntityCopyWith<$Res>? get progress;

}
/// @nodoc
class __$SearchDataCopyWithImpl<$Res>
    implements _$SearchDataCopyWith<$Res> {
  __$SearchDataCopyWithImpl(this._self, this._then);

  final _SearchData _self;
  final $Res Function(_SearchData) _then;

/// Create a copy of SearchData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? query = null,Object? results = null,Object? progress = freezed,Object? history = null,Object? isPartial = null,Object? corpusDays = null,Object? deepLimit = null,Object? customSince = freezed,Object? customUntil = freezed,}) {
  return _then(_SearchData(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SearchMode,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<SearchResultEntity>,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as SearchProgressEntity?,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<String>,isPartial: null == isPartial ? _self.isPartial : isPartial // ignore: cast_nullable_to_non_nullable
as bool,corpusDays: null == corpusDays ? _self.corpusDays : corpusDays // ignore: cast_nullable_to_non_nullable
as int,deepLimit: null == deepLimit ? _self.deepLimit : deepLimit // ignore: cast_nullable_to_non_nullable
as int,customSince: freezed == customSince ? _self.customSince : customSince // ignore: cast_nullable_to_non_nullable
as DateTime?,customUntil: freezed == customUntil ? _self.customUntil : customUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of SearchData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchProgressEntityCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $SearchProgressEntityCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

/// @nodoc
mixin _$SearchState {

 SearchData get data;
/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchStateCopyWith<SearchState> get copyWith => _$SearchStateCopyWithImpl<SearchState>(this as SearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchState&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'SearchState(data: $data)';
}


}

/// @nodoc
abstract mixin class $SearchStateCopyWith<$Res>  {
  factory $SearchStateCopyWith(SearchState value, $Res Function(SearchState) _then) = _$SearchStateCopyWithImpl;
@useResult
$Res call({
 SearchData data
});


$SearchDataCopyWith<$Res> get data;

}
/// @nodoc
class _$SearchStateCopyWithImpl<$Res>
    implements $SearchStateCopyWith<$Res> {
  _$SearchStateCopyWithImpl(this._self, this._then);

  final SearchState _self;
  final $Res Function(SearchState) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SearchData,
  ));
}
/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchDataCopyWith<$Res> get data {
  
  return $SearchDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchState].
extension SearchStatePatterns on SearchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchIdle value)?  idle,TResult Function( SearchRunning value)?  running,TResult Function( SearchCompleted value)?  completed,TResult Function( SearchCancelled value)?  cancelled,TResult Function( SearchFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that);case SearchRunning() when running != null:
return running(_that);case SearchCompleted() when completed != null:
return completed(_that);case SearchCancelled() when cancelled != null:
return cancelled(_that);case SearchFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchIdle value)  idle,required TResult Function( SearchRunning value)  running,required TResult Function( SearchCompleted value)  completed,required TResult Function( SearchCancelled value)  cancelled,required TResult Function( SearchFailure value)  failure,}){
final _that = this;
switch (_that) {
case SearchIdle():
return idle(_that);case SearchRunning():
return running(_that);case SearchCompleted():
return completed(_that);case SearchCancelled():
return cancelled(_that);case SearchFailure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchIdle value)?  idle,TResult? Function( SearchRunning value)?  running,TResult? Function( SearchCompleted value)?  completed,TResult? Function( SearchCancelled value)?  cancelled,TResult? Function( SearchFailure value)?  failure,}){
final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that);case SearchRunning() when running != null:
return running(_that);case SearchCompleted() when completed != null:
return completed(_that);case SearchCancelled() when cancelled != null:
return cancelled(_that);case SearchFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SearchData data)?  idle,TResult Function( SearchData data)?  running,TResult Function( SearchData data)?  completed,TResult Function( SearchData data)?  cancelled,TResult Function( Failure failure,  SearchData data)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that.data);case SearchRunning() when running != null:
return running(_that.data);case SearchCompleted() when completed != null:
return completed(_that.data);case SearchCancelled() when cancelled != null:
return cancelled(_that.data);case SearchFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SearchData data)  idle,required TResult Function( SearchData data)  running,required TResult Function( SearchData data)  completed,required TResult Function( SearchData data)  cancelled,required TResult Function( Failure failure,  SearchData data)  failure,}) {final _that = this;
switch (_that) {
case SearchIdle():
return idle(_that.data);case SearchRunning():
return running(_that.data);case SearchCompleted():
return completed(_that.data);case SearchCancelled():
return cancelled(_that.data);case SearchFailure():
return failure(_that.failure,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SearchData data)?  idle,TResult? Function( SearchData data)?  running,TResult? Function( SearchData data)?  completed,TResult? Function( SearchData data)?  cancelled,TResult? Function( Failure failure,  SearchData data)?  failure,}) {final _that = this;
switch (_that) {
case SearchIdle() when idle != null:
return idle(_that.data);case SearchRunning() when running != null:
return running(_that.data);case SearchCompleted() when completed != null:
return completed(_that.data);case SearchCancelled() when cancelled != null:
return cancelled(_that.data);case SearchFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class SearchIdle implements SearchState {
  const SearchIdle(this.data);
  

@override final  SearchData data;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchIdleCopyWith<SearchIdle> get copyWith => _$SearchIdleCopyWithImpl<SearchIdle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchIdle&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'SearchState.idle(data: $data)';
}


}

/// @nodoc
abstract mixin class $SearchIdleCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchIdleCopyWith(SearchIdle value, $Res Function(SearchIdle) _then) = _$SearchIdleCopyWithImpl;
@override @useResult
$Res call({
 SearchData data
});


@override $SearchDataCopyWith<$Res> get data;

}
/// @nodoc
class _$SearchIdleCopyWithImpl<$Res>
    implements $SearchIdleCopyWith<$Res> {
  _$SearchIdleCopyWithImpl(this._self, this._then);

  final SearchIdle _self;
  final $Res Function(SearchIdle) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(SearchIdle(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SearchData,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchDataCopyWith<$Res> get data {
  
  return $SearchDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class SearchRunning implements SearchState {
  const SearchRunning(this.data);
  

@override final  SearchData data;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchRunningCopyWith<SearchRunning> get copyWith => _$SearchRunningCopyWithImpl<SearchRunning>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchRunning&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'SearchState.running(data: $data)';
}


}

/// @nodoc
abstract mixin class $SearchRunningCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchRunningCopyWith(SearchRunning value, $Res Function(SearchRunning) _then) = _$SearchRunningCopyWithImpl;
@override @useResult
$Res call({
 SearchData data
});


@override $SearchDataCopyWith<$Res> get data;

}
/// @nodoc
class _$SearchRunningCopyWithImpl<$Res>
    implements $SearchRunningCopyWith<$Res> {
  _$SearchRunningCopyWithImpl(this._self, this._then);

  final SearchRunning _self;
  final $Res Function(SearchRunning) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(SearchRunning(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SearchData,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchDataCopyWith<$Res> get data {
  
  return $SearchDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class SearchCompleted implements SearchState {
  const SearchCompleted(this.data);
  

@override final  SearchData data;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCompletedCopyWith<SearchCompleted> get copyWith => _$SearchCompletedCopyWithImpl<SearchCompleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCompleted&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'SearchState.completed(data: $data)';
}


}

/// @nodoc
abstract mixin class $SearchCompletedCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchCompletedCopyWith(SearchCompleted value, $Res Function(SearchCompleted) _then) = _$SearchCompletedCopyWithImpl;
@override @useResult
$Res call({
 SearchData data
});


@override $SearchDataCopyWith<$Res> get data;

}
/// @nodoc
class _$SearchCompletedCopyWithImpl<$Res>
    implements $SearchCompletedCopyWith<$Res> {
  _$SearchCompletedCopyWithImpl(this._self, this._then);

  final SearchCompleted _self;
  final $Res Function(SearchCompleted) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(SearchCompleted(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SearchData,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchDataCopyWith<$Res> get data {
  
  return $SearchDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class SearchCancelled implements SearchState {
  const SearchCancelled(this.data);
  

@override final  SearchData data;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCancelledCopyWith<SearchCancelled> get copyWith => _$SearchCancelledCopyWithImpl<SearchCancelled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCancelled&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'SearchState.cancelled(data: $data)';
}


}

/// @nodoc
abstract mixin class $SearchCancelledCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchCancelledCopyWith(SearchCancelled value, $Res Function(SearchCancelled) _then) = _$SearchCancelledCopyWithImpl;
@override @useResult
$Res call({
 SearchData data
});


@override $SearchDataCopyWith<$Res> get data;

}
/// @nodoc
class _$SearchCancelledCopyWithImpl<$Res>
    implements $SearchCancelledCopyWith<$Res> {
  _$SearchCancelledCopyWithImpl(this._self, this._then);

  final SearchCancelled _self;
  final $Res Function(SearchCancelled) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(SearchCancelled(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SearchData,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchDataCopyWith<$Res> get data {
  
  return $SearchDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class SearchFailure implements SearchState {
  const SearchFailure(this.failure, this.data);
  

 final  Failure failure;
@override final  SearchData data;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchFailureCopyWith<SearchFailure> get copyWith => _$SearchFailureCopyWithImpl<SearchFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchFailure&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,failure,data);

@override
String toString() {
  return 'SearchState.failure(failure: $failure, data: $data)';
}


}

/// @nodoc
abstract mixin class $SearchFailureCopyWith<$Res> implements $SearchStateCopyWith<$Res> {
  factory $SearchFailureCopyWith(SearchFailure value, $Res Function(SearchFailure) _then) = _$SearchFailureCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, SearchData data
});


@override $SearchDataCopyWith<$Res> get data;

}
/// @nodoc
class _$SearchFailureCopyWithImpl<$Res>
    implements $SearchFailureCopyWith<$Res> {
  _$SearchFailureCopyWithImpl(this._self, this._then);

  final SearchFailure _self;
  final $Res Function(SearchFailure) _then;

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? data = null,}) {
  return _then(SearchFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SearchData,
  ));
}

/// Create a copy of SearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchDataCopyWith<$Res> get data {
  
  return $SearchDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc
mixin _$CorpusData {

 int get days; int get limit; DateTime? get customSince; DateTime? get customUntil; List<CorpusHitEntity> get hits; SearchProgressEntity? get progress; String? get hydratingSlug; bool get isBatchHydrating; int get sitemapsScanned; Map<String, ArticleCardEntity> get hydratedCards;
/// Create a copy of CorpusData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusDataCopyWith<CorpusData> get copyWith => _$CorpusDataCopyWithImpl<CorpusData>(this as CorpusData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusData&&(identical(other.days, days) || other.days == days)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.customSince, customSince) || other.customSince == customSince)&&(identical(other.customUntil, customUntil) || other.customUntil == customUntil)&&const DeepCollectionEquality().equals(other.hits, hits)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.hydratingSlug, hydratingSlug) || other.hydratingSlug == hydratingSlug)&&(identical(other.isBatchHydrating, isBatchHydrating) || other.isBatchHydrating == isBatchHydrating)&&(identical(other.sitemapsScanned, sitemapsScanned) || other.sitemapsScanned == sitemapsScanned)&&const DeepCollectionEquality().equals(other.hydratedCards, hydratedCards));
}


@override
int get hashCode => Object.hash(runtimeType,days,limit,customSince,customUntil,const DeepCollectionEquality().hash(hits),progress,hydratingSlug,isBatchHydrating,sitemapsScanned,const DeepCollectionEquality().hash(hydratedCards));

@override
String toString() {
  return 'CorpusData(days: $days, limit: $limit, customSince: $customSince, customUntil: $customUntil, hits: $hits, progress: $progress, hydratingSlug: $hydratingSlug, isBatchHydrating: $isBatchHydrating, sitemapsScanned: $sitemapsScanned, hydratedCards: $hydratedCards)';
}


}

/// @nodoc
abstract mixin class $CorpusDataCopyWith<$Res>  {
  factory $CorpusDataCopyWith(CorpusData value, $Res Function(CorpusData) _then) = _$CorpusDataCopyWithImpl;
@useResult
$Res call({
 int days, int limit, DateTime? customSince, DateTime? customUntil, List<CorpusHitEntity> hits, SearchProgressEntity? progress, String? hydratingSlug, bool isBatchHydrating, int sitemapsScanned, Map<String, ArticleCardEntity> hydratedCards
});


$SearchProgressEntityCopyWith<$Res>? get progress;

}
/// @nodoc
class _$CorpusDataCopyWithImpl<$Res>
    implements $CorpusDataCopyWith<$Res> {
  _$CorpusDataCopyWithImpl(this._self, this._then);

  final CorpusData _self;
  final $Res Function(CorpusData) _then;

/// Create a copy of CorpusData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? days = null,Object? limit = null,Object? customSince = freezed,Object? customUntil = freezed,Object? hits = null,Object? progress = freezed,Object? hydratingSlug = freezed,Object? isBatchHydrating = null,Object? sitemapsScanned = null,Object? hydratedCards = null,}) {
  return _then(_self.copyWith(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,customSince: freezed == customSince ? _self.customSince : customSince // ignore: cast_nullable_to_non_nullable
as DateTime?,customUntil: freezed == customUntil ? _self.customUntil : customUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,hits: null == hits ? _self.hits : hits // ignore: cast_nullable_to_non_nullable
as List<CorpusHitEntity>,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as SearchProgressEntity?,hydratingSlug: freezed == hydratingSlug ? _self.hydratingSlug : hydratingSlug // ignore: cast_nullable_to_non_nullable
as String?,isBatchHydrating: null == isBatchHydrating ? _self.isBatchHydrating : isBatchHydrating // ignore: cast_nullable_to_non_nullable
as bool,sitemapsScanned: null == sitemapsScanned ? _self.sitemapsScanned : sitemapsScanned // ignore: cast_nullable_to_non_nullable
as int,hydratedCards: null == hydratedCards ? _self.hydratedCards : hydratedCards // ignore: cast_nullable_to_non_nullable
as Map<String, ArticleCardEntity>,
  ));
}
/// Create a copy of CorpusData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchProgressEntityCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $SearchProgressEntityCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [CorpusData].
extension CorpusDataPatterns on CorpusData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CorpusData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CorpusData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CorpusData value)  $default,){
final _that = this;
switch (_that) {
case _CorpusData():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CorpusData value)?  $default,){
final _that = this;
switch (_that) {
case _CorpusData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int days,  int limit,  DateTime? customSince,  DateTime? customUntil,  List<CorpusHitEntity> hits,  SearchProgressEntity? progress,  String? hydratingSlug,  bool isBatchHydrating,  int sitemapsScanned,  Map<String, ArticleCardEntity> hydratedCards)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CorpusData() when $default != null:
return $default(_that.days,_that.limit,_that.customSince,_that.customUntil,_that.hits,_that.progress,_that.hydratingSlug,_that.isBatchHydrating,_that.sitemapsScanned,_that.hydratedCards);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int days,  int limit,  DateTime? customSince,  DateTime? customUntil,  List<CorpusHitEntity> hits,  SearchProgressEntity? progress,  String? hydratingSlug,  bool isBatchHydrating,  int sitemapsScanned,  Map<String, ArticleCardEntity> hydratedCards)  $default,) {final _that = this;
switch (_that) {
case _CorpusData():
return $default(_that.days,_that.limit,_that.customSince,_that.customUntil,_that.hits,_that.progress,_that.hydratingSlug,_that.isBatchHydrating,_that.sitemapsScanned,_that.hydratedCards);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int days,  int limit,  DateTime? customSince,  DateTime? customUntil,  List<CorpusHitEntity> hits,  SearchProgressEntity? progress,  String? hydratingSlug,  bool isBatchHydrating,  int sitemapsScanned,  Map<String, ArticleCardEntity> hydratedCards)?  $default,) {final _that = this;
switch (_that) {
case _CorpusData() when $default != null:
return $default(_that.days,_that.limit,_that.customSince,_that.customUntil,_that.hits,_that.progress,_that.hydratingSlug,_that.isBatchHydrating,_that.sitemapsScanned,_that.hydratedCards);case _:
  return null;

}
}

}

/// @nodoc


class _CorpusData implements CorpusData {
  const _CorpusData({this.days = 7, this.limit = 40, this.customSince, this.customUntil, final  List<CorpusHitEntity> hits = const <CorpusHitEntity>[], this.progress, this.hydratingSlug, this.isBatchHydrating = false, this.sitemapsScanned = 0, final  Map<String, ArticleCardEntity> hydratedCards = const <String, ArticleCardEntity>{}}): _hits = hits,_hydratedCards = hydratedCards;
  

@override@JsonKey() final  int days;
@override@JsonKey() final  int limit;
@override final  DateTime? customSince;
@override final  DateTime? customUntil;
 final  List<CorpusHitEntity> _hits;
@override@JsonKey() List<CorpusHitEntity> get hits {
  if (_hits is EqualUnmodifiableListView) return _hits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hits);
}

@override final  SearchProgressEntity? progress;
@override final  String? hydratingSlug;
@override@JsonKey() final  bool isBatchHydrating;
@override@JsonKey() final  int sitemapsScanned;
 final  Map<String, ArticleCardEntity> _hydratedCards;
@override@JsonKey() Map<String, ArticleCardEntity> get hydratedCards {
  if (_hydratedCards is EqualUnmodifiableMapView) return _hydratedCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_hydratedCards);
}


/// Create a copy of CorpusData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CorpusDataCopyWith<_CorpusData> get copyWith => __$CorpusDataCopyWithImpl<_CorpusData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CorpusData&&(identical(other.days, days) || other.days == days)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.customSince, customSince) || other.customSince == customSince)&&(identical(other.customUntil, customUntil) || other.customUntil == customUntil)&&const DeepCollectionEquality().equals(other._hits, _hits)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.hydratingSlug, hydratingSlug) || other.hydratingSlug == hydratingSlug)&&(identical(other.isBatchHydrating, isBatchHydrating) || other.isBatchHydrating == isBatchHydrating)&&(identical(other.sitemapsScanned, sitemapsScanned) || other.sitemapsScanned == sitemapsScanned)&&const DeepCollectionEquality().equals(other._hydratedCards, _hydratedCards));
}


@override
int get hashCode => Object.hash(runtimeType,days,limit,customSince,customUntil,const DeepCollectionEquality().hash(_hits),progress,hydratingSlug,isBatchHydrating,sitemapsScanned,const DeepCollectionEquality().hash(_hydratedCards));

@override
String toString() {
  return 'CorpusData(days: $days, limit: $limit, customSince: $customSince, customUntil: $customUntil, hits: $hits, progress: $progress, hydratingSlug: $hydratingSlug, isBatchHydrating: $isBatchHydrating, sitemapsScanned: $sitemapsScanned, hydratedCards: $hydratedCards)';
}


}

/// @nodoc
abstract mixin class _$CorpusDataCopyWith<$Res> implements $CorpusDataCopyWith<$Res> {
  factory _$CorpusDataCopyWith(_CorpusData value, $Res Function(_CorpusData) _then) = __$CorpusDataCopyWithImpl;
@override @useResult
$Res call({
 int days, int limit, DateTime? customSince, DateTime? customUntil, List<CorpusHitEntity> hits, SearchProgressEntity? progress, String? hydratingSlug, bool isBatchHydrating, int sitemapsScanned, Map<String, ArticleCardEntity> hydratedCards
});


@override $SearchProgressEntityCopyWith<$Res>? get progress;

}
/// @nodoc
class __$CorpusDataCopyWithImpl<$Res>
    implements _$CorpusDataCopyWith<$Res> {
  __$CorpusDataCopyWithImpl(this._self, this._then);

  final _CorpusData _self;
  final $Res Function(_CorpusData) _then;

/// Create a copy of CorpusData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? days = null,Object? limit = null,Object? customSince = freezed,Object? customUntil = freezed,Object? hits = null,Object? progress = freezed,Object? hydratingSlug = freezed,Object? isBatchHydrating = null,Object? sitemapsScanned = null,Object? hydratedCards = null,}) {
  return _then(_CorpusData(
days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,customSince: freezed == customSince ? _self.customSince : customSince // ignore: cast_nullable_to_non_nullable
as DateTime?,customUntil: freezed == customUntil ? _self.customUntil : customUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,hits: null == hits ? _self._hits : hits // ignore: cast_nullable_to_non_nullable
as List<CorpusHitEntity>,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as SearchProgressEntity?,hydratingSlug: freezed == hydratingSlug ? _self.hydratingSlug : hydratingSlug // ignore: cast_nullable_to_non_nullable
as String?,isBatchHydrating: null == isBatchHydrating ? _self.isBatchHydrating : isBatchHydrating // ignore: cast_nullable_to_non_nullable
as bool,sitemapsScanned: null == sitemapsScanned ? _self.sitemapsScanned : sitemapsScanned // ignore: cast_nullable_to_non_nullable
as int,hydratedCards: null == hydratedCards ? _self._hydratedCards : hydratedCards // ignore: cast_nullable_to_non_nullable
as Map<String, ArticleCardEntity>,
  ));
}

/// Create a copy of CorpusData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SearchProgressEntityCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $SearchProgressEntityCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

/// @nodoc
mixin _$CorpusState {

 CorpusData get data;
/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusStateCopyWith<CorpusState> get copyWith => _$CorpusStateCopyWithImpl<CorpusState>(this as CorpusState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusState&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'CorpusState(data: $data)';
}


}

/// @nodoc
abstract mixin class $CorpusStateCopyWith<$Res>  {
  factory $CorpusStateCopyWith(CorpusState value, $Res Function(CorpusState) _then) = _$CorpusStateCopyWithImpl;
@useResult
$Res call({
 CorpusData data
});


$CorpusDataCopyWith<$Res> get data;

}
/// @nodoc
class _$CorpusStateCopyWithImpl<$Res>
    implements $CorpusStateCopyWith<$Res> {
  _$CorpusStateCopyWithImpl(this._self, this._then);

  final CorpusState _self;
  final $Res Function(CorpusState) _then;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CorpusData,
  ));
}
/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CorpusDataCopyWith<$Res> get data {
  
  return $CorpusDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [CorpusState].
extension CorpusStatePatterns on CorpusState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CorpusIdle value)?  idle,TResult Function( CorpusLoading value)?  loading,TResult Function( CorpusLoaded value)?  loaded,TResult Function( CorpusEmpty value)?  empty,TResult Function( CorpusFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CorpusIdle() when idle != null:
return idle(_that);case CorpusLoading() when loading != null:
return loading(_that);case CorpusLoaded() when loaded != null:
return loaded(_that);case CorpusEmpty() when empty != null:
return empty(_that);case CorpusFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CorpusIdle value)  idle,required TResult Function( CorpusLoading value)  loading,required TResult Function( CorpusLoaded value)  loaded,required TResult Function( CorpusEmpty value)  empty,required TResult Function( CorpusFailure value)  failure,}){
final _that = this;
switch (_that) {
case CorpusIdle():
return idle(_that);case CorpusLoading():
return loading(_that);case CorpusLoaded():
return loaded(_that);case CorpusEmpty():
return empty(_that);case CorpusFailure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CorpusIdle value)?  idle,TResult? Function( CorpusLoading value)?  loading,TResult? Function( CorpusLoaded value)?  loaded,TResult? Function( CorpusEmpty value)?  empty,TResult? Function( CorpusFailure value)?  failure,}){
final _that = this;
switch (_that) {
case CorpusIdle() when idle != null:
return idle(_that);case CorpusLoading() when loading != null:
return loading(_that);case CorpusLoaded() when loaded != null:
return loaded(_that);case CorpusEmpty() when empty != null:
return empty(_that);case CorpusFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CorpusData data)?  idle,TResult Function( CorpusData data)?  loading,TResult Function( CorpusData data)?  loaded,TResult Function( CorpusData data)?  empty,TResult Function( Failure failure,  CorpusData data)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CorpusIdle() when idle != null:
return idle(_that.data);case CorpusLoading() when loading != null:
return loading(_that.data);case CorpusLoaded() when loaded != null:
return loaded(_that.data);case CorpusEmpty() when empty != null:
return empty(_that.data);case CorpusFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CorpusData data)  idle,required TResult Function( CorpusData data)  loading,required TResult Function( CorpusData data)  loaded,required TResult Function( CorpusData data)  empty,required TResult Function( Failure failure,  CorpusData data)  failure,}) {final _that = this;
switch (_that) {
case CorpusIdle():
return idle(_that.data);case CorpusLoading():
return loading(_that.data);case CorpusLoaded():
return loaded(_that.data);case CorpusEmpty():
return empty(_that.data);case CorpusFailure():
return failure(_that.failure,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CorpusData data)?  idle,TResult? Function( CorpusData data)?  loading,TResult? Function( CorpusData data)?  loaded,TResult? Function( CorpusData data)?  empty,TResult? Function( Failure failure,  CorpusData data)?  failure,}) {final _that = this;
switch (_that) {
case CorpusIdle() when idle != null:
return idle(_that.data);case CorpusLoading() when loading != null:
return loading(_that.data);case CorpusLoaded() when loaded != null:
return loaded(_that.data);case CorpusEmpty() when empty != null:
return empty(_that.data);case CorpusFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class CorpusIdle implements CorpusState {
  const CorpusIdle(this.data);
  

@override final  CorpusData data;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusIdleCopyWith<CorpusIdle> get copyWith => _$CorpusIdleCopyWithImpl<CorpusIdle>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusIdle&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'CorpusState.idle(data: $data)';
}


}

/// @nodoc
abstract mixin class $CorpusIdleCopyWith<$Res> implements $CorpusStateCopyWith<$Res> {
  factory $CorpusIdleCopyWith(CorpusIdle value, $Res Function(CorpusIdle) _then) = _$CorpusIdleCopyWithImpl;
@override @useResult
$Res call({
 CorpusData data
});


@override $CorpusDataCopyWith<$Res> get data;

}
/// @nodoc
class _$CorpusIdleCopyWithImpl<$Res>
    implements $CorpusIdleCopyWith<$Res> {
  _$CorpusIdleCopyWithImpl(this._self, this._then);

  final CorpusIdle _self;
  final $Res Function(CorpusIdle) _then;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(CorpusIdle(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CorpusData,
  ));
}

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CorpusDataCopyWith<$Res> get data {
  
  return $CorpusDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class CorpusLoading implements CorpusState {
  const CorpusLoading(this.data);
  

@override final  CorpusData data;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusLoadingCopyWith<CorpusLoading> get copyWith => _$CorpusLoadingCopyWithImpl<CorpusLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusLoading&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'CorpusState.loading(data: $data)';
}


}

/// @nodoc
abstract mixin class $CorpusLoadingCopyWith<$Res> implements $CorpusStateCopyWith<$Res> {
  factory $CorpusLoadingCopyWith(CorpusLoading value, $Res Function(CorpusLoading) _then) = _$CorpusLoadingCopyWithImpl;
@override @useResult
$Res call({
 CorpusData data
});


@override $CorpusDataCopyWith<$Res> get data;

}
/// @nodoc
class _$CorpusLoadingCopyWithImpl<$Res>
    implements $CorpusLoadingCopyWith<$Res> {
  _$CorpusLoadingCopyWithImpl(this._self, this._then);

  final CorpusLoading _self;
  final $Res Function(CorpusLoading) _then;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(CorpusLoading(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CorpusData,
  ));
}

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CorpusDataCopyWith<$Res> get data {
  
  return $CorpusDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class CorpusLoaded implements CorpusState {
  const CorpusLoaded(this.data);
  

@override final  CorpusData data;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusLoadedCopyWith<CorpusLoaded> get copyWith => _$CorpusLoadedCopyWithImpl<CorpusLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusLoaded&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'CorpusState.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $CorpusLoadedCopyWith<$Res> implements $CorpusStateCopyWith<$Res> {
  factory $CorpusLoadedCopyWith(CorpusLoaded value, $Res Function(CorpusLoaded) _then) = _$CorpusLoadedCopyWithImpl;
@override @useResult
$Res call({
 CorpusData data
});


@override $CorpusDataCopyWith<$Res> get data;

}
/// @nodoc
class _$CorpusLoadedCopyWithImpl<$Res>
    implements $CorpusLoadedCopyWith<$Res> {
  _$CorpusLoadedCopyWithImpl(this._self, this._then);

  final CorpusLoaded _self;
  final $Res Function(CorpusLoaded) _then;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(CorpusLoaded(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CorpusData,
  ));
}

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CorpusDataCopyWith<$Res> get data {
  
  return $CorpusDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class CorpusEmpty implements CorpusState {
  const CorpusEmpty(this.data);
  

@override final  CorpusData data;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusEmptyCopyWith<CorpusEmpty> get copyWith => _$CorpusEmptyCopyWithImpl<CorpusEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusEmpty&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'CorpusState.empty(data: $data)';
}


}

/// @nodoc
abstract mixin class $CorpusEmptyCopyWith<$Res> implements $CorpusStateCopyWith<$Res> {
  factory $CorpusEmptyCopyWith(CorpusEmpty value, $Res Function(CorpusEmpty) _then) = _$CorpusEmptyCopyWithImpl;
@override @useResult
$Res call({
 CorpusData data
});


@override $CorpusDataCopyWith<$Res> get data;

}
/// @nodoc
class _$CorpusEmptyCopyWithImpl<$Res>
    implements $CorpusEmptyCopyWith<$Res> {
  _$CorpusEmptyCopyWithImpl(this._self, this._then);

  final CorpusEmpty _self;
  final $Res Function(CorpusEmpty) _then;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(CorpusEmpty(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CorpusData,
  ));
}

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CorpusDataCopyWith<$Res> get data {
  
  return $CorpusDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class CorpusFailure implements CorpusState {
  const CorpusFailure(this.failure, this.data);
  

 final  Failure failure;
@override final  CorpusData data;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusFailureCopyWith<CorpusFailure> get copyWith => _$CorpusFailureCopyWithImpl<CorpusFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusFailure&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,failure,data);

@override
String toString() {
  return 'CorpusState.failure(failure: $failure, data: $data)';
}


}

/// @nodoc
abstract mixin class $CorpusFailureCopyWith<$Res> implements $CorpusStateCopyWith<$Res> {
  factory $CorpusFailureCopyWith(CorpusFailure value, $Res Function(CorpusFailure) _then) = _$CorpusFailureCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, CorpusData data
});


@override $CorpusDataCopyWith<$Res> get data;

}
/// @nodoc
class _$CorpusFailureCopyWithImpl<$Res>
    implements $CorpusFailureCopyWith<$Res> {
  _$CorpusFailureCopyWithImpl(this._self, this._then);

  final CorpusFailure _self;
  final $Res Function(CorpusFailure) _then;

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? data = null,}) {
  return _then(CorpusFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CorpusData,
  ));
}

/// Create a copy of CorpusState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CorpusDataCopyWith<$Res> get data {
  
  return $CorpusDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
