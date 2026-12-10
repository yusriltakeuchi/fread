// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feed_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeedSnapshotEntity {

 List<ArticleCardEntity> get items; List<ArticleCardEntity> get randomItems; int? get unlockedCount; DateTime get fetchedAt; bool get isEmpty; String? get backendError;
/// Create a copy of FeedSnapshotEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedSnapshotEntityCopyWith<FeedSnapshotEntity> get copyWith => _$FeedSnapshotEntityCopyWithImpl<FeedSnapshotEntity>(this as FeedSnapshotEntity, _$identity);

  /// Serializes this FeedSnapshotEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedSnapshotEntity&&const DeepCollectionEquality().equals(other.items, items)&&const DeepCollectionEquality().equals(other.randomItems, randomItems)&&(identical(other.unlockedCount, unlockedCount) || other.unlockedCount == unlockedCount)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.isEmpty, isEmpty) || other.isEmpty == isEmpty)&&(identical(other.backendError, backendError) || other.backendError == backendError));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),const DeepCollectionEquality().hash(randomItems),unlockedCount,fetchedAt,isEmpty,backendError);

@override
String toString() {
  return 'FeedSnapshotEntity(items: $items, randomItems: $randomItems, unlockedCount: $unlockedCount, fetchedAt: $fetchedAt, isEmpty: $isEmpty, backendError: $backendError)';
}


}

/// @nodoc
abstract mixin class $FeedSnapshotEntityCopyWith<$Res>  {
  factory $FeedSnapshotEntityCopyWith(FeedSnapshotEntity value, $Res Function(FeedSnapshotEntity) _then) = _$FeedSnapshotEntityCopyWithImpl;
@useResult
$Res call({
 List<ArticleCardEntity> items, List<ArticleCardEntity> randomItems, int? unlockedCount, DateTime fetchedAt, bool isEmpty, String? backendError
});




}
/// @nodoc
class _$FeedSnapshotEntityCopyWithImpl<$Res>
    implements $FeedSnapshotEntityCopyWith<$Res> {
  _$FeedSnapshotEntityCopyWithImpl(this._self, this._then);

  final FeedSnapshotEntity _self;
  final $Res Function(FeedSnapshotEntity) _then;

/// Create a copy of FeedSnapshotEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? randomItems = null,Object? unlockedCount = freezed,Object? fetchedAt = null,Object? isEmpty = null,Object? backendError = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,randomItems: null == randomItems ? _self.randomItems : randomItems // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,unlockedCount: freezed == unlockedCount ? _self.unlockedCount : unlockedCount // ignore: cast_nullable_to_non_nullable
as int?,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isEmpty: null == isEmpty ? _self.isEmpty : isEmpty // ignore: cast_nullable_to_non_nullable
as bool,backendError: freezed == backendError ? _self.backendError : backendError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedSnapshotEntity].
extension FeedSnapshotEntityPatterns on FeedSnapshotEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedSnapshotEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedSnapshotEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedSnapshotEntity value)  $default,){
final _that = this;
switch (_that) {
case _FeedSnapshotEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedSnapshotEntity value)?  $default,){
final _that = this;
switch (_that) {
case _FeedSnapshotEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ArticleCardEntity> items,  List<ArticleCardEntity> randomItems,  int? unlockedCount,  DateTime fetchedAt,  bool isEmpty,  String? backendError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedSnapshotEntity() when $default != null:
return $default(_that.items,_that.randomItems,_that.unlockedCount,_that.fetchedAt,_that.isEmpty,_that.backendError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ArticleCardEntity> items,  List<ArticleCardEntity> randomItems,  int? unlockedCount,  DateTime fetchedAt,  bool isEmpty,  String? backendError)  $default,) {final _that = this;
switch (_that) {
case _FeedSnapshotEntity():
return $default(_that.items,_that.randomItems,_that.unlockedCount,_that.fetchedAt,_that.isEmpty,_that.backendError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ArticleCardEntity> items,  List<ArticleCardEntity> randomItems,  int? unlockedCount,  DateTime fetchedAt,  bool isEmpty,  String? backendError)?  $default,) {final _that = this;
switch (_that) {
case _FeedSnapshotEntity() when $default != null:
return $default(_that.items,_that.randomItems,_that.unlockedCount,_that.fetchedAt,_that.isEmpty,_that.backendError);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedSnapshotEntity extends FeedSnapshotEntity {
  const _FeedSnapshotEntity({final  List<ArticleCardEntity> items = const <ArticleCardEntity>[], final  List<ArticleCardEntity> randomItems = const <ArticleCardEntity>[], this.unlockedCount, required this.fetchedAt, this.isEmpty = false, this.backendError}): _items = items,_randomItems = randomItems,super._();
  factory _FeedSnapshotEntity.fromJson(Map<String, dynamic> json) => _$FeedSnapshotEntityFromJson(json);

 final  List<ArticleCardEntity> _items;
@override@JsonKey() List<ArticleCardEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<ArticleCardEntity> _randomItems;
@override@JsonKey() List<ArticleCardEntity> get randomItems {
  if (_randomItems is EqualUnmodifiableListView) return _randomItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_randomItems);
}

@override final  int? unlockedCount;
@override final  DateTime fetchedAt;
@override@JsonKey() final  bool isEmpty;
@override final  String? backendError;

/// Create a copy of FeedSnapshotEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedSnapshotEntityCopyWith<_FeedSnapshotEntity> get copyWith => __$FeedSnapshotEntityCopyWithImpl<_FeedSnapshotEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedSnapshotEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedSnapshotEntity&&const DeepCollectionEquality().equals(other._items, _items)&&const DeepCollectionEquality().equals(other._randomItems, _randomItems)&&(identical(other.unlockedCount, unlockedCount) || other.unlockedCount == unlockedCount)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.isEmpty, isEmpty) || other.isEmpty == isEmpty)&&(identical(other.backendError, backendError) || other.backendError == backendError));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_randomItems),unlockedCount,fetchedAt,isEmpty,backendError);

@override
String toString() {
  return 'FeedSnapshotEntity(items: $items, randomItems: $randomItems, unlockedCount: $unlockedCount, fetchedAt: $fetchedAt, isEmpty: $isEmpty, backendError: $backendError)';
}


}

/// @nodoc
abstract mixin class _$FeedSnapshotEntityCopyWith<$Res> implements $FeedSnapshotEntityCopyWith<$Res> {
  factory _$FeedSnapshotEntityCopyWith(_FeedSnapshotEntity value, $Res Function(_FeedSnapshotEntity) _then) = __$FeedSnapshotEntityCopyWithImpl;
@override @useResult
$Res call({
 List<ArticleCardEntity> items, List<ArticleCardEntity> randomItems, int? unlockedCount, DateTime fetchedAt, bool isEmpty, String? backendError
});




}
/// @nodoc
class __$FeedSnapshotEntityCopyWithImpl<$Res>
    implements _$FeedSnapshotEntityCopyWith<$Res> {
  __$FeedSnapshotEntityCopyWithImpl(this._self, this._then);

  final _FeedSnapshotEntity _self;
  final $Res Function(_FeedSnapshotEntity) _then;

/// Create a copy of FeedSnapshotEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? randomItems = null,Object? unlockedCount = freezed,Object? fetchedAt = null,Object? isEmpty = null,Object? backendError = freezed,}) {
  return _then(_FeedSnapshotEntity(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,randomItems: null == randomItems ? _self._randomItems : randomItems // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,unlockedCount: freezed == unlockedCount ? _self.unlockedCount : unlockedCount // ignore: cast_nullable_to_non_nullable
as int?,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isEmpty: null == isEmpty ? _self.isEmpty : isEmpty // ignore: cast_nullable_to_non_nullable
as bool,backendError: freezed == backendError ? _self.backendError : backendError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FeedViewEntity {

@JsonKey(unknownEnumValue: FeedFilter.latest) FeedFilter get filter; List<ArticleCardEntity> get cards; int get page; int get perPage; bool get hasNext; int? get unlockedCount; DateTime? get fetchedAt; bool get isStale; bool get isEmpty; String? get backendError; Map<FeedFilter, int> get filterCounts;
/// Create a copy of FeedViewEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedViewEntityCopyWith<FeedViewEntity> get copyWith => _$FeedViewEntityCopyWithImpl<FeedViewEntity>(this as FeedViewEntity, _$identity);

  /// Serializes this FeedViewEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedViewEntity&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other.cards, cards)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.unlockedCount, unlockedCount) || other.unlockedCount == unlockedCount)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.isStale, isStale) || other.isStale == isStale)&&(identical(other.isEmpty, isEmpty) || other.isEmpty == isEmpty)&&(identical(other.backendError, backendError) || other.backendError == backendError)&&const DeepCollectionEquality().equals(other.filterCounts, filterCounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filter,const DeepCollectionEquality().hash(cards),page,perPage,hasNext,unlockedCount,fetchedAt,isStale,isEmpty,backendError,const DeepCollectionEquality().hash(filterCounts));

@override
String toString() {
  return 'FeedViewEntity(filter: $filter, cards: $cards, page: $page, perPage: $perPage, hasNext: $hasNext, unlockedCount: $unlockedCount, fetchedAt: $fetchedAt, isStale: $isStale, isEmpty: $isEmpty, backendError: $backendError, filterCounts: $filterCounts)';
}


}

/// @nodoc
abstract mixin class $FeedViewEntityCopyWith<$Res>  {
  factory $FeedViewEntityCopyWith(FeedViewEntity value, $Res Function(FeedViewEntity) _then) = _$FeedViewEntityCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: FeedFilter.latest) FeedFilter filter, List<ArticleCardEntity> cards, int page, int perPage, bool hasNext, int? unlockedCount, DateTime? fetchedAt, bool isStale, bool isEmpty, String? backendError, Map<FeedFilter, int> filterCounts
});




}
/// @nodoc
class _$FeedViewEntityCopyWithImpl<$Res>
    implements $FeedViewEntityCopyWith<$Res> {
  _$FeedViewEntityCopyWithImpl(this._self, this._then);

  final FeedViewEntity _self;
  final $Res Function(FeedViewEntity) _then;

/// Create a copy of FeedViewEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filter = null,Object? cards = null,Object? page = null,Object? perPage = null,Object? hasNext = null,Object? unlockedCount = freezed,Object? fetchedAt = freezed,Object? isStale = null,Object? isEmpty = null,Object? backendError = freezed,Object? filterCounts = null,}) {
  return _then(_self.copyWith(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as FeedFilter,cards: null == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,unlockedCount: freezed == unlockedCount ? _self.unlockedCount : unlockedCount // ignore: cast_nullable_to_non_nullable
as int?,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isStale: null == isStale ? _self.isStale : isStale // ignore: cast_nullable_to_non_nullable
as bool,isEmpty: null == isEmpty ? _self.isEmpty : isEmpty // ignore: cast_nullable_to_non_nullable
as bool,backendError: freezed == backendError ? _self.backendError : backendError // ignore: cast_nullable_to_non_nullable
as String?,filterCounts: null == filterCounts ? _self.filterCounts : filterCounts // ignore: cast_nullable_to_non_nullable
as Map<FeedFilter, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedViewEntity].
extension FeedViewEntityPatterns on FeedViewEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedViewEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedViewEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedViewEntity value)  $default,){
final _that = this;
switch (_that) {
case _FeedViewEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedViewEntity value)?  $default,){
final _that = this;
switch (_that) {
case _FeedViewEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: FeedFilter.latest)  FeedFilter filter,  List<ArticleCardEntity> cards,  int page,  int perPage,  bool hasNext,  int? unlockedCount,  DateTime? fetchedAt,  bool isStale,  bool isEmpty,  String? backendError,  Map<FeedFilter, int> filterCounts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedViewEntity() when $default != null:
return $default(_that.filter,_that.cards,_that.page,_that.perPage,_that.hasNext,_that.unlockedCount,_that.fetchedAt,_that.isStale,_that.isEmpty,_that.backendError,_that.filterCounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: FeedFilter.latest)  FeedFilter filter,  List<ArticleCardEntity> cards,  int page,  int perPage,  bool hasNext,  int? unlockedCount,  DateTime? fetchedAt,  bool isStale,  bool isEmpty,  String? backendError,  Map<FeedFilter, int> filterCounts)  $default,) {final _that = this;
switch (_that) {
case _FeedViewEntity():
return $default(_that.filter,_that.cards,_that.page,_that.perPage,_that.hasNext,_that.unlockedCount,_that.fetchedAt,_that.isStale,_that.isEmpty,_that.backendError,_that.filterCounts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: FeedFilter.latest)  FeedFilter filter,  List<ArticleCardEntity> cards,  int page,  int perPage,  bool hasNext,  int? unlockedCount,  DateTime? fetchedAt,  bool isStale,  bool isEmpty,  String? backendError,  Map<FeedFilter, int> filterCounts)?  $default,) {final _that = this;
switch (_that) {
case _FeedViewEntity() when $default != null:
return $default(_that.filter,_that.cards,_that.page,_that.perPage,_that.hasNext,_that.unlockedCount,_that.fetchedAt,_that.isStale,_that.isEmpty,_that.backendError,_that.filterCounts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeedViewEntity extends FeedViewEntity {
  const _FeedViewEntity({@JsonKey(unknownEnumValue: FeedFilter.latest) required this.filter, final  List<ArticleCardEntity> cards = const <ArticleCardEntity>[], this.page = 1, this.perPage = 20, this.hasNext = false, this.unlockedCount, this.fetchedAt, this.isStale = false, this.isEmpty = false, this.backendError, final  Map<FeedFilter, int> filterCounts = const <FeedFilter, int>{}}): _cards = cards,_filterCounts = filterCounts,super._();
  factory _FeedViewEntity.fromJson(Map<String, dynamic> json) => _$FeedViewEntityFromJson(json);

@override@JsonKey(unknownEnumValue: FeedFilter.latest) final  FeedFilter filter;
 final  List<ArticleCardEntity> _cards;
@override@JsonKey() List<ArticleCardEntity> get cards {
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cards);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int perPage;
@override@JsonKey() final  bool hasNext;
@override final  int? unlockedCount;
@override final  DateTime? fetchedAt;
@override@JsonKey() final  bool isStale;
@override@JsonKey() final  bool isEmpty;
@override final  String? backendError;
 final  Map<FeedFilter, int> _filterCounts;
@override@JsonKey() Map<FeedFilter, int> get filterCounts {
  if (_filterCounts is EqualUnmodifiableMapView) return _filterCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_filterCounts);
}


/// Create a copy of FeedViewEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedViewEntityCopyWith<_FeedViewEntity> get copyWith => __$FeedViewEntityCopyWithImpl<_FeedViewEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeedViewEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedViewEntity&&(identical(other.filter, filter) || other.filter == filter)&&const DeepCollectionEquality().equals(other._cards, _cards)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.hasNext, hasNext) || other.hasNext == hasNext)&&(identical(other.unlockedCount, unlockedCount) || other.unlockedCount == unlockedCount)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.isStale, isStale) || other.isStale == isStale)&&(identical(other.isEmpty, isEmpty) || other.isEmpty == isEmpty)&&(identical(other.backendError, backendError) || other.backendError == backendError)&&const DeepCollectionEquality().equals(other._filterCounts, _filterCounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filter,const DeepCollectionEquality().hash(_cards),page,perPage,hasNext,unlockedCount,fetchedAt,isStale,isEmpty,backendError,const DeepCollectionEquality().hash(_filterCounts));

@override
String toString() {
  return 'FeedViewEntity(filter: $filter, cards: $cards, page: $page, perPage: $perPage, hasNext: $hasNext, unlockedCount: $unlockedCount, fetchedAt: $fetchedAt, isStale: $isStale, isEmpty: $isEmpty, backendError: $backendError, filterCounts: $filterCounts)';
}


}

/// @nodoc
abstract mixin class _$FeedViewEntityCopyWith<$Res> implements $FeedViewEntityCopyWith<$Res> {
  factory _$FeedViewEntityCopyWith(_FeedViewEntity value, $Res Function(_FeedViewEntity) _then) = __$FeedViewEntityCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: FeedFilter.latest) FeedFilter filter, List<ArticleCardEntity> cards, int page, int perPage, bool hasNext, int? unlockedCount, DateTime? fetchedAt, bool isStale, bool isEmpty, String? backendError, Map<FeedFilter, int> filterCounts
});




}
/// @nodoc
class __$FeedViewEntityCopyWithImpl<$Res>
    implements _$FeedViewEntityCopyWith<$Res> {
  __$FeedViewEntityCopyWithImpl(this._self, this._then);

  final _FeedViewEntity _self;
  final $Res Function(_FeedViewEntity) _then;

/// Create a copy of FeedViewEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filter = null,Object? cards = null,Object? page = null,Object? perPage = null,Object? hasNext = null,Object? unlockedCount = freezed,Object? fetchedAt = freezed,Object? isStale = null,Object? isEmpty = null,Object? backendError = freezed,Object? filterCounts = null,}) {
  return _then(_FeedViewEntity(
filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as FeedFilter,cards: null == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<ArticleCardEntity>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,hasNext: null == hasNext ? _self.hasNext : hasNext // ignore: cast_nullable_to_non_nullable
as bool,unlockedCount: freezed == unlockedCount ? _self.unlockedCount : unlockedCount // ignore: cast_nullable_to_non_nullable
as int?,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isStale: null == isStale ? _self.isStale : isStale // ignore: cast_nullable_to_non_nullable
as bool,isEmpty: null == isEmpty ? _self.isEmpty : isEmpty // ignore: cast_nullable_to_non_nullable
as bool,backendError: freezed == backendError ? _self.backendError : backendError // ignore: cast_nullable_to_non_nullable
as String?,filterCounts: null == filterCounts ? _self._filterCounts : filterCounts // ignore: cast_nullable_to_non_nullable
as Map<FeedFilter, int>,
  ));
}


}

// dart format on
