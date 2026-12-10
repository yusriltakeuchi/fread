// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'article_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArticleImageEntity {

 String get url; String get fullUrl; String get alt; String get caption; String get anchor; String? get localPath;
/// Create a copy of ArticleImageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleImageEntityCopyWith<ArticleImageEntity> get copyWith => _$ArticleImageEntityCopyWithImpl<ArticleImageEntity>(this as ArticleImageEntity, _$identity);

  /// Serializes this ArticleImageEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleImageEntity&&(identical(other.url, url) || other.url == url)&&(identical(other.fullUrl, fullUrl) || other.fullUrl == fullUrl)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.anchor, anchor) || other.anchor == anchor)&&(identical(other.localPath, localPath) || other.localPath == localPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,fullUrl,alt,caption,anchor,localPath);

@override
String toString() {
  return 'ArticleImageEntity(url: $url, fullUrl: $fullUrl, alt: $alt, caption: $caption, anchor: $anchor, localPath: $localPath)';
}


}

/// @nodoc
abstract mixin class $ArticleImageEntityCopyWith<$Res>  {
  factory $ArticleImageEntityCopyWith(ArticleImageEntity value, $Res Function(ArticleImageEntity) _then) = _$ArticleImageEntityCopyWithImpl;
@useResult
$Res call({
 String url, String fullUrl, String alt, String caption, String anchor, String? localPath
});




}
/// @nodoc
class _$ArticleImageEntityCopyWithImpl<$Res>
    implements $ArticleImageEntityCopyWith<$Res> {
  _$ArticleImageEntityCopyWithImpl(this._self, this._then);

  final ArticleImageEntity _self;
  final $Res Function(ArticleImageEntity) _then;

/// Create a copy of ArticleImageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,Object? fullUrl = null,Object? alt = null,Object? caption = null,Object? anchor = null,Object? localPath = freezed,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,fullUrl: null == fullUrl ? _self.fullUrl : fullUrl // ignore: cast_nullable_to_non_nullable
as String,alt: null == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,anchor: null == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArticleImageEntity].
extension ArticleImageEntityPatterns on ArticleImageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleImageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleImageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleImageEntity value)  $default,){
final _that = this;
switch (_that) {
case _ArticleImageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleImageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleImageEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String url,  String fullUrl,  String alt,  String caption,  String anchor,  String? localPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleImageEntity() when $default != null:
return $default(_that.url,_that.fullUrl,_that.alt,_that.caption,_that.anchor,_that.localPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String url,  String fullUrl,  String alt,  String caption,  String anchor,  String? localPath)  $default,) {final _that = this;
switch (_that) {
case _ArticleImageEntity():
return $default(_that.url,_that.fullUrl,_that.alt,_that.caption,_that.anchor,_that.localPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String url,  String fullUrl,  String alt,  String caption,  String anchor,  String? localPath)?  $default,) {final _that = this;
switch (_that) {
case _ArticleImageEntity() when $default != null:
return $default(_that.url,_that.fullUrl,_that.alt,_that.caption,_that.anchor,_that.localPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleImageEntity implements ArticleImageEntity {
  const _ArticleImageEntity({required this.url, required this.fullUrl, this.alt = '', this.caption = '', this.anchor = '', this.localPath});
  factory _ArticleImageEntity.fromJson(Map<String, dynamic> json) => _$ArticleImageEntityFromJson(json);

@override final  String url;
@override final  String fullUrl;
@override@JsonKey() final  String alt;
@override@JsonKey() final  String caption;
@override@JsonKey() final  String anchor;
@override final  String? localPath;

/// Create a copy of ArticleImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleImageEntityCopyWith<_ArticleImageEntity> get copyWith => __$ArticleImageEntityCopyWithImpl<_ArticleImageEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleImageEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleImageEntity&&(identical(other.url, url) || other.url == url)&&(identical(other.fullUrl, fullUrl) || other.fullUrl == fullUrl)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.caption, caption) || other.caption == caption)&&(identical(other.anchor, anchor) || other.anchor == anchor)&&(identical(other.localPath, localPath) || other.localPath == localPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url,fullUrl,alt,caption,anchor,localPath);

@override
String toString() {
  return 'ArticleImageEntity(url: $url, fullUrl: $fullUrl, alt: $alt, caption: $caption, anchor: $anchor, localPath: $localPath)';
}


}

/// @nodoc
abstract mixin class _$ArticleImageEntityCopyWith<$Res> implements $ArticleImageEntityCopyWith<$Res> {
  factory _$ArticleImageEntityCopyWith(_ArticleImageEntity value, $Res Function(_ArticleImageEntity) _then) = __$ArticleImageEntityCopyWithImpl;
@override @useResult
$Res call({
 String url, String fullUrl, String alt, String caption, String anchor, String? localPath
});




}
/// @nodoc
class __$ArticleImageEntityCopyWithImpl<$Res>
    implements _$ArticleImageEntityCopyWith<$Res> {
  __$ArticleImageEntityCopyWithImpl(this._self, this._then);

  final _ArticleImageEntity _self;
  final $Res Function(_ArticleImageEntity) _then;

/// Create a copy of ArticleImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,Object? fullUrl = null,Object? alt = null,Object? caption = null,Object? anchor = null,Object? localPath = freezed,}) {
  return _then(_ArticleImageEntity(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,fullUrl: null == fullUrl ? _self.fullUrl : fullUrl // ignore: cast_nullable_to_non_nullable
as String,alt: null == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String,caption: null == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String,anchor: null == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TocEntryEntity {

 String get id; String get label; int get level;
/// Create a copy of TocEntryEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TocEntryEntityCopyWith<TocEntryEntity> get copyWith => _$TocEntryEntityCopyWithImpl<TocEntryEntity>(this as TocEntryEntity, _$identity);

  /// Serializes this TocEntryEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TocEntryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,label,level);

@override
String toString() {
  return 'TocEntryEntity(id: $id, label: $label, level: $level)';
}


}

/// @nodoc
abstract mixin class $TocEntryEntityCopyWith<$Res>  {
  factory $TocEntryEntityCopyWith(TocEntryEntity value, $Res Function(TocEntryEntity) _then) = _$TocEntryEntityCopyWithImpl;
@useResult
$Res call({
 String id, String label, int level
});




}
/// @nodoc
class _$TocEntryEntityCopyWithImpl<$Res>
    implements $TocEntryEntityCopyWith<$Res> {
  _$TocEntryEntityCopyWithImpl(this._self, this._then);

  final TocEntryEntity _self;
  final $Res Function(TocEntryEntity) _then;

/// Create a copy of TocEntryEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? level = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TocEntryEntity].
extension TocEntryEntityPatterns on TocEntryEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TocEntryEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TocEntryEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TocEntryEntity value)  $default,){
final _that = this;
switch (_that) {
case _TocEntryEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TocEntryEntity value)?  $default,){
final _that = this;
switch (_that) {
case _TocEntryEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  int level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TocEntryEntity() when $default != null:
return $default(_that.id,_that.label,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  int level)  $default,) {final _that = this;
switch (_that) {
case _TocEntryEntity():
return $default(_that.id,_that.label,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  int level)?  $default,) {final _that = this;
switch (_that) {
case _TocEntryEntity() when $default != null:
return $default(_that.id,_that.label,_that.level);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TocEntryEntity implements TocEntryEntity {
  const _TocEntryEntity({required this.id, required this.label, this.level = 1});
  factory _TocEntryEntity.fromJson(Map<String, dynamic> json) => _$TocEntryEntityFromJson(json);

@override final  String id;
@override final  String label;
@override@JsonKey() final  int level;

/// Create a copy of TocEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TocEntryEntityCopyWith<_TocEntryEntity> get copyWith => __$TocEntryEntityCopyWithImpl<_TocEntryEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TocEntryEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TocEntryEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.level, level) || other.level == level));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,label,level);

@override
String toString() {
  return 'TocEntryEntity(id: $id, label: $label, level: $level)';
}


}

/// @nodoc
abstract mixin class _$TocEntryEntityCopyWith<$Res> implements $TocEntryEntityCopyWith<$Res> {
  factory _$TocEntryEntityCopyWith(_TocEntryEntity value, $Res Function(_TocEntryEntity) _then) = __$TocEntryEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, int level
});




}
/// @nodoc
class __$TocEntryEntityCopyWithImpl<$Res>
    implements _$TocEntryEntityCopyWith<$Res> {
  __$TocEntryEntityCopyWithImpl(this._self, this._then);

  final _TocEntryEntity _self;
  final $Res Function(_TocEntryEntity) _then;

/// Create a copy of TocEntryEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? level = null,}) {
  return _then(_TocEntryEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ArticleEntity {

 String get slug; String get title; String get subtitle; List<String> get authors; List<String> get authorAvatars; String get readingTime; DateTime? get publishedAt; DateTime? get updatedAt; String? get imageUrl; bool get isFree; String get markdown; String get html; List<TocEntryEntity> get tableOfContents; List<ArticleImageEntity> get images; String get url; String get freediumUrl; String get cacheStatus; String get mirrorId; DateTime get fetchedAt; String get contentHash;
/// Create a copy of ArticleEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleEntityCopyWith<ArticleEntity> get copyWith => _$ArticleEntityCopyWithImpl<ArticleEntity>(this as ArticleEntity, _$identity);

  /// Serializes this ArticleEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.authors, authors)&&const DeepCollectionEquality().equals(other.authorAvatars, authorAvatars)&&(identical(other.readingTime, readingTime) || other.readingTime == readingTime)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.markdown, markdown) || other.markdown == markdown)&&(identical(other.html, html) || other.html == html)&&const DeepCollectionEquality().equals(other.tableOfContents, tableOfContents)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.url, url) || other.url == url)&&(identical(other.freediumUrl, freediumUrl) || other.freediumUrl == freediumUrl)&&(identical(other.cacheStatus, cacheStatus) || other.cacheStatus == cacheStatus)&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.contentHash, contentHash) || other.contentHash == contentHash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,slug,title,subtitle,const DeepCollectionEquality().hash(authors),const DeepCollectionEquality().hash(authorAvatars),readingTime,publishedAt,updatedAt,imageUrl,isFree,markdown,html,const DeepCollectionEquality().hash(tableOfContents),const DeepCollectionEquality().hash(images),url,freediumUrl,cacheStatus,mirrorId,fetchedAt,contentHash]);

@override
String toString() {
  return 'ArticleEntity(slug: $slug, title: $title, subtitle: $subtitle, authors: $authors, authorAvatars: $authorAvatars, readingTime: $readingTime, publishedAt: $publishedAt, updatedAt: $updatedAt, imageUrl: $imageUrl, isFree: $isFree, markdown: $markdown, html: $html, tableOfContents: $tableOfContents, images: $images, url: $url, freediumUrl: $freediumUrl, cacheStatus: $cacheStatus, mirrorId: $mirrorId, fetchedAt: $fetchedAt, contentHash: $contentHash)';
}


}

/// @nodoc
abstract mixin class $ArticleEntityCopyWith<$Res>  {
  factory $ArticleEntityCopyWith(ArticleEntity value, $Res Function(ArticleEntity) _then) = _$ArticleEntityCopyWithImpl;
@useResult
$Res call({
 String slug, String title, String subtitle, List<String> authors, List<String> authorAvatars, String readingTime, DateTime? publishedAt, DateTime? updatedAt, String? imageUrl, bool isFree, String markdown, String html, List<TocEntryEntity> tableOfContents, List<ArticleImageEntity> images, String url, String freediumUrl, String cacheStatus, String mirrorId, DateTime fetchedAt, String contentHash
});




}
/// @nodoc
class _$ArticleEntityCopyWithImpl<$Res>
    implements $ArticleEntityCopyWith<$Res> {
  _$ArticleEntityCopyWithImpl(this._self, this._then);

  final ArticleEntity _self;
  final $Res Function(ArticleEntity) _then;

/// Create a copy of ArticleEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? title = null,Object? subtitle = null,Object? authors = null,Object? authorAvatars = null,Object? readingTime = null,Object? publishedAt = freezed,Object? updatedAt = freezed,Object? imageUrl = freezed,Object? isFree = null,Object? markdown = null,Object? html = null,Object? tableOfContents = null,Object? images = null,Object? url = null,Object? freediumUrl = null,Object? cacheStatus = null,Object? mirrorId = null,Object? fetchedAt = null,Object? contentHash = null,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,authors: null == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,authorAvatars: null == authorAvatars ? _self.authorAvatars : authorAvatars // ignore: cast_nullable_to_non_nullable
as List<String>,readingTime: null == readingTime ? _self.readingTime : readingTime // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isFree: null == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool,markdown: null == markdown ? _self.markdown : markdown // ignore: cast_nullable_to_non_nullable
as String,html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,tableOfContents: null == tableOfContents ? _self.tableOfContents : tableOfContents // ignore: cast_nullable_to_non_nullable
as List<TocEntryEntity>,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<ArticleImageEntity>,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,freediumUrl: null == freediumUrl ? _self.freediumUrl : freediumUrl // ignore: cast_nullable_to_non_nullable
as String,cacheStatus: null == cacheStatus ? _self.cacheStatus : cacheStatus // ignore: cast_nullable_to_non_nullable
as String,mirrorId: null == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,contentHash: null == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ArticleEntity].
extension ArticleEntityPatterns on ArticleEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleEntity value)  $default,){
final _that = this;
switch (_that) {
case _ArticleEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String title,  String subtitle,  List<String> authors,  List<String> authorAvatars,  String readingTime,  DateTime? publishedAt,  DateTime? updatedAt,  String? imageUrl,  bool isFree,  String markdown,  String html,  List<TocEntryEntity> tableOfContents,  List<ArticleImageEntity> images,  String url,  String freediumUrl,  String cacheStatus,  String mirrorId,  DateTime fetchedAt,  String contentHash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleEntity() when $default != null:
return $default(_that.slug,_that.title,_that.subtitle,_that.authors,_that.authorAvatars,_that.readingTime,_that.publishedAt,_that.updatedAt,_that.imageUrl,_that.isFree,_that.markdown,_that.html,_that.tableOfContents,_that.images,_that.url,_that.freediumUrl,_that.cacheStatus,_that.mirrorId,_that.fetchedAt,_that.contentHash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String title,  String subtitle,  List<String> authors,  List<String> authorAvatars,  String readingTime,  DateTime? publishedAt,  DateTime? updatedAt,  String? imageUrl,  bool isFree,  String markdown,  String html,  List<TocEntryEntity> tableOfContents,  List<ArticleImageEntity> images,  String url,  String freediumUrl,  String cacheStatus,  String mirrorId,  DateTime fetchedAt,  String contentHash)  $default,) {final _that = this;
switch (_that) {
case _ArticleEntity():
return $default(_that.slug,_that.title,_that.subtitle,_that.authors,_that.authorAvatars,_that.readingTime,_that.publishedAt,_that.updatedAt,_that.imageUrl,_that.isFree,_that.markdown,_that.html,_that.tableOfContents,_that.images,_that.url,_that.freediumUrl,_that.cacheStatus,_that.mirrorId,_that.fetchedAt,_that.contentHash);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String title,  String subtitle,  List<String> authors,  List<String> authorAvatars,  String readingTime,  DateTime? publishedAt,  DateTime? updatedAt,  String? imageUrl,  bool isFree,  String markdown,  String html,  List<TocEntryEntity> tableOfContents,  List<ArticleImageEntity> images,  String url,  String freediumUrl,  String cacheStatus,  String mirrorId,  DateTime fetchedAt,  String contentHash)?  $default,) {final _that = this;
switch (_that) {
case _ArticleEntity() when $default != null:
return $default(_that.slug,_that.title,_that.subtitle,_that.authors,_that.authorAvatars,_that.readingTime,_that.publishedAt,_that.updatedAt,_that.imageUrl,_that.isFree,_that.markdown,_that.html,_that.tableOfContents,_that.images,_that.url,_that.freediumUrl,_that.cacheStatus,_that.mirrorId,_that.fetchedAt,_that.contentHash);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleEntity extends ArticleEntity {
  const _ArticleEntity({required this.slug, required this.title, this.subtitle = '', final  List<String> authors = const <String>[], final  List<String> authorAvatars = const <String>[], this.readingTime = '', this.publishedAt, this.updatedAt, this.imageUrl, this.isFree = true, this.markdown = '', this.html = '', final  List<TocEntryEntity> tableOfContents = const <TocEntryEntity>[], final  List<ArticleImageEntity> images = const <ArticleImageEntity>[], this.url = '', required this.freediumUrl, this.cacheStatus = '', this.mirrorId = 'freedium', required this.fetchedAt, this.contentHash = ''}): _authors = authors,_authorAvatars = authorAvatars,_tableOfContents = tableOfContents,_images = images,super._();
  factory _ArticleEntity.fromJson(Map<String, dynamic> json) => _$ArticleEntityFromJson(json);

@override final  String slug;
@override final  String title;
@override@JsonKey() final  String subtitle;
 final  List<String> _authors;
@override@JsonKey() List<String> get authors {
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authors);
}

 final  List<String> _authorAvatars;
@override@JsonKey() List<String> get authorAvatars {
  if (_authorAvatars is EqualUnmodifiableListView) return _authorAvatars;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_authorAvatars);
}

@override@JsonKey() final  String readingTime;
@override final  DateTime? publishedAt;
@override final  DateTime? updatedAt;
@override final  String? imageUrl;
@override@JsonKey() final  bool isFree;
@override@JsonKey() final  String markdown;
@override@JsonKey() final  String html;
 final  List<TocEntryEntity> _tableOfContents;
@override@JsonKey() List<TocEntryEntity> get tableOfContents {
  if (_tableOfContents is EqualUnmodifiableListView) return _tableOfContents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tableOfContents);
}

 final  List<ArticleImageEntity> _images;
@override@JsonKey() List<ArticleImageEntity> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override@JsonKey() final  String url;
@override final  String freediumUrl;
@override@JsonKey() final  String cacheStatus;
@override@JsonKey() final  String mirrorId;
@override final  DateTime fetchedAt;
@override@JsonKey() final  String contentHash;

/// Create a copy of ArticleEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleEntityCopyWith<_ArticleEntity> get copyWith => __$ArticleEntityCopyWithImpl<_ArticleEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other._authors, _authors)&&const DeepCollectionEquality().equals(other._authorAvatars, _authorAvatars)&&(identical(other.readingTime, readingTime) || other.readingTime == readingTime)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isFree, isFree) || other.isFree == isFree)&&(identical(other.markdown, markdown) || other.markdown == markdown)&&(identical(other.html, html) || other.html == html)&&const DeepCollectionEquality().equals(other._tableOfContents, _tableOfContents)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.url, url) || other.url == url)&&(identical(other.freediumUrl, freediumUrl) || other.freediumUrl == freediumUrl)&&(identical(other.cacheStatus, cacheStatus) || other.cacheStatus == cacheStatus)&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.contentHash, contentHash) || other.contentHash == contentHash));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,slug,title,subtitle,const DeepCollectionEquality().hash(_authors),const DeepCollectionEquality().hash(_authorAvatars),readingTime,publishedAt,updatedAt,imageUrl,isFree,markdown,html,const DeepCollectionEquality().hash(_tableOfContents),const DeepCollectionEquality().hash(_images),url,freediumUrl,cacheStatus,mirrorId,fetchedAt,contentHash]);

@override
String toString() {
  return 'ArticleEntity(slug: $slug, title: $title, subtitle: $subtitle, authors: $authors, authorAvatars: $authorAvatars, readingTime: $readingTime, publishedAt: $publishedAt, updatedAt: $updatedAt, imageUrl: $imageUrl, isFree: $isFree, markdown: $markdown, html: $html, tableOfContents: $tableOfContents, images: $images, url: $url, freediumUrl: $freediumUrl, cacheStatus: $cacheStatus, mirrorId: $mirrorId, fetchedAt: $fetchedAt, contentHash: $contentHash)';
}


}

/// @nodoc
abstract mixin class _$ArticleEntityCopyWith<$Res> implements $ArticleEntityCopyWith<$Res> {
  factory _$ArticleEntityCopyWith(_ArticleEntity value, $Res Function(_ArticleEntity) _then) = __$ArticleEntityCopyWithImpl;
@override @useResult
$Res call({
 String slug, String title, String subtitle, List<String> authors, List<String> authorAvatars, String readingTime, DateTime? publishedAt, DateTime? updatedAt, String? imageUrl, bool isFree, String markdown, String html, List<TocEntryEntity> tableOfContents, List<ArticleImageEntity> images, String url, String freediumUrl, String cacheStatus, String mirrorId, DateTime fetchedAt, String contentHash
});




}
/// @nodoc
class __$ArticleEntityCopyWithImpl<$Res>
    implements _$ArticleEntityCopyWith<$Res> {
  __$ArticleEntityCopyWithImpl(this._self, this._then);

  final _ArticleEntity _self;
  final $Res Function(_ArticleEntity) _then;

/// Create a copy of ArticleEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? title = null,Object? subtitle = null,Object? authors = null,Object? authorAvatars = null,Object? readingTime = null,Object? publishedAt = freezed,Object? updatedAt = freezed,Object? imageUrl = freezed,Object? isFree = null,Object? markdown = null,Object? html = null,Object? tableOfContents = null,Object? images = null,Object? url = null,Object? freediumUrl = null,Object? cacheStatus = null,Object? mirrorId = null,Object? fetchedAt = null,Object? contentHash = null,}) {
  return _then(_ArticleEntity(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,authors: null == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>,authorAvatars: null == authorAvatars ? _self._authorAvatars : authorAvatars // ignore: cast_nullable_to_non_nullable
as List<String>,readingTime: null == readingTime ? _self.readingTime : readingTime // ignore: cast_nullable_to_non_nullable
as String,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isFree: null == isFree ? _self.isFree : isFree // ignore: cast_nullable_to_non_nullable
as bool,markdown: null == markdown ? _self.markdown : markdown // ignore: cast_nullable_to_non_nullable
as String,html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,tableOfContents: null == tableOfContents ? _self._tableOfContents : tableOfContents // ignore: cast_nullable_to_non_nullable
as List<TocEntryEntity>,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ArticleImageEntity>,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,freediumUrl: null == freediumUrl ? _self.freediumUrl : freediumUrl // ignore: cast_nullable_to_non_nullable
as String,cacheStatus: null == cacheStatus ? _self.cacheStatus : cacheStatus // ignore: cast_nullable_to_non_nullable
as String,mirrorId: null == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,contentHash: null == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
