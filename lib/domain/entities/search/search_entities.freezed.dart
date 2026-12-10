// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchCriteriaEntity {

 String get query;@JsonKey(unknownEnumValue: SearchMode.quick) SearchMode get mode; DateTime? get since; DateTime? get until; int get page; int get perPage; int get deepLimit; int get workers; int get corpusMaxResults; int get hydrateLimit; bool get verifiedOnly;
/// Create a copy of SearchCriteriaEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCriteriaEntityCopyWith<SearchCriteriaEntity> get copyWith => _$SearchCriteriaEntityCopyWithImpl<SearchCriteriaEntity>(this as SearchCriteriaEntity, _$identity);

  /// Serializes this SearchCriteriaEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchCriteriaEntity&&(identical(other.query, query) || other.query == query)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.since, since) || other.since == since)&&(identical(other.until, until) || other.until == until)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.deepLimit, deepLimit) || other.deepLimit == deepLimit)&&(identical(other.workers, workers) || other.workers == workers)&&(identical(other.corpusMaxResults, corpusMaxResults) || other.corpusMaxResults == corpusMaxResults)&&(identical(other.hydrateLimit, hydrateLimit) || other.hydrateLimit == hydrateLimit)&&(identical(other.verifiedOnly, verifiedOnly) || other.verifiedOnly == verifiedOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,query,mode,since,until,page,perPage,deepLimit,workers,corpusMaxResults,hydrateLimit,verifiedOnly);

@override
String toString() {
  return 'SearchCriteriaEntity(query: $query, mode: $mode, since: $since, until: $until, page: $page, perPage: $perPage, deepLimit: $deepLimit, workers: $workers, corpusMaxResults: $corpusMaxResults, hydrateLimit: $hydrateLimit, verifiedOnly: $verifiedOnly)';
}


}

/// @nodoc
abstract mixin class $SearchCriteriaEntityCopyWith<$Res>  {
  factory $SearchCriteriaEntityCopyWith(SearchCriteriaEntity value, $Res Function(SearchCriteriaEntity) _then) = _$SearchCriteriaEntityCopyWithImpl;
@useResult
$Res call({
 String query,@JsonKey(unknownEnumValue: SearchMode.quick) SearchMode mode, DateTime? since, DateTime? until, int page, int perPage, int deepLimit, int workers, int corpusMaxResults, int hydrateLimit, bool verifiedOnly
});




}
/// @nodoc
class _$SearchCriteriaEntityCopyWithImpl<$Res>
    implements $SearchCriteriaEntityCopyWith<$Res> {
  _$SearchCriteriaEntityCopyWithImpl(this._self, this._then);

  final SearchCriteriaEntity _self;
  final $Res Function(SearchCriteriaEntity) _then;

/// Create a copy of SearchCriteriaEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? mode = null,Object? since = freezed,Object? until = freezed,Object? page = null,Object? perPage = null,Object? deepLimit = null,Object? workers = null,Object? corpusMaxResults = null,Object? hydrateLimit = null,Object? verifiedOnly = null,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SearchMode,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,deepLimit: null == deepLimit ? _self.deepLimit : deepLimit // ignore: cast_nullable_to_non_nullable
as int,workers: null == workers ? _self.workers : workers // ignore: cast_nullable_to_non_nullable
as int,corpusMaxResults: null == corpusMaxResults ? _self.corpusMaxResults : corpusMaxResults // ignore: cast_nullable_to_non_nullable
as int,hydrateLimit: null == hydrateLimit ? _self.hydrateLimit : hydrateLimit // ignore: cast_nullable_to_non_nullable
as int,verifiedOnly: null == verifiedOnly ? _self.verifiedOnly : verifiedOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchCriteriaEntity].
extension SearchCriteriaEntityPatterns on SearchCriteriaEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchCriteriaEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchCriteriaEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchCriteriaEntity value)  $default,){
final _that = this;
switch (_that) {
case _SearchCriteriaEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchCriteriaEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SearchCriteriaEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query, @JsonKey(unknownEnumValue: SearchMode.quick)  SearchMode mode,  DateTime? since,  DateTime? until,  int page,  int perPage,  int deepLimit,  int workers,  int corpusMaxResults,  int hydrateLimit,  bool verifiedOnly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchCriteriaEntity() when $default != null:
return $default(_that.query,_that.mode,_that.since,_that.until,_that.page,_that.perPage,_that.deepLimit,_that.workers,_that.corpusMaxResults,_that.hydrateLimit,_that.verifiedOnly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query, @JsonKey(unknownEnumValue: SearchMode.quick)  SearchMode mode,  DateTime? since,  DateTime? until,  int page,  int perPage,  int deepLimit,  int workers,  int corpusMaxResults,  int hydrateLimit,  bool verifiedOnly)  $default,) {final _that = this;
switch (_that) {
case _SearchCriteriaEntity():
return $default(_that.query,_that.mode,_that.since,_that.until,_that.page,_that.perPage,_that.deepLimit,_that.workers,_that.corpusMaxResults,_that.hydrateLimit,_that.verifiedOnly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query, @JsonKey(unknownEnumValue: SearchMode.quick)  SearchMode mode,  DateTime? since,  DateTime? until,  int page,  int perPage,  int deepLimit,  int workers,  int corpusMaxResults,  int hydrateLimit,  bool verifiedOnly)?  $default,) {final _that = this;
switch (_that) {
case _SearchCriteriaEntity() when $default != null:
return $default(_that.query,_that.mode,_that.since,_that.until,_that.page,_that.perPage,_that.deepLimit,_that.workers,_that.corpusMaxResults,_that.hydrateLimit,_that.verifiedOnly);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchCriteriaEntity extends SearchCriteriaEntity {
  const _SearchCriteriaEntity({this.query = '', @JsonKey(unknownEnumValue: SearchMode.quick) this.mode = SearchMode.quick, this.since, this.until, this.page = 1, this.perPage = 20, this.deepLimit = 60, this.workers = 6, this.corpusMaxResults = 4000, this.hydrateLimit = 15, this.verifiedOnly = false}): super._();
  factory _SearchCriteriaEntity.fromJson(Map<String, dynamic> json) => _$SearchCriteriaEntityFromJson(json);

@override@JsonKey() final  String query;
@override@JsonKey(unknownEnumValue: SearchMode.quick) final  SearchMode mode;
@override final  DateTime? since;
@override final  DateTime? until;
@override@JsonKey() final  int page;
@override@JsonKey() final  int perPage;
@override@JsonKey() final  int deepLimit;
@override@JsonKey() final  int workers;
@override@JsonKey() final  int corpusMaxResults;
@override@JsonKey() final  int hydrateLimit;
@override@JsonKey() final  bool verifiedOnly;

/// Create a copy of SearchCriteriaEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchCriteriaEntityCopyWith<_SearchCriteriaEntity> get copyWith => __$SearchCriteriaEntityCopyWithImpl<_SearchCriteriaEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchCriteriaEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchCriteriaEntity&&(identical(other.query, query) || other.query == query)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.since, since) || other.since == since)&&(identical(other.until, until) || other.until == until)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.deepLimit, deepLimit) || other.deepLimit == deepLimit)&&(identical(other.workers, workers) || other.workers == workers)&&(identical(other.corpusMaxResults, corpusMaxResults) || other.corpusMaxResults == corpusMaxResults)&&(identical(other.hydrateLimit, hydrateLimit) || other.hydrateLimit == hydrateLimit)&&(identical(other.verifiedOnly, verifiedOnly) || other.verifiedOnly == verifiedOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,query,mode,since,until,page,perPage,deepLimit,workers,corpusMaxResults,hydrateLimit,verifiedOnly);

@override
String toString() {
  return 'SearchCriteriaEntity(query: $query, mode: $mode, since: $since, until: $until, page: $page, perPage: $perPage, deepLimit: $deepLimit, workers: $workers, corpusMaxResults: $corpusMaxResults, hydrateLimit: $hydrateLimit, verifiedOnly: $verifiedOnly)';
}


}

/// @nodoc
abstract mixin class _$SearchCriteriaEntityCopyWith<$Res> implements $SearchCriteriaEntityCopyWith<$Res> {
  factory _$SearchCriteriaEntityCopyWith(_SearchCriteriaEntity value, $Res Function(_SearchCriteriaEntity) _then) = __$SearchCriteriaEntityCopyWithImpl;
@override @useResult
$Res call({
 String query,@JsonKey(unknownEnumValue: SearchMode.quick) SearchMode mode, DateTime? since, DateTime? until, int page, int perPage, int deepLimit, int workers, int corpusMaxResults, int hydrateLimit, bool verifiedOnly
});




}
/// @nodoc
class __$SearchCriteriaEntityCopyWithImpl<$Res>
    implements _$SearchCriteriaEntityCopyWith<$Res> {
  __$SearchCriteriaEntityCopyWithImpl(this._self, this._then);

  final _SearchCriteriaEntity _self;
  final $Res Function(_SearchCriteriaEntity) _then;

/// Create a copy of SearchCriteriaEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? mode = null,Object? since = freezed,Object? until = freezed,Object? page = null,Object? perPage = null,Object? deepLimit = null,Object? workers = null,Object? corpusMaxResults = null,Object? hydrateLimit = null,Object? verifiedOnly = null,}) {
  return _then(_SearchCriteriaEntity(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SearchMode,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,until: freezed == until ? _self.until : until // ignore: cast_nullable_to_non_nullable
as DateTime?,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,deepLimit: null == deepLimit ? _self.deepLimit : deepLimit // ignore: cast_nullable_to_non_nullable
as int,workers: null == workers ? _self.workers : workers // ignore: cast_nullable_to_non_nullable
as int,corpusMaxResults: null == corpusMaxResults ? _self.corpusMaxResults : corpusMaxResults // ignore: cast_nullable_to_non_nullable
as int,hydrateLimit: null == hydrateLimit ? _self.hydrateLimit : hydrateLimit // ignore: cast_nullable_to_non_nullable
as int,verifiedOnly: null == verifiedOnly ? _self.verifiedOnly : verifiedOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CorpusSitemapEntity {

 String get url; DateTime get day;
/// Create a copy of CorpusSitemapEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusSitemapEntityCopyWith<CorpusSitemapEntity> get copyWith => _$CorpusSitemapEntityCopyWithImpl<CorpusSitemapEntity>(this as CorpusSitemapEntity, _$identity);

  /// Serializes this CorpusSitemapEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusSitemapEntity&&(identical(other.url, url) || other.url == url)&&(identical(other.day, day) || other.day == day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,day);

@override
String toString() {
  return 'CorpusSitemapEntity(url: $url, day: $day)';
}


}

/// @nodoc
abstract mixin class $CorpusSitemapEntityCopyWith<$Res>  {
  factory $CorpusSitemapEntityCopyWith(CorpusSitemapEntity value, $Res Function(CorpusSitemapEntity) _then) = _$CorpusSitemapEntityCopyWithImpl;
@useResult
$Res call({
 String url, DateTime day
});




}
/// @nodoc
class _$CorpusSitemapEntityCopyWithImpl<$Res>
    implements $CorpusSitemapEntityCopyWith<$Res> {
  _$CorpusSitemapEntityCopyWithImpl(this._self, this._then);

  final CorpusSitemapEntity _self;
  final $Res Function(CorpusSitemapEntity) _then;

/// Create a copy of CorpusSitemapEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? day = null,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CorpusSitemapEntity].
extension CorpusSitemapEntityPatterns on CorpusSitemapEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CorpusSitemapEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CorpusSitemapEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CorpusSitemapEntity value)  $default,){
final _that = this;
switch (_that) {
case _CorpusSitemapEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CorpusSitemapEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CorpusSitemapEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  DateTime day)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CorpusSitemapEntity() when $default != null:
return $default(_that.url,_that.day);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  DateTime day)  $default,) {final _that = this;
switch (_that) {
case _CorpusSitemapEntity():
return $default(_that.url,_that.day);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  DateTime day)?  $default,) {final _that = this;
switch (_that) {
case _CorpusSitemapEntity() when $default != null:
return $default(_that.url,_that.day);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CorpusSitemapEntity extends CorpusSitemapEntity {
  const _CorpusSitemapEntity({required this.url, required this.day}): super._();
  factory _CorpusSitemapEntity.fromJson(Map<String, dynamic> json) => _$CorpusSitemapEntityFromJson(json);

@override final  String url;
@override final  DateTime day;

/// Create a copy of CorpusSitemapEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CorpusSitemapEntityCopyWith<_CorpusSitemapEntity> get copyWith => __$CorpusSitemapEntityCopyWithImpl<_CorpusSitemapEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CorpusSitemapEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CorpusSitemapEntity&&(identical(other.url, url) || other.url == url)&&(identical(other.day, day) || other.day == day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,day);

@override
String toString() {
  return 'CorpusSitemapEntity(url: $url, day: $day)';
}


}

/// @nodoc
abstract mixin class _$CorpusSitemapEntityCopyWith<$Res> implements $CorpusSitemapEntityCopyWith<$Res> {
  factory _$CorpusSitemapEntityCopyWith(_CorpusSitemapEntity value, $Res Function(_CorpusSitemapEntity) _then) = __$CorpusSitemapEntityCopyWithImpl;
@override @useResult
$Res call({
 String url, DateTime day
});




}
/// @nodoc
class __$CorpusSitemapEntityCopyWithImpl<$Res>
    implements _$CorpusSitemapEntityCopyWith<$Res> {
  __$CorpusSitemapEntityCopyWithImpl(this._self, this._then);

  final _CorpusSitemapEntity _self;
  final $Res Function(_CorpusSitemapEntity) _then;

/// Create a copy of CorpusSitemapEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? day = null,}) {
  return _then(_CorpusSitemapEntity(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$CorpusHitEntity {

 String get url; String get slug; String get title; DateTime? get publishedAt; int get score; bool get verified; String? get author; String? get imageUrl;
/// Create a copy of CorpusHitEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CorpusHitEntityCopyWith<CorpusHitEntity> get copyWith => _$CorpusHitEntityCopyWithImpl<CorpusHitEntity>(this as CorpusHitEntity, _$identity);

  /// Serializes this CorpusHitEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CorpusHitEntity&&(identical(other.url, url) || other.url == url)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.score, score) || other.score == score)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.author, author) || other.author == author)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,slug,title,publishedAt,score,verified,author,imageUrl);

@override
String toString() {
  return 'CorpusHitEntity(url: $url, slug: $slug, title: $title, publishedAt: $publishedAt, score: $score, verified: $verified, author: $author, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $CorpusHitEntityCopyWith<$Res>  {
  factory $CorpusHitEntityCopyWith(CorpusHitEntity value, $Res Function(CorpusHitEntity) _then) = _$CorpusHitEntityCopyWithImpl;
@useResult
$Res call({
 String url, String slug, String title, DateTime? publishedAt, int score, bool verified, String? author, String? imageUrl
});




}
/// @nodoc
class _$CorpusHitEntityCopyWithImpl<$Res>
    implements $CorpusHitEntityCopyWith<$Res> {
  _$CorpusHitEntityCopyWithImpl(this._self, this._then);

  final CorpusHitEntity _self;
  final $Res Function(CorpusHitEntity) _then;

/// Create a copy of CorpusHitEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? slug = null,Object? title = null,Object? publishedAt = freezed,Object? score = null,Object? verified = null,Object? author = freezed,Object? imageUrl = freezed,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CorpusHitEntity].
extension CorpusHitEntityPatterns on CorpusHitEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CorpusHitEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CorpusHitEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CorpusHitEntity value)  $default,){
final _that = this;
switch (_that) {
case _CorpusHitEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CorpusHitEntity value)?  $default,){
final _that = this;
switch (_that) {
case _CorpusHitEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String slug,  String title,  DateTime? publishedAt,  int score,  bool verified,  String? author,  String? imageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CorpusHitEntity() when $default != null:
return $default(_that.url,_that.slug,_that.title,_that.publishedAt,_that.score,_that.verified,_that.author,_that.imageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String slug,  String title,  DateTime? publishedAt,  int score,  bool verified,  String? author,  String? imageUrl)  $default,) {final _that = this;
switch (_that) {
case _CorpusHitEntity():
return $default(_that.url,_that.slug,_that.title,_that.publishedAt,_that.score,_that.verified,_that.author,_that.imageUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String slug,  String title,  DateTime? publishedAt,  int score,  bool verified,  String? author,  String? imageUrl)?  $default,) {final _that = this;
switch (_that) {
case _CorpusHitEntity() when $default != null:
return $default(_that.url,_that.slug,_that.title,_that.publishedAt,_that.score,_that.verified,_that.author,_that.imageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CorpusHitEntity implements CorpusHitEntity {
  const _CorpusHitEntity({required this.url, required this.slug, this.title = '', this.publishedAt, this.score = 0, this.verified = false, this.author, this.imageUrl});
  factory _CorpusHitEntity.fromJson(Map<String, dynamic> json) => _$CorpusHitEntityFromJson(json);

@override final  String url;
@override final  String slug;
@override@JsonKey() final  String title;
@override final  DateTime? publishedAt;
@override@JsonKey() final  int score;
@override@JsonKey() final  bool verified;
@override final  String? author;
@override final  String? imageUrl;

/// Create a copy of CorpusHitEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CorpusHitEntityCopyWith<_CorpusHitEntity> get copyWith => __$CorpusHitEntityCopyWithImpl<_CorpusHitEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CorpusHitEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CorpusHitEntity&&(identical(other.url, url) || other.url == url)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.score, score) || other.score == score)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.author, author) || other.author == author)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,slug,title,publishedAt,score,verified,author,imageUrl);

@override
String toString() {
  return 'CorpusHitEntity(url: $url, slug: $slug, title: $title, publishedAt: $publishedAt, score: $score, verified: $verified, author: $author, imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class _$CorpusHitEntityCopyWith<$Res> implements $CorpusHitEntityCopyWith<$Res> {
  factory _$CorpusHitEntityCopyWith(_CorpusHitEntity value, $Res Function(_CorpusHitEntity) _then) = __$CorpusHitEntityCopyWithImpl;
@override @useResult
$Res call({
 String url, String slug, String title, DateTime? publishedAt, int score, bool verified, String? author, String? imageUrl
});




}
/// @nodoc
class __$CorpusHitEntityCopyWithImpl<$Res>
    implements _$CorpusHitEntityCopyWith<$Res> {
  __$CorpusHitEntityCopyWithImpl(this._self, this._then);

  final _CorpusHitEntity _self;
  final $Res Function(_CorpusHitEntity) _then;

/// Create a copy of CorpusHitEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? slug = null,Object? title = null,Object? publishedAt = freezed,Object? score = null,Object? verified = null,Object? author = freezed,Object? imageUrl = freezed,}) {
  return _then(_CorpusHitEntity(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,author: freezed == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SearchResultEntity {

 ArticleCardEntity get card; int get score;@JsonKey(unknownEnumValue: SearchMatchKind.title) SearchMatchKind get matchKind; String get snippet; bool get verified; bool get isPartial;
/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultEntityCopyWith<SearchResultEntity> get copyWith => _$SearchResultEntityCopyWithImpl<SearchResultEntity>(this as SearchResultEntity, _$identity);

  /// Serializes this SearchResultEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultEntity&&(identical(other.card, card) || other.card == card)&&(identical(other.score, score) || other.score == score)&&(identical(other.matchKind, matchKind) || other.matchKind == matchKind)&&(identical(other.snippet, snippet) || other.snippet == snippet)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.isPartial, isPartial) || other.isPartial == isPartial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,card,score,matchKind,snippet,verified,isPartial);

@override
String toString() {
  return 'SearchResultEntity(card: $card, score: $score, matchKind: $matchKind, snippet: $snippet, verified: $verified, isPartial: $isPartial)';
}


}

/// @nodoc
abstract mixin class $SearchResultEntityCopyWith<$Res>  {
  factory $SearchResultEntityCopyWith(SearchResultEntity value, $Res Function(SearchResultEntity) _then) = _$SearchResultEntityCopyWithImpl;
@useResult
$Res call({
 ArticleCardEntity card, int score,@JsonKey(unknownEnumValue: SearchMatchKind.title) SearchMatchKind matchKind, String snippet, bool verified, bool isPartial
});


$ArticleCardEntityCopyWith<$Res> get card;

}
/// @nodoc
class _$SearchResultEntityCopyWithImpl<$Res>
    implements $SearchResultEntityCopyWith<$Res> {
  _$SearchResultEntityCopyWithImpl(this._self, this._then);

  final SearchResultEntity _self;
  final $Res Function(SearchResultEntity) _then;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? card = null,Object? score = null,Object? matchKind = null,Object? snippet = null,Object? verified = null,Object? isPartial = null,}) {
  return _then(_self.copyWith(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as ArticleCardEntity,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,matchKind: null == matchKind ? _self.matchKind : matchKind // ignore: cast_nullable_to_non_nullable
as SearchMatchKind,snippet: null == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,isPartial: null == isPartial ? _self.isPartial : isPartial // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleCardEntityCopyWith<$Res> get card {
  
  return $ArticleCardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [SearchResultEntity].
extension SearchResultEntityPatterns on SearchResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _SearchResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ArticleCardEntity card,  int score, @JsonKey(unknownEnumValue: SearchMatchKind.title)  SearchMatchKind matchKind,  String snippet,  bool verified,  bool isPartial)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
return $default(_that.card,_that.score,_that.matchKind,_that.snippet,_that.verified,_that.isPartial);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ArticleCardEntity card,  int score, @JsonKey(unknownEnumValue: SearchMatchKind.title)  SearchMatchKind matchKind,  String snippet,  bool verified,  bool isPartial)  $default,) {final _that = this;
switch (_that) {
case _SearchResultEntity():
return $default(_that.card,_that.score,_that.matchKind,_that.snippet,_that.verified,_that.isPartial);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ArticleCardEntity card,  int score, @JsonKey(unknownEnumValue: SearchMatchKind.title)  SearchMatchKind matchKind,  String snippet,  bool verified,  bool isPartial)?  $default,) {final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
return $default(_that.card,_that.score,_that.matchKind,_that.snippet,_that.verified,_that.isPartial);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchResultEntity implements SearchResultEntity {
  const _SearchResultEntity({required this.card, this.score = 0, @JsonKey(unknownEnumValue: SearchMatchKind.title) this.matchKind = SearchMatchKind.title, this.snippet = '', this.verified = false, this.isPartial = false});
  factory _SearchResultEntity.fromJson(Map<String, dynamic> json) => _$SearchResultEntityFromJson(json);

@override final  ArticleCardEntity card;
@override@JsonKey() final  int score;
@override@JsonKey(unknownEnumValue: SearchMatchKind.title) final  SearchMatchKind matchKind;
@override@JsonKey() final  String snippet;
@override@JsonKey() final  bool verified;
@override@JsonKey() final  bool isPartial;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultEntityCopyWith<_SearchResultEntity> get copyWith => __$SearchResultEntityCopyWithImpl<_SearchResultEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResultEntity&&(identical(other.card, card) || other.card == card)&&(identical(other.score, score) || other.score == score)&&(identical(other.matchKind, matchKind) || other.matchKind == matchKind)&&(identical(other.snippet, snippet) || other.snippet == snippet)&&(identical(other.verified, verified) || other.verified == verified)&&(identical(other.isPartial, isPartial) || other.isPartial == isPartial));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,card,score,matchKind,snippet,verified,isPartial);

@override
String toString() {
  return 'SearchResultEntity(card: $card, score: $score, matchKind: $matchKind, snippet: $snippet, verified: $verified, isPartial: $isPartial)';
}


}

/// @nodoc
abstract mixin class _$SearchResultEntityCopyWith<$Res> implements $SearchResultEntityCopyWith<$Res> {
  factory _$SearchResultEntityCopyWith(_SearchResultEntity value, $Res Function(_SearchResultEntity) _then) = __$SearchResultEntityCopyWithImpl;
@override @useResult
$Res call({
 ArticleCardEntity card, int score,@JsonKey(unknownEnumValue: SearchMatchKind.title) SearchMatchKind matchKind, String snippet, bool verified, bool isPartial
});


@override $ArticleCardEntityCopyWith<$Res> get card;

}
/// @nodoc
class __$SearchResultEntityCopyWithImpl<$Res>
    implements _$SearchResultEntityCopyWith<$Res> {
  __$SearchResultEntityCopyWithImpl(this._self, this._then);

  final _SearchResultEntity _self;
  final $Res Function(_SearchResultEntity) _then;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? card = null,Object? score = null,Object? matchKind = null,Object? snippet = null,Object? verified = null,Object? isPartial = null,}) {
  return _then(_SearchResultEntity(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as ArticleCardEntity,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,matchKind: null == matchKind ? _self.matchKind : matchKind // ignore: cast_nullable_to_non_nullable
as SearchMatchKind,snippet: null == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,isPartial: null == isPartial ? _self.isPartial : isPartial // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleCardEntityCopyWith<$Res> get card {
  
  return $ArticleCardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// @nodoc
mixin _$SearchProgressEntity {

 int get done; int get total; int get urlsScanned; int get hits; int get errors; String? get currentTitle;
/// Create a copy of SearchProgressEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchProgressEntityCopyWith<SearchProgressEntity> get copyWith => _$SearchProgressEntityCopyWithImpl<SearchProgressEntity>(this as SearchProgressEntity, _$identity);

  /// Serializes this SearchProgressEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchProgressEntity&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&(identical(other.urlsScanned, urlsScanned) || other.urlsScanned == urlsScanned)&&(identical(other.hits, hits) || other.hits == hits)&&(identical(other.errors, errors) || other.errors == errors)&&(identical(other.currentTitle, currentTitle) || other.currentTitle == currentTitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,done,total,urlsScanned,hits,errors,currentTitle);

@override
String toString() {
  return 'SearchProgressEntity(done: $done, total: $total, urlsScanned: $urlsScanned, hits: $hits, errors: $errors, currentTitle: $currentTitle)';
}


}

/// @nodoc
abstract mixin class $SearchProgressEntityCopyWith<$Res>  {
  factory $SearchProgressEntityCopyWith(SearchProgressEntity value, $Res Function(SearchProgressEntity) _then) = _$SearchProgressEntityCopyWithImpl;
@useResult
$Res call({
 int done, int total, int urlsScanned, int hits, int errors, String? currentTitle
});




}
/// @nodoc
class _$SearchProgressEntityCopyWithImpl<$Res>
    implements $SearchProgressEntityCopyWith<$Res> {
  _$SearchProgressEntityCopyWithImpl(this._self, this._then);

  final SearchProgressEntity _self;
  final $Res Function(SearchProgressEntity) _then;

/// Create a copy of SearchProgressEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? done = null,Object? total = null,Object? urlsScanned = null,Object? hits = null,Object? errors = null,Object? currentTitle = freezed,}) {
  return _then(_self.copyWith(
done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,urlsScanned: null == urlsScanned ? _self.urlsScanned : urlsScanned // ignore: cast_nullable_to_non_nullable
as int,hits: null == hits ? _self.hits : hits // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as int,currentTitle: freezed == currentTitle ? _self.currentTitle : currentTitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchProgressEntity].
extension SearchProgressEntityPatterns on SearchProgressEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchProgressEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchProgressEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchProgressEntity value)  $default,){
final _that = this;
switch (_that) {
case _SearchProgressEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchProgressEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SearchProgressEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int done,  int total,  int urlsScanned,  int hits,  int errors,  String? currentTitle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchProgressEntity() when $default != null:
return $default(_that.done,_that.total,_that.urlsScanned,_that.hits,_that.errors,_that.currentTitle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int done,  int total,  int urlsScanned,  int hits,  int errors,  String? currentTitle)  $default,) {final _that = this;
switch (_that) {
case _SearchProgressEntity():
return $default(_that.done,_that.total,_that.urlsScanned,_that.hits,_that.errors,_that.currentTitle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int done,  int total,  int urlsScanned,  int hits,  int errors,  String? currentTitle)?  $default,) {final _that = this;
switch (_that) {
case _SearchProgressEntity() when $default != null:
return $default(_that.done,_that.total,_that.urlsScanned,_that.hits,_that.errors,_that.currentTitle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchProgressEntity extends SearchProgressEntity {
  const _SearchProgressEntity({this.done = 0, this.total = 0, this.urlsScanned = 0, this.hits = 0, this.errors = 0, this.currentTitle}): super._();
  factory _SearchProgressEntity.fromJson(Map<String, dynamic> json) => _$SearchProgressEntityFromJson(json);

@override@JsonKey() final  int done;
@override@JsonKey() final  int total;
@override@JsonKey() final  int urlsScanned;
@override@JsonKey() final  int hits;
@override@JsonKey() final  int errors;
@override final  String? currentTitle;

/// Create a copy of SearchProgressEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchProgressEntityCopyWith<_SearchProgressEntity> get copyWith => __$SearchProgressEntityCopyWithImpl<_SearchProgressEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchProgressEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchProgressEntity&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&(identical(other.urlsScanned, urlsScanned) || other.urlsScanned == urlsScanned)&&(identical(other.hits, hits) || other.hits == hits)&&(identical(other.errors, errors) || other.errors == errors)&&(identical(other.currentTitle, currentTitle) || other.currentTitle == currentTitle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,done,total,urlsScanned,hits,errors,currentTitle);

@override
String toString() {
  return 'SearchProgressEntity(done: $done, total: $total, urlsScanned: $urlsScanned, hits: $hits, errors: $errors, currentTitle: $currentTitle)';
}


}

/// @nodoc
abstract mixin class _$SearchProgressEntityCopyWith<$Res> implements $SearchProgressEntityCopyWith<$Res> {
  factory _$SearchProgressEntityCopyWith(_SearchProgressEntity value, $Res Function(_SearchProgressEntity) _then) = __$SearchProgressEntityCopyWithImpl;
@override @useResult
$Res call({
 int done, int total, int urlsScanned, int hits, int errors, String? currentTitle
});




}
/// @nodoc
class __$SearchProgressEntityCopyWithImpl<$Res>
    implements _$SearchProgressEntityCopyWith<$Res> {
  __$SearchProgressEntityCopyWithImpl(this._self, this._then);

  final _SearchProgressEntity _self;
  final $Res Function(_SearchProgressEntity) _then;

/// Create a copy of SearchProgressEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? done = null,Object? total = null,Object? urlsScanned = null,Object? hits = null,Object? errors = null,Object? currentTitle = freezed,}) {
  return _then(_SearchProgressEntity(
done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,urlsScanned: null == urlsScanned ? _self.urlsScanned : urlsScanned // ignore: cast_nullable_to_non_nullable
as int,hits: null == hits ? _self.hits : hits // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as int,currentTitle: freezed == currentTitle ? _self.currentTitle : currentTitle // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
