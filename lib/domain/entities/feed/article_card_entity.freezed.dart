// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'article_card_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArticleCardEntity {

 String get slug; String get title; String get url; String get excerpt; String get creator; String get collection; int get readingTime; DateTime? get publishedAt; String? get imageUrl; String? get originalUrl; String get cardType;@JsonKey(unknownEnumValue: ArticleSource.unknown) ArticleSource get source;
/// Create a copy of ArticleCardEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleCardEntityCopyWith<ArticleCardEntity> get copyWith => _$ArticleCardEntityCopyWithImpl<ArticleCardEntity>(this as ArticleCardEntity, _$identity);

  /// Serializes this ArticleCardEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleCardEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.excerpt, excerpt) || other.excerpt == excerpt)&&(identical(other.creator, creator) || other.creator == creator)&&(identical(other.collection, collection) || other.collection == collection)&&(identical(other.readingTime, readingTime) || other.readingTime == readingTime)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,title,url,excerpt,creator,collection,readingTime,publishedAt,imageUrl,originalUrl,cardType,source);

@override
String toString() {
  return 'ArticleCardEntity(slug: $slug, title: $title, url: $url, excerpt: $excerpt, creator: $creator, collection: $collection, readingTime: $readingTime, publishedAt: $publishedAt, imageUrl: $imageUrl, originalUrl: $originalUrl, cardType: $cardType, source: $source)';
}


}

/// @nodoc
abstract mixin class $ArticleCardEntityCopyWith<$Res>  {
  factory $ArticleCardEntityCopyWith(ArticleCardEntity value, $Res Function(ArticleCardEntity) _then) = _$ArticleCardEntityCopyWithImpl;
@useResult
$Res call({
 String slug, String title, String url, String excerpt, String creator, String collection, int readingTime, DateTime? publishedAt, String? imageUrl, String? originalUrl, String cardType,@JsonKey(unknownEnumValue: ArticleSource.unknown) ArticleSource source
});




}
/// @nodoc
class _$ArticleCardEntityCopyWithImpl<$Res>
    implements $ArticleCardEntityCopyWith<$Res> {
  _$ArticleCardEntityCopyWithImpl(this._self, this._then);

  final ArticleCardEntity _self;
  final $Res Function(ArticleCardEntity) _then;

/// Create a copy of ArticleCardEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slug = null,Object? title = null,Object? url = null,Object? excerpt = null,Object? creator = null,Object? collection = null,Object? readingTime = null,Object? publishedAt = freezed,Object? imageUrl = freezed,Object? originalUrl = freezed,Object? cardType = null,Object? source = null,}) {
  return _then(_self.copyWith(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,excerpt: null == excerpt ? _self.excerpt : excerpt // ignore: cast_nullable_to_non_nullable
as String,creator: null == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String,collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as String,readingTime: null == readingTime ? _self.readingTime : readingTime // ignore: cast_nullable_to_non_nullable
as int,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,originalUrl: freezed == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String?,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ArticleSource,
  ));
}

}


/// Adds pattern-matching-related methods to [ArticleCardEntity].
extension ArticleCardEntityPatterns on ArticleCardEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleCardEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleCardEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleCardEntity value)  $default,){
final _that = this;
switch (_that) {
case _ArticleCardEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleCardEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleCardEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String slug,  String title,  String url,  String excerpt,  String creator,  String collection,  int readingTime,  DateTime? publishedAt,  String? imageUrl,  String? originalUrl,  String cardType, @JsonKey(unknownEnumValue: ArticleSource.unknown)  ArticleSource source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleCardEntity() when $default != null:
return $default(_that.slug,_that.title,_that.url,_that.excerpt,_that.creator,_that.collection,_that.readingTime,_that.publishedAt,_that.imageUrl,_that.originalUrl,_that.cardType,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String slug,  String title,  String url,  String excerpt,  String creator,  String collection,  int readingTime,  DateTime? publishedAt,  String? imageUrl,  String? originalUrl,  String cardType, @JsonKey(unknownEnumValue: ArticleSource.unknown)  ArticleSource source)  $default,) {final _that = this;
switch (_that) {
case _ArticleCardEntity():
return $default(_that.slug,_that.title,_that.url,_that.excerpt,_that.creator,_that.collection,_that.readingTime,_that.publishedAt,_that.imageUrl,_that.originalUrl,_that.cardType,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String slug,  String title,  String url,  String excerpt,  String creator,  String collection,  int readingTime,  DateTime? publishedAt,  String? imageUrl,  String? originalUrl,  String cardType, @JsonKey(unknownEnumValue: ArticleSource.unknown)  ArticleSource source)?  $default,) {final _that = this;
switch (_that) {
case _ArticleCardEntity() when $default != null:
return $default(_that.slug,_that.title,_that.url,_that.excerpt,_that.creator,_that.collection,_that.readingTime,_that.publishedAt,_that.imageUrl,_that.originalUrl,_that.cardType,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArticleCardEntity extends ArticleCardEntity {
  const _ArticleCardEntity({required this.slug, required this.title, required this.url, this.excerpt = '', this.creator = '', this.collection = '', this.readingTime = 0, this.publishedAt, this.imageUrl, this.originalUrl, this.cardType = 'standard', @JsonKey(unknownEnumValue: ArticleSource.unknown) this.source = ArticleSource.feed}): super._();
  factory _ArticleCardEntity.fromJson(Map<String, dynamic> json) => _$ArticleCardEntityFromJson(json);

@override final  String slug;
@override final  String title;
@override final  String url;
@override@JsonKey() final  String excerpt;
@override@JsonKey() final  String creator;
@override@JsonKey() final  String collection;
@override@JsonKey() final  int readingTime;
@override final  DateTime? publishedAt;
@override final  String? imageUrl;
@override final  String? originalUrl;
@override@JsonKey() final  String cardType;
@override@JsonKey(unknownEnumValue: ArticleSource.unknown) final  ArticleSource source;

/// Create a copy of ArticleCardEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleCardEntityCopyWith<_ArticleCardEntity> get copyWith => __$ArticleCardEntityCopyWithImpl<_ArticleCardEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleCardEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleCardEntity&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.excerpt, excerpt) || other.excerpt == excerpt)&&(identical(other.creator, creator) || other.creator == creator)&&(identical(other.collection, collection) || other.collection == collection)&&(identical(other.readingTime, readingTime) || other.readingTime == readingTime)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.originalUrl, originalUrl) || other.originalUrl == originalUrl)&&(identical(other.cardType, cardType) || other.cardType == cardType)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,slug,title,url,excerpt,creator,collection,readingTime,publishedAt,imageUrl,originalUrl,cardType,source);

@override
String toString() {
  return 'ArticleCardEntity(slug: $slug, title: $title, url: $url, excerpt: $excerpt, creator: $creator, collection: $collection, readingTime: $readingTime, publishedAt: $publishedAt, imageUrl: $imageUrl, originalUrl: $originalUrl, cardType: $cardType, source: $source)';
}


}

/// @nodoc
abstract mixin class _$ArticleCardEntityCopyWith<$Res> implements $ArticleCardEntityCopyWith<$Res> {
  factory _$ArticleCardEntityCopyWith(_ArticleCardEntity value, $Res Function(_ArticleCardEntity) _then) = __$ArticleCardEntityCopyWithImpl;
@override @useResult
$Res call({
 String slug, String title, String url, String excerpt, String creator, String collection, int readingTime, DateTime? publishedAt, String? imageUrl, String? originalUrl, String cardType,@JsonKey(unknownEnumValue: ArticleSource.unknown) ArticleSource source
});




}
/// @nodoc
class __$ArticleCardEntityCopyWithImpl<$Res>
    implements _$ArticleCardEntityCopyWith<$Res> {
  __$ArticleCardEntityCopyWithImpl(this._self, this._then);

  final _ArticleCardEntity _self;
  final $Res Function(_ArticleCardEntity) _then;

/// Create a copy of ArticleCardEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? title = null,Object? url = null,Object? excerpt = null,Object? creator = null,Object? collection = null,Object? readingTime = null,Object? publishedAt = freezed,Object? imageUrl = freezed,Object? originalUrl = freezed,Object? cardType = null,Object? source = null,}) {
  return _then(_ArticleCardEntity(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,excerpt: null == excerpt ? _self.excerpt : excerpt // ignore: cast_nullable_to_non_nullable
as String,creator: null == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as String,collection: null == collection ? _self.collection : collection // ignore: cast_nullable_to_non_nullable
as String,readingTime: null == readingTime ? _self.readingTime : readingTime // ignore: cast_nullable_to_non_nullable
as int,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,originalUrl: freezed == originalUrl ? _self.originalUrl : originalUrl // ignore: cast_nullable_to_non_nullable
as String?,cardType: null == cardType ? _self.cardType : cardType // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ArticleSource,
  ));
}


}

// dart format on
