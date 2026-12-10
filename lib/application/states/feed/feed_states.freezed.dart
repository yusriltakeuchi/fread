// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedData {

 FeedFilter get filter; List<ArticleCardEntity> get cards; int get page; bool get hasNext; int? get unlockedCount; DateTime? get fetchedAt; bool get isStale; bool get isLoadingMore; bool get usingCache; bool get isFeedEmpty; String? get backendError; Map<FeedFilter, int> get filterCounts;
/// Create a copy of FeedData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedDataCopyWith<FeedData> get copyWith => _$FeedDataCopyWithImpl<FeedData>(this as FeedData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedData&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.unlockedCount, unlockedCount) || other.unlockedCount == unlockedCount)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.isStale, isStale) || other.isStale == isStale)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.usingCache, usingCache) || other.usingCache == usingCache)&&(identical(other.isFeedEmpty, isFeedEmpty) || other.isFeedEmpty == isFeedEmpty)&&(identical(other.backendError, backendError) || other.backendError == backendError)&&const DeepCollectionEquality().equals(other.filterCounts, filterCounts));
}


@override
int get hashCode => Object.hash(runtimeType,filter,const DeepCollectionEquality().hash(cards),page,hasNext,unlockedCount,fetchedAt,isStale,isLoadingMore,usingCache,isFeedEmpty,backendError,const DeepCollectionEquality().hash(filterCounts));

@override
String toString() {
  return 'FeedData(filter: $filter, cards: $cards, page: $page, hasNext: $hasNext, unlockedCount: $unlockedCount, fetchedAt: $fetchedAt, isStale: $isStale, isLoadingMore: $isLoadingMore, usingCache: $usingCache, isFeedEmpty: $isFeedEmpty, backendError: $backendError, filterCounts: $filterCounts)';
}


}

/// @nodoc
abstract mixin class $FeedDataCopyWith<$Res>  {
  factory $FeedDataCopyWith(FeedData value, $Res Function(FeedData) _then) = _$FeedDataCopyWithImpl;
@useResult
$Res call({
 FeedFilter filter, List<ArticleCardEntity> cards, int page, bool hasNext, int? unlockedCount, DateTime? fetchedAt, bool isStale, bool isLoadingMore, bool usingCache, bool isFeedEmpty, String? backendError, Map<FeedFilter, int> filterCounts
});




}
/// @nodoc
class _$FeedDataCopyWithImpl<$Res>
    implements $FeedDataCopyWith<$Res> {
  _$FeedDataCopyWithImpl(this._self, this._then);

  final FeedData _self;
  final $Res Function(FeedData) _then;

/// Create a copy of FeedData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? cards = null,Object? page = null,Object? hasNext = null,Object? unlockedCount = freezed,Object? fetchedAt = freezed,Object? isStale = null,Object? isLoadingMore = null,Object? usingCache = null,Object? isFeedEmpty = null,Object? backendError = freezed,Object? filterCounts = null,}) {
  return _then(_self.copyWith(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as FeedFilter,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,unlockedCount: freezed == unlockedCount ? _self.unlockedCount : unlockedCount // ignore: cast_nullable_to_non_nullable
as int?,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isStale: null == isStale ? _self.isStale : isStale // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,usingCache: null == usingCache ? _self.usingCache : usingCache // ignore: cast_nullable_to_non_nullable
as bool,isFeedEmpty: null == isFeedEmpty ? _self.isFeedEmpty : isFeedEmpty // ignore: cast_nullable_to_non_nullable
as bool,backendError: freezed == backendError ? _self.backendError : backendError // ignore: cast_nullable_to_non_nullable
as String?,filterCounts: null == filterCounts ? _self.filterCounts : filterCounts // ignore: cast_nullable_to_non_nullable
as Map<FeedFilter, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedData].
extension FeedDataPatterns on FeedData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedData value)  $default,){
final _that = this;
switch (_that) {
case _FeedData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedData value)?  $default,){
final _that = this;
switch (_that) {
case _FeedData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FeedFilter filter,  List<ArticleCardEntity> cards,  int page,  bool hasNext,  int? unlockedCount,  DateTime? fetchedAt,  bool isStale,  bool isLoadingMore,  bool usingCache,  bool isFeedEmpty,  String? backendError,  Map<FeedFilter, int> filterCounts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedData() when $default != null:
return $default(_that.filter,_that.cards,_that.page,_that.hasNext,_that.unlockedCount,_that.fetchedAt,_that.isStale,_that.isLoadingMore,_that.usingCache,_that.isFeedEmpty,_that.backendError,_that.filterCounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FeedFilter filter,  List<ArticleCardEntity> cards,  int page,  bool hasNext,  int? unlockedCount,  DateTime? fetchedAt,  bool isStale,  bool isLoadingMore,  bool usingCache,  bool isFeedEmpty,  String? backendError,  Map<FeedFilter, int> filterCounts)  $default,) {final _that = this;
switch (_that) {
case _FeedData():
return $default(_that.filter,_that.cards,_that.page,_that.hasNext,_that.unlockedCount,_that.fetchedAt,_that.isStale,_that.isLoadingMore,_that.usingCache,_that.isFeedEmpty,_that.backendError,_that.filterCounts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FeedFilter filter,  List<ArticleCardEntity> cards,  int page,  bool hasNext,  int? unlockedCount,  DateTime? fetchedAt,  bool isStale,  bool isLoadingMore,  bool usingCache,  bool isFeedEmpty,  String? backendError,  Map<FeedFilter, int> filterCounts)?  $default,) {final _that = this;
switch (_that) {
case _FeedData() when $default != null:
return $default(_that.filter,_that.cards,_that.page,_that.hasNext,_that.unlockedCount,_that.fetchedAt,_that.isStale,_that.isLoadingMore,_that.usingCache,_that.isFeedEmpty,_that.backendError,_that.filterCounts);case _:
  return null;

}
}

}

/// @nodoc


class _FeedData implements FeedData {
  const _FeedData({this.filter = FeedFilter.latest, final  List<ArticleCardEntity> cards = const <ArticleCardEntity>[], this.page = 1, this.hasNext = false, this.unlockedCount, this.fetchedAt, this.isStale = false, this.isLoadingMore = false, this.usingCache = false, this.isFeedEmpty = false, this.backendError, final  Map<FeedFilter, int> filterCounts = const <FeedFilter, int>{}}): _cards = cards,_filterCounts = filterCounts;
  

@override@JsonKey() final  FeedFilter filter;
 final  List<ArticleCardEntity> _cards;
@override@JsonKey() List<ArticleCardEntity> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasNext;
@override final  int? unlockedCount;
@override final  DateTime? fetchedAt;
@override@JsonKey() final  bool isStale;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool usingCache;
@override@JsonKey() final  bool isFeedEmpty;
@override final  String? backendError;
 final  Map<FeedFilter, int> _filterCounts;
@override@JsonKey() Map<FeedFilter, int> get filterCounts {
  if (_filterCounts is EqualUnmodifiableMapView) return _filterCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_filterCounts);
}


/// Create a copy of FeedData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedDataCopyWith<_FeedData> get copyWith => __$FeedDataCopyWithImpl<_FeedData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedData&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.unlockedCount, unlockedCount) || other.unlockedCount == unlockedCount)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.isStale, isStale) || other.isStale == isStale)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.usingCache, usingCache) || other.usingCache == usingCache)&&(identical(other.isFeedEmpty, isFeedEmpty) || other.isFeedEmpty == isFeedEmpty)&&(identical(other.backendError, backendError) || other.backendError == backendError)&&const DeepCollectionEquality().equals(other._filterCounts, _filterCounts));
}


@override
int get hashCode => Object.hash(runtimeType,filter,const DeepCollectionEquality().hash(_cards),page,hasNext,unlockedCount,fetchedAt,isStale,isLoadingMore,usingCache,isFeedEmpty,backendError,const DeepCollectionEquality().hash(_filterCounts));

@override
String toString() {
  return 'FeedData(filter: $filter, cards: $cards, page: $page, hasNext: $hasNext, unlockedCount: $unlockedCount, fetchedAt: $fetchedAt, isStale: $isStale, isLoadingMore: $isLoadingMore, usingCache: $usingCache, isFeedEmpty: $isFeedEmpty, backendError: $backendError, filterCounts: $filterCounts)';
}


}

/// @nodoc
abstract mixin class _$FeedDataCopyWith<$Res> implements $FeedDataCopyWith<$Res> {
  factory _$FeedDataCopyWith(_FeedData value, $Res Function(_FeedData) _then) = __$FeedDataCopyWithImpl;
@override @useResult
$Res call({
 FeedFilter filter, List<ArticleCardEntity> cards, int page, bool hasNext, int? unlockedCount, DateTime? fetchedAt, bool isStale, bool isLoadingMore, bool usingCache, bool isFeedEmpty, String? backendError, Map<FeedFilter, int> filterCounts
});




}
/// @nodoc
class __$FeedDataCopyWithImpl<$Res>
    implements _$FeedDataCopyWith<$Res> {
  __$FeedDataCopyWithImpl(this._self, this._then);

  final _FeedData _self;
  final $Res Function(_FeedData) _then;

/// Create a copy of FeedData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? cards = null,Object? page = null,Object? hasNext = null,Object? unlockedCount = freezed,Object? fetchedAt = freezed,Object? isStale = null,Object? isLoadingMore = null,Object? usingCache = null,Object? isFeedEmpty = null,Object? backendError = freezed,Object? filterCounts = null,}) {
  return _then(_FeedData(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as FeedFilter,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,unlockedCount: freezed == unlockedCount ? _self.unlockedCount : unlockedCount // ignore: cast_nullable_to_non_nullable
as int?,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isStale: null == isStale ? _self.isStale : isStale // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,usingCache: null == usingCache ? _self.usingCache : usingCache // ignore: cast_nullable_to_non_nullable
as bool,isFeedEmpty: null == isFeedEmpty ? _self.isFeedEmpty : isFeedEmpty // ignore: cast_nullable_to_non_nullable
as bool,backendError: freezed == backendError ? _self.backendError : backendError // ignore: cast_nullable_to_non_nullable
as String?,filterCounts: null == filterCounts ? _self._filterCounts : filterCounts // ignore: cast_nullable_to_non_nullable
as Map<FeedFilter, int>,
  ));
}


}

/// @nodoc
mixin _$FeedState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FeedState()';
}


}

/// @nodoc
class $FeedStateCopyWith<$Res>  {
$FeedStateCopyWith(FeedState _, $Res Function(FeedState) __);
}


/// Adds pattern-matching-related methods to [FeedState].
extension FeedStatePatterns on FeedState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FeedInitial value)?  initial,TResult Function( FeedLoading value)?  loading,TResult Function( FeedLoaded value)?  loaded,TResult Function( FeedEmpty value)?  empty,TResult Function( FeedOffline value)?  offline,TResult Function( FeedFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FeedInitial() when initial != null:
return initial(_that);case FeedLoading() when loading != null:
return loading(_that);case FeedLoaded() when loaded != null:
return loaded(_that);case FeedEmpty() when empty != null:
return empty(_that);case FeedOffline() when offline != null:
return offline(_that);case FeedFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FeedInitial value)  initial,required TResult Function( FeedLoading value)  loading,required TResult Function( FeedLoaded value)  loaded,required TResult Function( FeedEmpty value)  empty,required TResult Function( FeedOffline value)  offline,required TResult Function( FeedFailure value)  failure,}){
final _that = this;
switch (_that) {
case FeedInitial():
return initial(_that);case FeedLoading():
return loading(_that);case FeedLoaded():
return loaded(_that);case FeedEmpty():
return empty(_that);case FeedOffline():
return offline(_that);case FeedFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FeedInitial value)?  initial,TResult? Function( FeedLoading value)?  loading,TResult? Function( FeedLoaded value)?  loaded,TResult? Function( FeedEmpty value)?  empty,TResult? Function( FeedOffline value)?  offline,TResult? Function( FeedFailure value)?  failure,}){
final _that = this;
switch (_that) {
case FeedInitial() when initial != null:
return initial(_that);case FeedLoading() when loading != null:
return loading(_that);case FeedLoaded() when loaded != null:
return loaded(_that);case FeedEmpty() when empty != null:
return empty(_that);case FeedOffline() when offline != null:
return offline(_that);case FeedFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( FeedData data)?  loading,TResult Function( FeedData data)?  loaded,TResult Function( FeedData data)?  empty,TResult Function( FeedData data,  Failure failure)?  offline,TResult Function( Failure failure,  FeedData data)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FeedInitial() when initial != null:
return initial();case FeedLoading() when loading != null:
return loading(_that.data);case FeedLoaded() when loaded != null:
return loaded(_that.data);case FeedEmpty() when empty != null:
return empty(_that.data);case FeedOffline() when offline != null:
return offline(_that.data,_that.failure);case FeedFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( FeedData data)  loading,required TResult Function( FeedData data)  loaded,required TResult Function( FeedData data)  empty,required TResult Function( FeedData data,  Failure failure)  offline,required TResult Function( Failure failure,  FeedData data)  failure,}) {final _that = this;
switch (_that) {
case FeedInitial():
return initial();case FeedLoading():
return loading(_that.data);case FeedLoaded():
return loaded(_that.data);case FeedEmpty():
return empty(_that.data);case FeedOffline():
return offline(_that.data,_that.failure);case FeedFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( FeedData data)?  loading,TResult? Function( FeedData data)?  loaded,TResult? Function( FeedData data)?  empty,TResult? Function( FeedData data,  Failure failure)?  offline,TResult? Function( Failure failure,  FeedData data)?  failure,}) {final _that = this;
switch (_that) {
case FeedInitial() when initial != null:
return initial();case FeedLoading() when loading != null:
return loading(_that.data);case FeedLoaded() when loaded != null:
return loaded(_that.data);case FeedEmpty() when empty != null:
return empty(_that.data);case FeedOffline() when offline != null:
return offline(_that.data,_that.failure);case FeedFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class FeedInitial implements FeedState {
  const FeedInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FeedState.initial()';
}


}

/// @nodoc
class $FeedInitialCopyWith<$Res> implements $FeedStateCopyWith<$Res> {
$FeedInitialCopyWith(FeedInitial _, $Res Function(FeedInitial) __);
}
/// @nodoc
class _$FeedInitialCopyWithImpl<$Res>
    implements $FeedInitialCopyWith<$Res> {
  _$FeedInitialCopyWithImpl(this._self, this._then);

  final FeedInitial _self;
  final $Res Function(FeedInitial) _then;




}

/// @nodoc


class FeedLoading implements FeedState {
  const FeedLoading(this.data);
  

 final  FeedData data;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedLoadingCopyWith<FeedLoading> get copyWith => _$FeedLoadingCopyWithImpl<FeedLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedLoading&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'FeedState.loading(data: $data)';
}


}

/// @nodoc
abstract mixin class $FeedLoadingCopyWith<$Res> implements $FeedStateCopyWith<$Res> {
  factory $FeedLoadingCopyWith(FeedLoading value, $Res Function(FeedLoading) _then) = _$FeedLoadingCopyWithImpl;
@useResult
$Res call({
 FeedData data
});


$FeedDataCopyWith<$Res> get data;

}
/// @nodoc
class _$FeedLoadingCopyWithImpl<$Res>
    implements $FeedLoadingCopyWith<$Res> {
  _$FeedLoadingCopyWithImpl(this._self, this._then);

  final FeedLoading _self;
  final $Res Function(FeedLoading) _then;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(FeedLoading(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as FeedData,
  ));
}

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedDataCopyWith<$Res> get data {
  
  return $FeedDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class FeedLoaded implements FeedState {
  const FeedLoaded(this.data);
  

 final  FeedData data;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedLoadedCopyWith<FeedLoaded> get copyWith => _$FeedLoadedCopyWithImpl<FeedLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedLoaded&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'FeedState.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $FeedLoadedCopyWith<$Res> implements $FeedStateCopyWith<$Res> {
  factory $FeedLoadedCopyWith(FeedLoaded value, $Res Function(FeedLoaded) _then) = _$FeedLoadedCopyWithImpl;
@useResult
$Res call({
 FeedData data
});


$FeedDataCopyWith<$Res> get data;

}
/// @nodoc
class _$FeedLoadedCopyWithImpl<$Res>
    implements $FeedLoadedCopyWith<$Res> {
  _$FeedLoadedCopyWithImpl(this._self, this._then);

  final FeedLoaded _self;
  final $Res Function(FeedLoaded) _then;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(FeedLoaded(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as FeedData,
  ));
}

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedDataCopyWith<$Res> get data {
  
  return $FeedDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class FeedEmpty implements FeedState {
  const FeedEmpty(this.data);
  

 final  FeedData data;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedEmptyCopyWith<FeedEmpty> get copyWith => _$FeedEmptyCopyWithImpl<FeedEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedEmpty&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'FeedState.empty(data: $data)';
}


}

/// @nodoc
abstract mixin class $FeedEmptyCopyWith<$Res> implements $FeedStateCopyWith<$Res> {
  factory $FeedEmptyCopyWith(FeedEmpty value, $Res Function(FeedEmpty) _then) = _$FeedEmptyCopyWithImpl;
@useResult
$Res call({
 FeedData data
});


$FeedDataCopyWith<$Res> get data;

}
/// @nodoc
class _$FeedEmptyCopyWithImpl<$Res>
    implements $FeedEmptyCopyWith<$Res> {
  _$FeedEmptyCopyWithImpl(this._self, this._then);

  final FeedEmpty _self;
  final $Res Function(FeedEmpty) _then;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(FeedEmpty(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as FeedData,
  ));
}

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedDataCopyWith<$Res> get data {
  
  return $FeedDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class FeedOffline implements FeedState {
  const FeedOffline(this.data, this.failure);
  

 final  FeedData data;
 final  Failure failure;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedOfflineCopyWith<FeedOffline> get copyWith => _$FeedOfflineCopyWithImpl<FeedOffline>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedOffline&&(identical(other.data, data) || other.data == data)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,data,failure);

@override
String toString() {
  return 'FeedState.offline(data: $data, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $FeedOfflineCopyWith<$Res> implements $FeedStateCopyWith<$Res> {
  factory $FeedOfflineCopyWith(FeedOffline value, $Res Function(FeedOffline) _then) = _$FeedOfflineCopyWithImpl;
@useResult
$Res call({
 FeedData data, Failure failure
});


$FeedDataCopyWith<$Res> get data;

}
/// @nodoc
class _$FeedOfflineCopyWithImpl<$Res>
    implements $FeedOfflineCopyWith<$Res> {
  _$FeedOfflineCopyWithImpl(this._self, this._then);

  final FeedOffline _self;
  final $Res Function(FeedOffline) _then;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,Object? failure = null,}) {
  return _then(FeedOffline(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as FeedData,null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedDataCopyWith<$Res> get data {
  
  return $FeedDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class FeedFailure implements FeedState {
  const FeedFailure(this.failure, this.data);
  

 final  Failure failure;
 final  FeedData data;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedFailureCopyWith<FeedFailure> get copyWith => _$FeedFailureCopyWithImpl<FeedFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedFailure&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,failure,data);

@override
String toString() {
  return 'FeedState.failure(failure: $failure, data: $data)';
}


}

/// @nodoc
abstract mixin class $FeedFailureCopyWith<$Res> implements $FeedStateCopyWith<$Res> {
  factory $FeedFailureCopyWith(FeedFailure value, $Res Function(FeedFailure) _then) = _$FeedFailureCopyWithImpl;
@useResult
$Res call({
 Failure failure, FeedData data
});


$FeedDataCopyWith<$Res> get data;

}
/// @nodoc
class _$FeedFailureCopyWithImpl<$Res>
    implements $FeedFailureCopyWith<$Res> {
  _$FeedFailureCopyWithImpl(this._self, this._then);

  final FeedFailure _self;
  final $Res Function(FeedFailure) _then;

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? data = null,}) {
  return _then(FeedFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as FeedData,
  ));
}

/// Create a copy of FeedState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedDataCopyWith<$Res> get data {
  
  return $FeedDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
