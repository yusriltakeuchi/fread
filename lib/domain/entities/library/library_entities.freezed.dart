// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'library_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FavoriteEntity {

 ArticleCardEntity get card; DateTime get savedAt; List<String> get tags; bool get hasOffline; DateTime? get lastOpenedAt;
/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteEntityCopyWith<FavoriteEntity> get copyWith => _$FavoriteEntityCopyWithImpl<FavoriteEntity>(this as FavoriteEntity, _$identity);

  /// Serializes this FavoriteEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteEntity&&(identical(other.card, card) || other.card == card)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.hasOffline, hasOffline) || other.hasOffline == hasOffline)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,card,savedAt,const DeepCollectionEquality().hash(tags),hasOffline,lastOpenedAt);

@override
String toString() {
  return 'FavoriteEntity(card: $card, savedAt: $savedAt, tags: $tags, hasOffline: $hasOffline, lastOpenedAt: $lastOpenedAt)';
}


}

/// @nodoc
abstract mixin class $FavoriteEntityCopyWith<$Res>  {
  factory $FavoriteEntityCopyWith(FavoriteEntity value, $Res Function(FavoriteEntity) _then) = _$FavoriteEntityCopyWithImpl;
@useResult
$Res call({
 ArticleCardEntity card, DateTime savedAt, List<String> tags, bool hasOffline, DateTime? lastOpenedAt
});


$ArticleCardEntityCopyWith<$Res> get card;

}
/// @nodoc
class _$FavoriteEntityCopyWithImpl<$Res>
    implements $FavoriteEntityCopyWith<$Res> {
  _$FavoriteEntityCopyWithImpl(this._self, this._then);

  final FavoriteEntity _self;
  final $Res Function(FavoriteEntity) _then;

/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? card = null,Object? savedAt = null,Object? tags = null,Object? hasOffline = null,Object? lastOpenedAt = freezed,}) {
  return _then(_self.copyWith(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as ArticleCardEntity,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,hasOffline: null == hasOffline ? _self.hasOffline : hasOffline // ignore: cast_nullable_to_non_nullable
as bool,lastOpenedAt: freezed == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleCardEntityCopyWith<$Res> get card {
  
  return $ArticleCardEntityCopyWith<$Res>(_self.card, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [FavoriteEntity].
extension FavoriteEntityPatterns on FavoriteEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteEntity value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteEntity value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ArticleCardEntity card,  DateTime savedAt,  List<String> tags,  bool hasOffline,  DateTime? lastOpenedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
return $default(_that.card,_that.savedAt,_that.tags,_that.hasOffline,_that.lastOpenedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ArticleCardEntity card,  DateTime savedAt,  List<String> tags,  bool hasOffline,  DateTime? lastOpenedAt)  $default,) {final _that = this;
switch (_that) {
case _FavoriteEntity():
return $default(_that.card,_that.savedAt,_that.tags,_that.hasOffline,_that.lastOpenedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ArticleCardEntity card,  DateTime savedAt,  List<String> tags,  bool hasOffline,  DateTime? lastOpenedAt)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteEntity() when $default != null:
return $default(_that.card,_that.savedAt,_that.tags,_that.hasOffline,_that.lastOpenedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavoriteEntity implements FavoriteEntity {
  const _FavoriteEntity({required this.card, required this.savedAt, final  List<String> tags = const <String>[], this.hasOffline = false, this.lastOpenedAt}): _tags = tags;
  factory _FavoriteEntity.fromJson(Map<String, dynamic> json) => _$FavoriteEntityFromJson(json);

@override final  ArticleCardEntity card;
@override final  DateTime savedAt;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  bool hasOffline;
@override final  DateTime? lastOpenedAt;

/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteEntityCopyWith<_FavoriteEntity> get copyWith => __$FavoriteEntityCopyWithImpl<_FavoriteEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoriteEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteEntity&&(identical(other.card, card) || other.card == card)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.hasOffline, hasOffline) || other.hasOffline == hasOffline)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,card,savedAt,const DeepCollectionEquality().hash(_tags),hasOffline,lastOpenedAt);

@override
String toString() {
  return 'FavoriteEntity(card: $card, savedAt: $savedAt, tags: $tags, hasOffline: $hasOffline, lastOpenedAt: $lastOpenedAt)';
}


}

/// @nodoc
abstract mixin class _$FavoriteEntityCopyWith<$Res> implements $FavoriteEntityCopyWith<$Res> {
  factory _$FavoriteEntityCopyWith(_FavoriteEntity value, $Res Function(_FavoriteEntity) _then) = __$FavoriteEntityCopyWithImpl;
@override @useResult
$Res call({
 ArticleCardEntity card, DateTime savedAt, List<String> tags, bool hasOffline, DateTime? lastOpenedAt
});


@override $ArticleCardEntityCopyWith<$Res> get card;

}
/// @nodoc
class __$FavoriteEntityCopyWithImpl<$Res>
    implements _$FavoriteEntityCopyWith<$Res> {
  __$FavoriteEntityCopyWithImpl(this._self, this._then);

  final _FavoriteEntity _self;
  final $Res Function(_FavoriteEntity) _then;

/// Create a copy of FavoriteEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? card = null,Object? savedAt = null,Object? tags = null,Object? hasOffline = null,Object? lastOpenedAt = freezed,}) {
  return _then(_FavoriteEntity(
card: null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as ArticleCardEntity,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,hasOffline: null == hasOffline ? _self.hasOffline : hasOffline // ignore: cast_nullable_to_non_nullable
as bool,lastOpenedAt: freezed == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of FavoriteEntity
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
mixin _$OfflineArticleEntity {

 String get slug; String get title; String get canonicalUrl; String get directory; DateTime get savedAt; DateTime? get updatedAt; DateTime? get lastOpenedAt; int get imageCount; int get sizeBytes; String get mirrorId; bool get partial; String get contentHash;
/// Create a copy of OfflineArticleEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineArticleEntityCopyWith<OfflineArticleEntity> get copyWith => _$OfflineArticleEntityCopyWithImpl<OfflineArticleEntity>(this as OfflineArticleEntity, _$identity);

  /// Serializes this OfflineArticleEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineArticleEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.canonicalUrl, canonicalUrl) || other.canonicalUrl == canonicalUrl)&&(identical(other.directory, directory) || other.directory == directory)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt)&&(identical(other.imageCount, imageCount) || other.imageCount == imageCount)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId)&&(identical(other.partial, partial) || other.partial == partial)&&(identical(other.contentHash, contentHash) || other.contentHash == contentHash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,title,canonicalUrl,directory,savedAt,updatedAt,lastOpenedAt,imageCount,sizeBytes,mirrorId,partial,contentHash);

@override
String toString() {
  return 'OfflineArticleEntity(slug: $slug, title: $title, canonicalUrl: $canonicalUrl, directory: $directory, savedAt: $savedAt, updatedAt: $updatedAt, lastOpenedAt: $lastOpenedAt, imageCount: $imageCount, sizeBytes: $sizeBytes, mirrorId: $mirrorId, partial: $partial, contentHash: $contentHash)';
}


}

/// @nodoc
abstract mixin class $OfflineArticleEntityCopyWith<$Res>  {
  factory $OfflineArticleEntityCopyWith(OfflineArticleEntity value, $Res Function(OfflineArticleEntity) _then) = _$OfflineArticleEntityCopyWithImpl;
@useResult
$Res call({
 String slug, String title, String canonicalUrl, String directory, DateTime savedAt, DateTime? updatedAt, DateTime? lastOpenedAt, int imageCount, int sizeBytes, String mirrorId, bool partial, String contentHash
});




}
/// @nodoc
class _$OfflineArticleEntityCopyWithImpl<$Res>
    implements $OfflineArticleEntityCopyWith<$Res> {
  _$OfflineArticleEntityCopyWithImpl(this._self, this._then);

  final OfflineArticleEntity _self;
  final $Res Function(OfflineArticleEntity) _then;

/// Create a copy of OfflineArticleEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? title = null,Object? canonicalUrl = null,Object? directory = null,Object? savedAt = null,Object? updatedAt = freezed,Object? lastOpenedAt = freezed,Object? imageCount = null,Object? sizeBytes = null,Object? mirrorId = null,Object? partial = null,Object? contentHash = null,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,canonicalUrl: null == canonicalUrl ? _self.canonicalUrl : canonicalUrl // ignore: cast_nullable_to_non_nullable
as String,directory: null == directory ? _self.directory : directory // ignore: cast_nullable_to_non_nullable
as String,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOpenedAt: freezed == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageCount: null == imageCount ? _self.imageCount : imageCount // ignore: cast_nullable_to_non_nullable
as int,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,mirrorId: null == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String,partial: null == partial ? _self.partial : partial // ignore: cast_nullable_to_non_nullable
as bool,contentHash: null == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [OfflineArticleEntity].
extension OfflineArticleEntityPatterns on OfflineArticleEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfflineArticleEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfflineArticleEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfflineArticleEntity value)  $default,){
final _that = this;
switch (_that) {
case _OfflineArticleEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfflineArticleEntity value)?  $default,){
final _that = this;
switch (_that) {
case _OfflineArticleEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String title,  String canonicalUrl,  String directory,  DateTime savedAt,  DateTime? updatedAt,  DateTime? lastOpenedAt,  int imageCount,  int sizeBytes,  String mirrorId,  bool partial,  String contentHash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfflineArticleEntity() when $default != null:
return $default(_that.slug,_that.title,_that.canonicalUrl,_that.directory,_that.savedAt,_that.updatedAt,_that.lastOpenedAt,_that.imageCount,_that.sizeBytes,_that.mirrorId,_that.partial,_that.contentHash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String title,  String canonicalUrl,  String directory,  DateTime savedAt,  DateTime? updatedAt,  DateTime? lastOpenedAt,  int imageCount,  int sizeBytes,  String mirrorId,  bool partial,  String contentHash)  $default,) {final _that = this;
switch (_that) {
case _OfflineArticleEntity():
return $default(_that.slug,_that.title,_that.canonicalUrl,_that.directory,_that.savedAt,_that.updatedAt,_that.lastOpenedAt,_that.imageCount,_that.sizeBytes,_that.mirrorId,_that.partial,_that.contentHash);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String title,  String canonicalUrl,  String directory,  DateTime savedAt,  DateTime? updatedAt,  DateTime? lastOpenedAt,  int imageCount,  int sizeBytes,  String mirrorId,  bool partial,  String contentHash)?  $default,) {final _that = this;
switch (_that) {
case _OfflineArticleEntity() when $default != null:
return $default(_that.slug,_that.title,_that.canonicalUrl,_that.directory,_that.savedAt,_that.updatedAt,_that.lastOpenedAt,_that.imageCount,_that.sizeBytes,_that.mirrorId,_that.partial,_that.contentHash);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OfflineArticleEntity implements OfflineArticleEntity {
  const _OfflineArticleEntity({required this.slug, required this.title, required this.canonicalUrl, required this.directory, required this.savedAt, this.updatedAt, this.lastOpenedAt, this.imageCount = 0, this.sizeBytes = 0, this.mirrorId = 'freedium', this.partial = false, this.contentHash = ''});
  factory _OfflineArticleEntity.fromJson(Map<String, dynamic> json) => _$OfflineArticleEntityFromJson(json);

@override final  String slug;
@override final  String title;
@override final  String canonicalUrl;
@override final  String directory;
@override final  DateTime savedAt;
@override final  DateTime? updatedAt;
@override final  DateTime? lastOpenedAt;
@override@JsonKey() final  int imageCount;
@override@JsonKey() final  int sizeBytes;
@override@JsonKey() final  String mirrorId;
@override@JsonKey() final  bool partial;
@override@JsonKey() final  String contentHash;

/// Create a copy of OfflineArticleEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineArticleEntityCopyWith<_OfflineArticleEntity> get copyWith => __$OfflineArticleEntityCopyWithImpl<_OfflineArticleEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfflineArticleEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineArticleEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.canonicalUrl, canonicalUrl) || other.canonicalUrl == canonicalUrl)&&(identical(other.directory, directory) || other.directory == directory)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt)&&(identical(other.imageCount, imageCount) || other.imageCount == imageCount)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId)&&(identical(other.partial, partial) || other.partial == partial)&&(identical(other.contentHash, contentHash) || other.contentHash == contentHash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,title,canonicalUrl,directory,savedAt,updatedAt,lastOpenedAt,imageCount,sizeBytes,mirrorId,partial,contentHash);

@override
String toString() {
  return 'OfflineArticleEntity(slug: $slug, title: $title, canonicalUrl: $canonicalUrl, directory: $directory, savedAt: $savedAt, updatedAt: $updatedAt, lastOpenedAt: $lastOpenedAt, imageCount: $imageCount, sizeBytes: $sizeBytes, mirrorId: $mirrorId, partial: $partial, contentHash: $contentHash)';
}


}

/// @nodoc
abstract mixin class _$OfflineArticleEntityCopyWith<$Res> implements $OfflineArticleEntityCopyWith<$Res> {
  factory _$OfflineArticleEntityCopyWith(_OfflineArticleEntity value, $Res Function(_OfflineArticleEntity) _then) = __$OfflineArticleEntityCopyWithImpl;
@override @useResult
$Res call({
 String slug, String title, String canonicalUrl, String directory, DateTime savedAt, DateTime? updatedAt, DateTime? lastOpenedAt, int imageCount, int sizeBytes, String mirrorId, bool partial, String contentHash
});




}
/// @nodoc
class __$OfflineArticleEntityCopyWithImpl<$Res>
    implements _$OfflineArticleEntityCopyWith<$Res> {
  __$OfflineArticleEntityCopyWithImpl(this._self, this._then);

  final _OfflineArticleEntity _self;
  final $Res Function(_OfflineArticleEntity) _then;

/// Create a copy of OfflineArticleEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? title = null,Object? canonicalUrl = null,Object? directory = null,Object? savedAt = null,Object? updatedAt = freezed,Object? lastOpenedAt = freezed,Object? imageCount = null,Object? sizeBytes = null,Object? mirrorId = null,Object? partial = null,Object? contentHash = null,}) {
  return _then(_OfflineArticleEntity(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,canonicalUrl: null == canonicalUrl ? _self.canonicalUrl : canonicalUrl // ignore: cast_nullable_to_non_nullable
as String,directory: null == directory ? _self.directory : directory // ignore: cast_nullable_to_non_nullable
as String,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOpenedAt: freezed == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageCount: null == imageCount ? _self.imageCount : imageCount // ignore: cast_nullable_to_non_nullable
as int,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,mirrorId: null == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String,partial: null == partial ? _self.partial : partial // ignore: cast_nullable_to_non_nullable
as bool,contentHash: null == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HistoryEntryEntity {

 String get slug; String get title; String get url; DateTime get readAt; double get progress;@JsonKey(unknownEnumValue: ArticleSource.unknown) ArticleSource get source; String? get coverUrl; String? get mirrorId;
/// Create a copy of HistoryEntryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryEntryEntityCopyWith<HistoryEntryEntity> get copyWith => _$HistoryEntryEntityCopyWithImpl<HistoryEntryEntity>(this as HistoryEntryEntity, _$identity);

  /// Serializes this HistoryEntryEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryEntryEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.source, source) || other.source == source)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,title,url,readAt,progress,source,coverUrl,mirrorId);

@override
String toString() {
  return 'HistoryEntryEntity(slug: $slug, title: $title, url: $url, readAt: $readAt, progress: $progress, source: $source, coverUrl: $coverUrl, mirrorId: $mirrorId)';
}


}

/// @nodoc
abstract mixin class $HistoryEntryEntityCopyWith<$Res>  {
  factory $HistoryEntryEntityCopyWith(HistoryEntryEntity value, $Res Function(HistoryEntryEntity) _then) = _$HistoryEntryEntityCopyWithImpl;
@useResult
$Res call({
 String slug, String title, String url, DateTime readAt, double progress,@JsonKey(unknownEnumValue: ArticleSource.unknown) ArticleSource source, String? coverUrl, String? mirrorId
});




}
/// @nodoc
class _$HistoryEntryEntityCopyWithImpl<$Res>
    implements $HistoryEntryEntityCopyWith<$Res> {
  _$HistoryEntryEntityCopyWithImpl(this._self, this._then);

  final HistoryEntryEntity _self;
  final $Res Function(HistoryEntryEntity) _then;

/// Create a copy of HistoryEntryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? title = null,Object? url = null,Object? readAt = null,Object? progress = null,Object? source = null,Object? coverUrl = freezed,Object? mirrorId = freezed,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,readAt: null == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ArticleSource,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,mirrorId: freezed == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryEntryEntity].
extension HistoryEntryEntityPatterns on HistoryEntryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryEntryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryEntryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryEntryEntity value)  $default,){
final _that = this;
switch (_that) {
case _HistoryEntryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryEntryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryEntryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String title,  String url,  DateTime readAt,  double progress, @JsonKey(unknownEnumValue: ArticleSource.unknown)  ArticleSource source,  String? coverUrl,  String? mirrorId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryEntryEntity() when $default != null:
return $default(_that.slug,_that.title,_that.url,_that.readAt,_that.progress,_that.source,_that.coverUrl,_that.mirrorId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String title,  String url,  DateTime readAt,  double progress, @JsonKey(unknownEnumValue: ArticleSource.unknown)  ArticleSource source,  String? coverUrl,  String? mirrorId)  $default,) {final _that = this;
switch (_that) {
case _HistoryEntryEntity():
return $default(_that.slug,_that.title,_that.url,_that.readAt,_that.progress,_that.source,_that.coverUrl,_that.mirrorId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String title,  String url,  DateTime readAt,  double progress, @JsonKey(unknownEnumValue: ArticleSource.unknown)  ArticleSource source,  String? coverUrl,  String? mirrorId)?  $default,) {final _that = this;
switch (_that) {
case _HistoryEntryEntity() when $default != null:
return $default(_that.slug,_that.title,_that.url,_that.readAt,_that.progress,_that.source,_that.coverUrl,_that.mirrorId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HistoryEntryEntity implements HistoryEntryEntity {
  const _HistoryEntryEntity({required this.slug, required this.title, required this.url, required this.readAt, this.progress = 0.0, @JsonKey(unknownEnumValue: ArticleSource.unknown) this.source = ArticleSource.unknown, this.coverUrl, this.mirrorId});
  factory _HistoryEntryEntity.fromJson(Map<String, dynamic> json) => _$HistoryEntryEntityFromJson(json);

@override final  String slug;
@override final  String title;
@override final  String url;
@override final  DateTime readAt;
@override@JsonKey() final  double progress;
@override@JsonKey(unknownEnumValue: ArticleSource.unknown) final  ArticleSource source;
@override final  String? coverUrl;
@override final  String? mirrorId;

/// Create a copy of HistoryEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryEntryEntityCopyWith<_HistoryEntryEntity> get copyWith => __$HistoryEntryEntityCopyWithImpl<_HistoryEntryEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HistoryEntryEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryEntryEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.source, source) || other.source == source)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,title,url,readAt,progress,source,coverUrl,mirrorId);

@override
String toString() {
  return 'HistoryEntryEntity(slug: $slug, title: $title, url: $url, readAt: $readAt, progress: $progress, source: $source, coverUrl: $coverUrl, mirrorId: $mirrorId)';
}


}

/// @nodoc
abstract mixin class _$HistoryEntryEntityCopyWith<$Res> implements $HistoryEntryEntityCopyWith<$Res> {
  factory _$HistoryEntryEntityCopyWith(_HistoryEntryEntity value, $Res Function(_HistoryEntryEntity) _then) = __$HistoryEntryEntityCopyWithImpl;
@override @useResult
$Res call({
 String slug, String title, String url, DateTime readAt, double progress,@JsonKey(unknownEnumValue: ArticleSource.unknown) ArticleSource source, String? coverUrl, String? mirrorId
});




}
/// @nodoc
class __$HistoryEntryEntityCopyWithImpl<$Res>
    implements _$HistoryEntryEntityCopyWith<$Res> {
  __$HistoryEntryEntityCopyWithImpl(this._self, this._then);

  final _HistoryEntryEntity _self;
  final $Res Function(_HistoryEntryEntity) _then;

/// Create a copy of HistoryEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? title = null,Object? url = null,Object? readAt = null,Object? progress = null,Object? source = null,Object? coverUrl = freezed,Object? mirrorId = freezed,}) {
  return _then(_HistoryEntryEntity(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,readAt: null == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ArticleSource,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,mirrorId: freezed == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
