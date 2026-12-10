// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LibraryData {

 LibraryTab get tab; List<FavoriteEntity> get favorites; List<OfflineArticleEntity> get offline; List<HistoryEntryEntity> get history; SortOrder get sortOrder; HistoryFilter get historyFilter; int get activeDownloads; StorageStats get storageStats; String? get busySlug;
/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<LibraryData> get copyWith => _$LibraryDataCopyWithImpl<LibraryData>(this as LibraryData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryData&&(identical(other.tab, tab) || other.tab == tab)&&const DeepCollectionEquality().equals(other.favorites, favorites)&&const DeepCollectionEquality().equals(other.offline, offline)&&const DeepCollectionEquality().equals(other.history, history)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.historyFilter, historyFilter) || other.historyFilter == historyFilter)&&(identical(other.activeDownloads, activeDownloads) || other.activeDownloads == activeDownloads)&&(identical(other.storageStats, storageStats) || other.storageStats == storageStats)&&(identical(other.busySlug, busySlug) || other.busySlug == busySlug));
}


@override
int get hashCode => Object.hash(runtimeType,tab,const DeepCollectionEquality().hash(favorites),const DeepCollectionEquality().hash(offline),const DeepCollectionEquality().hash(history),sortOrder,historyFilter,activeDownloads,storageStats,busySlug);

@override
String toString() {
  return 'LibraryData(tab: $tab, favorites: $favorites, offline: $offline, history: $history, sortOrder: $sortOrder, historyFilter: $historyFilter, activeDownloads: $activeDownloads, storageStats: $storageStats, busySlug: $busySlug)';
}


}

/// @nodoc
abstract mixin class $LibraryDataCopyWith<$Res>  {
  factory $LibraryDataCopyWith(LibraryData value, $Res Function(LibraryData) _then) = _$LibraryDataCopyWithImpl;
@useResult
$Res call({
 LibraryTab tab, List<FavoriteEntity> favorites, List<OfflineArticleEntity> offline, List<HistoryEntryEntity> history, SortOrder sortOrder, HistoryFilter historyFilter, int activeDownloads, StorageStats storageStats, String? busySlug
});




}
/// @nodoc
class _$LibraryDataCopyWithImpl<$Res>
    implements $LibraryDataCopyWith<$Res> {
  _$LibraryDataCopyWithImpl(this._self, this._then);

  final LibraryData _self;
  final $Res Function(LibraryData) _then;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tab = null,Object? favorites = null,Object? offline = null,Object? history = null,Object? sortOrder = null,Object? historyFilter = null,Object? activeDownloads = null,Object? storageStats = null,Object? busySlug = freezed,}) {
  return _then(_self.copyWith(
tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as LibraryTab,favorites: null == favorites ? _self.favorites : favorites // ignore: cast_nullable_to_non_nullable
as List<FavoriteEntity>,offline: null == offline ? _self.offline : offline // ignore: cast_nullable_to_non_nullable
as List<OfflineArticleEntity>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<HistoryEntryEntity>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as SortOrder,historyFilter: null == historyFilter ? _self.historyFilter : historyFilter // ignore: cast_nullable_to_non_nullable
as HistoryFilter,activeDownloads: null == activeDownloads ? _self.activeDownloads : activeDownloads // ignore: cast_nullable_to_non_nullable
as int,storageStats: null == storageStats ? _self.storageStats : storageStats // ignore: cast_nullable_to_non_nullable
as StorageStats,busySlug: freezed == busySlug ? _self.busySlug : busySlug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LibraryData].
extension LibraryDataPatterns on LibraryData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LibraryData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LibraryData value)  $default,){
final _that = this;
switch (_that) {
case _LibraryData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LibraryData value)?  $default,){
final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LibraryTab tab,  List<FavoriteEntity> favorites,  List<OfflineArticleEntity> offline,  List<HistoryEntryEntity> history,  SortOrder sortOrder,  HistoryFilter historyFilter,  int activeDownloads,  StorageStats storageStats,  String? busySlug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that.tab,_that.favorites,_that.offline,_that.history,_that.sortOrder,_that.historyFilter,_that.activeDownloads,_that.storageStats,_that.busySlug);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LibraryTab tab,  List<FavoriteEntity> favorites,  List<OfflineArticleEntity> offline,  List<HistoryEntryEntity> history,  SortOrder sortOrder,  HistoryFilter historyFilter,  int activeDownloads,  StorageStats storageStats,  String? busySlug)  $default,) {final _that = this;
switch (_that) {
case _LibraryData():
return $default(_that.tab,_that.favorites,_that.offline,_that.history,_that.sortOrder,_that.historyFilter,_that.activeDownloads,_that.storageStats,_that.busySlug);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LibraryTab tab,  List<FavoriteEntity> favorites,  List<OfflineArticleEntity> offline,  List<HistoryEntryEntity> history,  SortOrder sortOrder,  HistoryFilter historyFilter,  int activeDownloads,  StorageStats storageStats,  String? busySlug)?  $default,) {final _that = this;
switch (_that) {
case _LibraryData() when $default != null:
return $default(_that.tab,_that.favorites,_that.offline,_that.history,_that.sortOrder,_that.historyFilter,_that.activeDownloads,_that.storageStats,_that.busySlug);case _:
  return null;

}
}

}

/// @nodoc


class _LibraryData extends LibraryData {
  const _LibraryData({this.tab = LibraryTab.favorites, final  List<FavoriteEntity> favorites = const <FavoriteEntity>[], final  List<OfflineArticleEntity> offline = const <OfflineArticleEntity>[], final  List<HistoryEntryEntity> history = const <HistoryEntryEntity>[], this.sortOrder = SortOrder.recentlySaved, this.historyFilter = HistoryFilter.all, this.activeDownloads = 0, this.storageStats = const StorageStats(), this.busySlug}): _favorites = favorites,_offline = offline,_history = history,super._();
  

@override@JsonKey() final  LibraryTab tab;
 final  List<FavoriteEntity> _favorites;
@override@JsonKey() List<FavoriteEntity> get favorites {
  if (_favorites is EqualUnmodifiableListView) return _favorites;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_favorites);
}

 final  List<OfflineArticleEntity> _offline;
@override@JsonKey() List<OfflineArticleEntity> get offline {
  if (_offline is EqualUnmodifiableListView) return _offline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offline);
}

 final  List<HistoryEntryEntity> _history;
@override@JsonKey() List<HistoryEntryEntity> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override@JsonKey() final  SortOrder sortOrder;
@override@JsonKey() final  HistoryFilter historyFilter;
@override@JsonKey() final  int activeDownloads;
@override@JsonKey() final  StorageStats storageStats;
@override final  String? busySlug;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LibraryDataCopyWith<_LibraryData> get copyWith => __$LibraryDataCopyWithImpl<_LibraryData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LibraryData&&(identical(other.tab, tab) || other.tab == tab)&&const DeepCollectionEquality().equals(other._favorites, _favorites)&&const DeepCollectionEquality().equals(other._offline, _offline)&&const DeepCollectionEquality().equals(other._history, _history)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.historyFilter, historyFilter) || other.historyFilter == historyFilter)&&(identical(other.activeDownloads, activeDownloads) || other.activeDownloads == activeDownloads)&&(identical(other.storageStats, storageStats) || other.storageStats == storageStats)&&(identical(other.busySlug, busySlug) || other.busySlug == busySlug));
}


@override
int get hashCode => Object.hash(runtimeType,tab,const DeepCollectionEquality().hash(_favorites),const DeepCollectionEquality().hash(_offline),const DeepCollectionEquality().hash(_history),sortOrder,historyFilter,activeDownloads,storageStats,busySlug);

@override
String toString() {
  return 'LibraryData(tab: $tab, favorites: $favorites, offline: $offline, history: $history, sortOrder: $sortOrder, historyFilter: $historyFilter, activeDownloads: $activeDownloads, storageStats: $storageStats, busySlug: $busySlug)';
}


}

/// @nodoc
abstract mixin class _$LibraryDataCopyWith<$Res> implements $LibraryDataCopyWith<$Res> {
  factory _$LibraryDataCopyWith(_LibraryData value, $Res Function(_LibraryData) _then) = __$LibraryDataCopyWithImpl;
@override @useResult
$Res call({
 LibraryTab tab, List<FavoriteEntity> favorites, List<OfflineArticleEntity> offline, List<HistoryEntryEntity> history, SortOrder sortOrder, HistoryFilter historyFilter, int activeDownloads, StorageStats storageStats, String? busySlug
});




}
/// @nodoc
class __$LibraryDataCopyWithImpl<$Res>
    implements _$LibraryDataCopyWith<$Res> {
  __$LibraryDataCopyWithImpl(this._self, this._then);

  final _LibraryData _self;
  final $Res Function(_LibraryData) _then;

/// Create a copy of LibraryData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tab = null,Object? favorites = null,Object? offline = null,Object? history = null,Object? sortOrder = null,Object? historyFilter = null,Object? activeDownloads = null,Object? storageStats = null,Object? busySlug = freezed,}) {
  return _then(_LibraryData(
tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as LibraryTab,favorites: null == favorites ? _self._favorites : favorites // ignore: cast_nullable_to_non_nullable
as List<FavoriteEntity>,offline: null == offline ? _self._offline : offline // ignore: cast_nullable_to_non_nullable
as List<OfflineArticleEntity>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<HistoryEntryEntity>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as SortOrder,historyFilter: null == historyFilter ? _self.historyFilter : historyFilter // ignore: cast_nullable_to_non_nullable
as HistoryFilter,activeDownloads: null == activeDownloads ? _self.activeDownloads : activeDownloads // ignore: cast_nullable_to_non_nullable
as int,storageStats: null == storageStats ? _self.storageStats : storageStats // ignore: cast_nullable_to_non_nullable
as StorageStats,busySlug: freezed == busySlug ? _self.busySlug : busySlug // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$LibraryState {

 LibraryData get data;
/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryStateCopyWith<LibraryState> get copyWith => _$LibraryStateCopyWithImpl<LibraryState>(this as LibraryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryState&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'LibraryState(data: $data)';
}


}

/// @nodoc
abstract mixin class $LibraryStateCopyWith<$Res>  {
  factory $LibraryStateCopyWith(LibraryState value, $Res Function(LibraryState) _then) = _$LibraryStateCopyWithImpl;
@useResult
$Res call({
 LibraryData data
});


$LibraryDataCopyWith<$Res> get data;

}
/// @nodoc
class _$LibraryStateCopyWithImpl<$Res>
    implements $LibraryStateCopyWith<$Res> {
  _$LibraryStateCopyWithImpl(this._self, this._then);

  final LibraryState _self;
  final $Res Function(LibraryState) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LibraryData,
  ));
}
/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<$Res> get data {
  
  return $LibraryDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [LibraryState].
extension LibraryStatePatterns on LibraryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LibraryInitial value)?  initial,TResult Function( LibraryLoading value)?  loading,TResult Function( LibraryLoaded value)?  loaded,TResult Function( LibraryEmpty value)?  empty,TResult Function( LibraryFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LibraryInitial() when initial != null:
return initial(_that);case LibraryLoading() when loading != null:
return loading(_that);case LibraryLoaded() when loaded != null:
return loaded(_that);case LibraryEmpty() when empty != null:
return empty(_that);case LibraryFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LibraryInitial value)  initial,required TResult Function( LibraryLoading value)  loading,required TResult Function( LibraryLoaded value)  loaded,required TResult Function( LibraryEmpty value)  empty,required TResult Function( LibraryFailure value)  failure,}){
final _that = this;
switch (_that) {
case LibraryInitial():
return initial(_that);case LibraryLoading():
return loading(_that);case LibraryLoaded():
return loaded(_that);case LibraryEmpty():
return empty(_that);case LibraryFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LibraryInitial value)?  initial,TResult? Function( LibraryLoading value)?  loading,TResult? Function( LibraryLoaded value)?  loaded,TResult? Function( LibraryEmpty value)?  empty,TResult? Function( LibraryFailure value)?  failure,}){
final _that = this;
switch (_that) {
case LibraryInitial() when initial != null:
return initial(_that);case LibraryLoading() when loading != null:
return loading(_that);case LibraryLoaded() when loaded != null:
return loaded(_that);case LibraryEmpty() when empty != null:
return empty(_that);case LibraryFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LibraryData data)?  initial,TResult Function( LibraryData data)?  loading,TResult Function( LibraryData data)?  loaded,TResult Function( LibraryData data)?  empty,TResult Function( Failure failure,  LibraryData data)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LibraryInitial() when initial != null:
return initial(_that.data);case LibraryLoading() when loading != null:
return loading(_that.data);case LibraryLoaded() when loaded != null:
return loaded(_that.data);case LibraryEmpty() when empty != null:
return empty(_that.data);case LibraryFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LibraryData data)  initial,required TResult Function( LibraryData data)  loading,required TResult Function( LibraryData data)  loaded,required TResult Function( LibraryData data)  empty,required TResult Function( Failure failure,  LibraryData data)  failure,}) {final _that = this;
switch (_that) {
case LibraryInitial():
return initial(_that.data);case LibraryLoading():
return loading(_that.data);case LibraryLoaded():
return loaded(_that.data);case LibraryEmpty():
return empty(_that.data);case LibraryFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LibraryData data)?  initial,TResult? Function( LibraryData data)?  loading,TResult? Function( LibraryData data)?  loaded,TResult? Function( LibraryData data)?  empty,TResult? Function( Failure failure,  LibraryData data)?  failure,}) {final _that = this;
switch (_that) {
case LibraryInitial() when initial != null:
return initial(_that.data);case LibraryLoading() when loading != null:
return loading(_that.data);case LibraryLoaded() when loaded != null:
return loaded(_that.data);case LibraryEmpty() when empty != null:
return empty(_that.data);case LibraryFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class LibraryInitial implements LibraryState {
  const LibraryInitial(this.data);
  

@override final  LibraryData data;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryInitialCopyWith<LibraryInitial> get copyWith => _$LibraryInitialCopyWithImpl<LibraryInitial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryInitial&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'LibraryState.initial(data: $data)';
}


}

/// @nodoc
abstract mixin class $LibraryInitialCopyWith<$Res> implements $LibraryStateCopyWith<$Res> {
  factory $LibraryInitialCopyWith(LibraryInitial value, $Res Function(LibraryInitial) _then) = _$LibraryInitialCopyWithImpl;
@override @useResult
$Res call({
 LibraryData data
});


@override $LibraryDataCopyWith<$Res> get data;

}
/// @nodoc
class _$LibraryInitialCopyWithImpl<$Res>
    implements $LibraryInitialCopyWith<$Res> {
  _$LibraryInitialCopyWithImpl(this._self, this._then);

  final LibraryInitial _self;
  final $Res Function(LibraryInitial) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(LibraryInitial(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LibraryData,
  ));
}

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<$Res> get data {
  
  return $LibraryDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class LibraryLoading implements LibraryState {
  const LibraryLoading(this.data);
  

@override final  LibraryData data;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryLoadingCopyWith<LibraryLoading> get copyWith => _$LibraryLoadingCopyWithImpl<LibraryLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryLoading&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'LibraryState.loading(data: $data)';
}


}

/// @nodoc
abstract mixin class $LibraryLoadingCopyWith<$Res> implements $LibraryStateCopyWith<$Res> {
  factory $LibraryLoadingCopyWith(LibraryLoading value, $Res Function(LibraryLoading) _then) = _$LibraryLoadingCopyWithImpl;
@override @useResult
$Res call({
 LibraryData data
});


@override $LibraryDataCopyWith<$Res> get data;

}
/// @nodoc
class _$LibraryLoadingCopyWithImpl<$Res>
    implements $LibraryLoadingCopyWith<$Res> {
  _$LibraryLoadingCopyWithImpl(this._self, this._then);

  final LibraryLoading _self;
  final $Res Function(LibraryLoading) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(LibraryLoading(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LibraryData,
  ));
}

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<$Res> get data {
  
  return $LibraryDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class LibraryLoaded implements LibraryState {
  const LibraryLoaded(this.data);
  

@override final  LibraryData data;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryLoadedCopyWith<LibraryLoaded> get copyWith => _$LibraryLoadedCopyWithImpl<LibraryLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryLoaded&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'LibraryState.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $LibraryLoadedCopyWith<$Res> implements $LibraryStateCopyWith<$Res> {
  factory $LibraryLoadedCopyWith(LibraryLoaded value, $Res Function(LibraryLoaded) _then) = _$LibraryLoadedCopyWithImpl;
@override @useResult
$Res call({
 LibraryData data
});


@override $LibraryDataCopyWith<$Res> get data;

}
/// @nodoc
class _$LibraryLoadedCopyWithImpl<$Res>
    implements $LibraryLoadedCopyWith<$Res> {
  _$LibraryLoadedCopyWithImpl(this._self, this._then);

  final LibraryLoaded _self;
  final $Res Function(LibraryLoaded) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(LibraryLoaded(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LibraryData,
  ));
}

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<$Res> get data {
  
  return $LibraryDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class LibraryEmpty implements LibraryState {
  const LibraryEmpty(this.data);
  

@override final  LibraryData data;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryEmptyCopyWith<LibraryEmpty> get copyWith => _$LibraryEmptyCopyWithImpl<LibraryEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryEmpty&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'LibraryState.empty(data: $data)';
}


}

/// @nodoc
abstract mixin class $LibraryEmptyCopyWith<$Res> implements $LibraryStateCopyWith<$Res> {
  factory $LibraryEmptyCopyWith(LibraryEmpty value, $Res Function(LibraryEmpty) _then) = _$LibraryEmptyCopyWithImpl;
@override @useResult
$Res call({
 LibraryData data
});


@override $LibraryDataCopyWith<$Res> get data;

}
/// @nodoc
class _$LibraryEmptyCopyWithImpl<$Res>
    implements $LibraryEmptyCopyWith<$Res> {
  _$LibraryEmptyCopyWithImpl(this._self, this._then);

  final LibraryEmpty _self;
  final $Res Function(LibraryEmpty) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(LibraryEmpty(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LibraryData,
  ));
}

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<$Res> get data {
  
  return $LibraryDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class LibraryFailure implements LibraryState {
  const LibraryFailure(this.failure, this.data);
  

 final  Failure failure;
@override final  LibraryData data;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LibraryFailureCopyWith<LibraryFailure> get copyWith => _$LibraryFailureCopyWithImpl<LibraryFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LibraryFailure&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,failure,data);

@override
String toString() {
  return 'LibraryState.failure(failure: $failure, data: $data)';
}


}

/// @nodoc
abstract mixin class $LibraryFailureCopyWith<$Res> implements $LibraryStateCopyWith<$Res> {
  factory $LibraryFailureCopyWith(LibraryFailure value, $Res Function(LibraryFailure) _then) = _$LibraryFailureCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, LibraryData data
});


@override $LibraryDataCopyWith<$Res> get data;

}
/// @nodoc
class _$LibraryFailureCopyWithImpl<$Res>
    implements $LibraryFailureCopyWith<$Res> {
  _$LibraryFailureCopyWithImpl(this._self, this._then);

  final LibraryFailure _self;
  final $Res Function(LibraryFailure) _then;

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? data = null,}) {
  return _then(LibraryFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as LibraryData,
  ));
}

/// Create a copy of LibraryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LibraryDataCopyWith<$Res> get data {
  
  return $LibraryDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc
mixin _$MirrorData {

 List<MirrorHealthEntity> get health; String? get preferredId; bool get autoFallback; bool get testingAll; String? get testingId;
/// Create a copy of MirrorData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorDataCopyWith<MirrorData> get copyWith => _$MirrorDataCopyWithImpl<MirrorData>(this as MirrorData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorData&&const DeepCollectionEquality().equals(other.health, health)&&(identical(other.preferredId, preferredId) || other.preferredId == preferredId)&&(identical(other.autoFallback, autoFallback) || other.autoFallback == autoFallback)&&(identical(other.testingAll, testingAll) || other.testingAll == testingAll)&&(identical(other.testingId, testingId) || other.testingId == testingId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(health),preferredId,autoFallback,testingAll,testingId);

@override
String toString() {
  return 'MirrorData(health: $health, preferredId: $preferredId, autoFallback: $autoFallback, testingAll: $testingAll, testingId: $testingId)';
}


}

/// @nodoc
abstract mixin class $MirrorDataCopyWith<$Res>  {
  factory $MirrorDataCopyWith(MirrorData value, $Res Function(MirrorData) _then) = _$MirrorDataCopyWithImpl;
@useResult
$Res call({
 List<MirrorHealthEntity> health, String? preferredId, bool autoFallback, bool testingAll, String? testingId
});




}
/// @nodoc
class _$MirrorDataCopyWithImpl<$Res>
    implements $MirrorDataCopyWith<$Res> {
  _$MirrorDataCopyWithImpl(this._self, this._then);

  final MirrorData _self;
  final $Res Function(MirrorData) _then;

/// Create a copy of MirrorData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? health = null,Object? preferredId = freezed,Object? autoFallback = null,Object? testingAll = null,Object? testingId = freezed,}) {
  return _then(_self.copyWith(
health: null == health ? _self.health : health // ignore: cast_nullable_to_non_nullable
as List<MirrorHealthEntity>,preferredId: freezed == preferredId ? _self.preferredId : preferredId // ignore: cast_nullable_to_non_nullable
as String?,autoFallback: null == autoFallback ? _self.autoFallback : autoFallback // ignore: cast_nullable_to_non_nullable
as bool,testingAll: null == testingAll ? _self.testingAll : testingAll // ignore: cast_nullable_to_non_nullable
as bool,testingId: freezed == testingId ? _self.testingId : testingId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MirrorData].
extension MirrorDataPatterns on MirrorData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MirrorData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MirrorData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MirrorData value)  $default,){
final _that = this;
switch (_that) {
case _MirrorData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MirrorData value)?  $default,){
final _that = this;
switch (_that) {
case _MirrorData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MirrorHealthEntity> health,  String? preferredId,  bool autoFallback,  bool testingAll,  String? testingId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MirrorData() when $default != null:
return $default(_that.health,_that.preferredId,_that.autoFallback,_that.testingAll,_that.testingId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MirrorHealthEntity> health,  String? preferredId,  bool autoFallback,  bool testingAll,  String? testingId)  $default,) {final _that = this;
switch (_that) {
case _MirrorData():
return $default(_that.health,_that.preferredId,_that.autoFallback,_that.testingAll,_that.testingId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MirrorHealthEntity> health,  String? preferredId,  bool autoFallback,  bool testingAll,  String? testingId)?  $default,) {final _that = this;
switch (_that) {
case _MirrorData() when $default != null:
return $default(_that.health,_that.preferredId,_that.autoFallback,_that.testingAll,_that.testingId);case _:
  return null;

}
}

}

/// @nodoc


class _MirrorData extends MirrorData {
  const _MirrorData({final  List<MirrorHealthEntity> health = const <MirrorHealthEntity>[], this.preferredId, this.autoFallback = true, this.testingAll = false, this.testingId}): _health = health,super._();
  

 final  List<MirrorHealthEntity> _health;
@override@JsonKey() List<MirrorHealthEntity> get health {
  if (_health is EqualUnmodifiableListView) return _health;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_health);
}

@override final  String? preferredId;
@override@JsonKey() final  bool autoFallback;
@override@JsonKey() final  bool testingAll;
@override final  String? testingId;

/// Create a copy of MirrorData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MirrorDataCopyWith<_MirrorData> get copyWith => __$MirrorDataCopyWithImpl<_MirrorData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MirrorData&&const DeepCollectionEquality().equals(other._health, _health)&&(identical(other.preferredId, preferredId) || other.preferredId == preferredId)&&(identical(other.autoFallback, autoFallback) || other.autoFallback == autoFallback)&&(identical(other.testingAll, testingAll) || other.testingAll == testingAll)&&(identical(other.testingId, testingId) || other.testingId == testingId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_health),preferredId,autoFallback,testingAll,testingId);

@override
String toString() {
  return 'MirrorData(health: $health, preferredId: $preferredId, autoFallback: $autoFallback, testingAll: $testingAll, testingId: $testingId)';
}


}

/// @nodoc
abstract mixin class _$MirrorDataCopyWith<$Res> implements $MirrorDataCopyWith<$Res> {
  factory _$MirrorDataCopyWith(_MirrorData value, $Res Function(_MirrorData) _then) = __$MirrorDataCopyWithImpl;
@override @useResult
$Res call({
 List<MirrorHealthEntity> health, String? preferredId, bool autoFallback, bool testingAll, String? testingId
});




}
/// @nodoc
class __$MirrorDataCopyWithImpl<$Res>
    implements _$MirrorDataCopyWith<$Res> {
  __$MirrorDataCopyWithImpl(this._self, this._then);

  final _MirrorData _self;
  final $Res Function(_MirrorData) _then;

/// Create a copy of MirrorData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? health = null,Object? preferredId = freezed,Object? autoFallback = null,Object? testingAll = null,Object? testingId = freezed,}) {
  return _then(_MirrorData(
health: null == health ? _self._health : health // ignore: cast_nullable_to_non_nullable
as List<MirrorHealthEntity>,preferredId: freezed == preferredId ? _self.preferredId : preferredId // ignore: cast_nullable_to_non_nullable
as String?,autoFallback: null == autoFallback ? _self.autoFallback : autoFallback // ignore: cast_nullable_to_non_nullable
as bool,testingAll: null == testingAll ? _self.testingAll : testingAll // ignore: cast_nullable_to_non_nullable
as bool,testingId: freezed == testingId ? _self.testingId : testingId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$MirrorState {

 MirrorData get data;
/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorStateCopyWith<MirrorState> get copyWith => _$MirrorStateCopyWithImpl<MirrorState>(this as MirrorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorState&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'MirrorState(data: $data)';
}


}

/// @nodoc
abstract mixin class $MirrorStateCopyWith<$Res>  {
  factory $MirrorStateCopyWith(MirrorState value, $Res Function(MirrorState) _then) = _$MirrorStateCopyWithImpl;
@useResult
$Res call({
 MirrorData data
});


$MirrorDataCopyWith<$Res> get data;

}
/// @nodoc
class _$MirrorStateCopyWithImpl<$Res>
    implements $MirrorStateCopyWith<$Res> {
  _$MirrorStateCopyWithImpl(this._self, this._then);

  final MirrorState _self;
  final $Res Function(MirrorState) _then;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MirrorData,
  ));
}
/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MirrorDataCopyWith<$Res> get data {
  
  return $MirrorDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [MirrorState].
extension MirrorStatePatterns on MirrorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MirrorInitial value)?  initial,TResult Function( MirrorLoading value)?  loading,TResult Function( MirrorReady value)?  ready,TResult Function( MirrorFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MirrorInitial() when initial != null:
return initial(_that);case MirrorLoading() when loading != null:
return loading(_that);case MirrorReady() when ready != null:
return ready(_that);case MirrorFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MirrorInitial value)  initial,required TResult Function( MirrorLoading value)  loading,required TResult Function( MirrorReady value)  ready,required TResult Function( MirrorFailure value)  failure,}){
final _that = this;
switch (_that) {
case MirrorInitial():
return initial(_that);case MirrorLoading():
return loading(_that);case MirrorReady():
return ready(_that);case MirrorFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MirrorInitial value)?  initial,TResult? Function( MirrorLoading value)?  loading,TResult? Function( MirrorReady value)?  ready,TResult? Function( MirrorFailure value)?  failure,}){
final _that = this;
switch (_that) {
case MirrorInitial() when initial != null:
return initial(_that);case MirrorLoading() when loading != null:
return loading(_that);case MirrorReady() when ready != null:
return ready(_that);case MirrorFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( MirrorData data)?  initial,TResult Function( MirrorData data)?  loading,TResult Function( MirrorData data)?  ready,TResult Function( Failure failure,  MirrorData data)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MirrorInitial() when initial != null:
return initial(_that.data);case MirrorLoading() when loading != null:
return loading(_that.data);case MirrorReady() when ready != null:
return ready(_that.data);case MirrorFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( MirrorData data)  initial,required TResult Function( MirrorData data)  loading,required TResult Function( MirrorData data)  ready,required TResult Function( Failure failure,  MirrorData data)  failure,}) {final _that = this;
switch (_that) {
case MirrorInitial():
return initial(_that.data);case MirrorLoading():
return loading(_that.data);case MirrorReady():
return ready(_that.data);case MirrorFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( MirrorData data)?  initial,TResult? Function( MirrorData data)?  loading,TResult? Function( MirrorData data)?  ready,TResult? Function( Failure failure,  MirrorData data)?  failure,}) {final _that = this;
switch (_that) {
case MirrorInitial() when initial != null:
return initial(_that.data);case MirrorLoading() when loading != null:
return loading(_that.data);case MirrorReady() when ready != null:
return ready(_that.data);case MirrorFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class MirrorInitial implements MirrorState {
  const MirrorInitial(this.data);
  

@override final  MirrorData data;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorInitialCopyWith<MirrorInitial> get copyWith => _$MirrorInitialCopyWithImpl<MirrorInitial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorInitial&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'MirrorState.initial(data: $data)';
}


}

/// @nodoc
abstract mixin class $MirrorInitialCopyWith<$Res> implements $MirrorStateCopyWith<$Res> {
  factory $MirrorInitialCopyWith(MirrorInitial value, $Res Function(MirrorInitial) _then) = _$MirrorInitialCopyWithImpl;
@override @useResult
$Res call({
 MirrorData data
});


@override $MirrorDataCopyWith<$Res> get data;

}
/// @nodoc
class _$MirrorInitialCopyWithImpl<$Res>
    implements $MirrorInitialCopyWith<$Res> {
  _$MirrorInitialCopyWithImpl(this._self, this._then);

  final MirrorInitial _self;
  final $Res Function(MirrorInitial) _then;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(MirrorInitial(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MirrorData,
  ));
}

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MirrorDataCopyWith<$Res> get data {
  
  return $MirrorDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class MirrorLoading implements MirrorState {
  const MirrorLoading(this.data);
  

@override final  MirrorData data;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorLoadingCopyWith<MirrorLoading> get copyWith => _$MirrorLoadingCopyWithImpl<MirrorLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorLoading&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'MirrorState.loading(data: $data)';
}


}

/// @nodoc
abstract mixin class $MirrorLoadingCopyWith<$Res> implements $MirrorStateCopyWith<$Res> {
  factory $MirrorLoadingCopyWith(MirrorLoading value, $Res Function(MirrorLoading) _then) = _$MirrorLoadingCopyWithImpl;
@override @useResult
$Res call({
 MirrorData data
});


@override $MirrorDataCopyWith<$Res> get data;

}
/// @nodoc
class _$MirrorLoadingCopyWithImpl<$Res>
    implements $MirrorLoadingCopyWith<$Res> {
  _$MirrorLoadingCopyWithImpl(this._self, this._then);

  final MirrorLoading _self;
  final $Res Function(MirrorLoading) _then;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(MirrorLoading(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MirrorData,
  ));
}

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MirrorDataCopyWith<$Res> get data {
  
  return $MirrorDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class MirrorReady implements MirrorState {
  const MirrorReady(this.data);
  

@override final  MirrorData data;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorReadyCopyWith<MirrorReady> get copyWith => _$MirrorReadyCopyWithImpl<MirrorReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorReady&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'MirrorState.ready(data: $data)';
}


}

/// @nodoc
abstract mixin class $MirrorReadyCopyWith<$Res> implements $MirrorStateCopyWith<$Res> {
  factory $MirrorReadyCopyWith(MirrorReady value, $Res Function(MirrorReady) _then) = _$MirrorReadyCopyWithImpl;
@override @useResult
$Res call({
 MirrorData data
});


@override $MirrorDataCopyWith<$Res> get data;

}
/// @nodoc
class _$MirrorReadyCopyWithImpl<$Res>
    implements $MirrorReadyCopyWith<$Res> {
  _$MirrorReadyCopyWithImpl(this._self, this._then);

  final MirrorReady _self;
  final $Res Function(MirrorReady) _then;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(MirrorReady(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MirrorData,
  ));
}

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MirrorDataCopyWith<$Res> get data {
  
  return $MirrorDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class MirrorFailure implements MirrorState {
  const MirrorFailure(this.failure, this.data);
  

 final  Failure failure;
@override final  MirrorData data;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorFailureCopyWith<MirrorFailure> get copyWith => _$MirrorFailureCopyWithImpl<MirrorFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorFailure&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,failure,data);

@override
String toString() {
  return 'MirrorState.failure(failure: $failure, data: $data)';
}


}

/// @nodoc
abstract mixin class $MirrorFailureCopyWith<$Res> implements $MirrorStateCopyWith<$Res> {
  factory $MirrorFailureCopyWith(MirrorFailure value, $Res Function(MirrorFailure) _then) = _$MirrorFailureCopyWithImpl;
@override @useResult
$Res call({
 Failure failure, MirrorData data
});


@override $MirrorDataCopyWith<$Res> get data;

}
/// @nodoc
class _$MirrorFailureCopyWithImpl<$Res>
    implements $MirrorFailureCopyWith<$Res> {
  _$MirrorFailureCopyWithImpl(this._self, this._then);

  final MirrorFailure _self;
  final $Res Function(MirrorFailure) _then;

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? data = null,}) {
  return _then(MirrorFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as MirrorData,
  ));
}

/// Create a copy of MirrorState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MirrorDataCopyWith<$Res> get data {
  
  return $MirrorDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
