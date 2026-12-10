// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'article_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ArticleData {

 String get target; ArticleEntity? get article; ArticleCardEntity? get card; bool get isFavorite; bool get hasOfflineCopy; bool get hasUpdateAvailable; bool get isDownloading; double get downloadProgress; Set<String> get attemptedMirrors; ArticleSource get source; double? get resumeProgress; String? get errorMessage; int get rateLimitSecondsRemaining; String? get webFallbackUrl; bool get canTryAnotherMirror;
/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleDataCopyWith<ArticleData> get copyWith => _$ArticleDataCopyWithImpl<ArticleData>(this as ArticleData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleData&&(identical(other.target, target) || other.target == target)&&(identical(other.article, article) || other.article == article)&&(identical(other.card, card) || other.card == card)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.hasOfflineCopy, hasOfflineCopy) || other.hasOfflineCopy == hasOfflineCopy)&&(identical(other.hasUpdateAvailable, hasUpdateAvailable) || other.hasUpdateAvailable == hasUpdateAvailable)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading)&&(identical(other.downloadProgress, downloadProgress) || other.downloadProgress == downloadProgress)&&const DeepCollectionEquality().equals(other.attemptedMirrors, attemptedMirrors)&&(identical(other.source, source) || other.source == source)&&(identical(other.resumeProgress, resumeProgress) || other.resumeProgress == resumeProgress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.rateLimitSecondsRemaining, rateLimitSecondsRemaining) || other.rateLimitSecondsRemaining == rateLimitSecondsRemaining)&&(identical(other.webFallbackUrl, webFallbackUrl) || other.webFallbackUrl == webFallbackUrl)&&(identical(other.canTryAnotherMirror, canTryAnotherMirror) || other.canTryAnotherMirror == canTryAnotherMirror));
}


@override
int get hashCode => Object.hash(runtimeType,target,article,card,isFavorite,hasOfflineCopy,hasUpdateAvailable,isDownloading,downloadProgress,const DeepCollectionEquality().hash(attemptedMirrors),source,resumeProgress,errorMessage,rateLimitSecondsRemaining,webFallbackUrl,canTryAnotherMirror);

@override
String toString() {
  return 'ArticleData(target: $target, article: $article, card: $card, isFavorite: $isFavorite, hasOfflineCopy: $hasOfflineCopy, hasUpdateAvailable: $hasUpdateAvailable, isDownloading: $isDownloading, downloadProgress: $downloadProgress, attemptedMirrors: $attemptedMirrors, source: $source, resumeProgress: $resumeProgress, errorMessage: $errorMessage, rateLimitSecondsRemaining: $rateLimitSecondsRemaining, webFallbackUrl: $webFallbackUrl, canTryAnotherMirror: $canTryAnotherMirror)';
}


}

/// @nodoc
abstract mixin class $ArticleDataCopyWith<$Res>  {
  factory $ArticleDataCopyWith(ArticleData value, $Res Function(ArticleData) _then) = _$ArticleDataCopyWithImpl;
@useResult
$Res call({
 String target, ArticleEntity? article, ArticleCardEntity? card, bool isFavorite, bool hasOfflineCopy, bool hasUpdateAvailable, bool isDownloading, double downloadProgress, Set<String> attemptedMirrors, ArticleSource source, double? resumeProgress, String? errorMessage, int rateLimitSecondsRemaining, String? webFallbackUrl, bool canTryAnotherMirror
});


$ArticleEntityCopyWith<$Res>? get article;$ArticleCardEntityCopyWith<$Res>? get card;

}
/// @nodoc
class _$ArticleDataCopyWithImpl<$Res>
    implements $ArticleDataCopyWith<$Res> {
  _$ArticleDataCopyWithImpl(this._self, this._then);

  final ArticleData _self;
  final $Res Function(ArticleData) _then;

/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? target = null,Object? article = freezed,Object? card = freezed,Object? isFavorite = null,Object? hasOfflineCopy = null,Object? hasUpdateAvailable = null,Object? isDownloading = null,Object? downloadProgress = null,Object? attemptedMirrors = null,Object? source = null,Object? resumeProgress = freezed,Object? errorMessage = freezed,Object? rateLimitSecondsRemaining = null,Object? webFallbackUrl = freezed,Object? canTryAnotherMirror = null,}) {
  return _then(_self.copyWith(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,article: freezed == article ? _self.article : article // ignore: cast_nullable_to_non_nullable
as ArticleEntity?,card: freezed == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as ArticleCardEntity?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,hasOfflineCopy: null == hasOfflineCopy ? _self.hasOfflineCopy : hasOfflineCopy // ignore: cast_nullable_to_non_nullable
as bool,hasUpdateAvailable: null == hasUpdateAvailable ? _self.hasUpdateAvailable : hasUpdateAvailable // ignore: cast_nullable_to_non_nullable
as bool,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,downloadProgress: null == downloadProgress ? _self.downloadProgress : downloadProgress // ignore: cast_nullable_to_non_nullable
as double,attemptedMirrors: null == attemptedMirrors ? _self.attemptedMirrors : attemptedMirrors // ignore: cast_nullable_to_non_nullable
as Set<String>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ArticleSource,resumeProgress: freezed == resumeProgress ? _self.resumeProgress : resumeProgress // ignore: cast_nullable_to_non_nullable
as double?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,rateLimitSecondsRemaining: null == rateLimitSecondsRemaining ? _self.rateLimitSecondsRemaining : rateLimitSecondsRemaining // ignore: cast_nullable_to_non_nullable
as int,webFallbackUrl: freezed == webFallbackUrl ? _self.webFallbackUrl : webFallbackUrl // ignore: cast_nullable_to_non_nullable
as String?,canTryAnotherMirror: null == canTryAnotherMirror ? _self.canTryAnotherMirror : canTryAnotherMirror // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleEntityCopyWith<$Res>? get article {
    if (_self.article == null) {
    return null;
  }

  return $ArticleEntityCopyWith<$Res>(_self.article!, (value) {
    return _then(_self.copyWith(article: value));
  });
}/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleCardEntityCopyWith<$Res>? get card {
    if (_self.card == null) {
    return null;
  }

  return $ArticleCardEntityCopyWith<$Res>(_self.card!, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}


/// Adds pattern-matching-related methods to [ArticleData].
extension ArticleDataPatterns on ArticleData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArticleData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArticleData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArticleData value)  $default,){
final _that = this;
switch (_that) {
case _ArticleData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArticleData value)?  $default,){
final _that = this;
switch (_that) {
case _ArticleData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String target,  ArticleEntity? article,  ArticleCardEntity? card,  bool isFavorite,  bool hasOfflineCopy,  bool hasUpdateAvailable,  bool isDownloading,  double downloadProgress,  Set<String> attemptedMirrors,  ArticleSource source,  double? resumeProgress,  String? errorMessage,  int rateLimitSecondsRemaining,  String? webFallbackUrl,  bool canTryAnotherMirror)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArticleData() when $default != null:
return $default(_that.target,_that.article,_that.card,_that.isFavorite,_that.hasOfflineCopy,_that.hasUpdateAvailable,_that.isDownloading,_that.downloadProgress,_that.attemptedMirrors,_that.source,_that.resumeProgress,_that.errorMessage,_that.rateLimitSecondsRemaining,_that.webFallbackUrl,_that.canTryAnotherMirror);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String target,  ArticleEntity? article,  ArticleCardEntity? card,  bool isFavorite,  bool hasOfflineCopy,  bool hasUpdateAvailable,  bool isDownloading,  double downloadProgress,  Set<String> attemptedMirrors,  ArticleSource source,  double? resumeProgress,  String? errorMessage,  int rateLimitSecondsRemaining,  String? webFallbackUrl,  bool canTryAnotherMirror)  $default,) {final _that = this;
switch (_that) {
case _ArticleData():
return $default(_that.target,_that.article,_that.card,_that.isFavorite,_that.hasOfflineCopy,_that.hasUpdateAvailable,_that.isDownloading,_that.downloadProgress,_that.attemptedMirrors,_that.source,_that.resumeProgress,_that.errorMessage,_that.rateLimitSecondsRemaining,_that.webFallbackUrl,_that.canTryAnotherMirror);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String target,  ArticleEntity? article,  ArticleCardEntity? card,  bool isFavorite,  bool hasOfflineCopy,  bool hasUpdateAvailable,  bool isDownloading,  double downloadProgress,  Set<String> attemptedMirrors,  ArticleSource source,  double? resumeProgress,  String? errorMessage,  int rateLimitSecondsRemaining,  String? webFallbackUrl,  bool canTryAnotherMirror)?  $default,) {final _that = this;
switch (_that) {
case _ArticleData() when $default != null:
return $default(_that.target,_that.article,_that.card,_that.isFavorite,_that.hasOfflineCopy,_that.hasUpdateAvailable,_that.isDownloading,_that.downloadProgress,_that.attemptedMirrors,_that.source,_that.resumeProgress,_that.errorMessage,_that.rateLimitSecondsRemaining,_that.webFallbackUrl,_that.canTryAnotherMirror);case _:
  return null;

}
}

}

/// @nodoc


class _ArticleData implements ArticleData {
  const _ArticleData({this.target = '', this.article, this.card, this.isFavorite = false, this.hasOfflineCopy = false, this.hasUpdateAvailable = false, this.isDownloading = false, this.downloadProgress = 0.0, final  Set<String> attemptedMirrors = const <String>{}, this.source = ArticleSource.unknown, this.resumeProgress, this.errorMessage, this.rateLimitSecondsRemaining = 0, this.webFallbackUrl, this.canTryAnotherMirror = false}): _attemptedMirrors = attemptedMirrors;
  

@override@JsonKey() final  String target;
@override final  ArticleEntity? article;
@override final  ArticleCardEntity? card;
@override@JsonKey() final  bool isFavorite;
@override@JsonKey() final  bool hasOfflineCopy;
@override@JsonKey() final  bool hasUpdateAvailable;
@override@JsonKey() final  bool isDownloading;
@override@JsonKey() final  double downloadProgress;
 final  Set<String> _attemptedMirrors;
@override@JsonKey() Set<String> get attemptedMirrors {
  if (_attemptedMirrors is EqualUnmodifiableSetView) return _attemptedMirrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_attemptedMirrors);
}

@override@JsonKey() final  ArticleSource source;
@override final  double? resumeProgress;
@override final  String? errorMessage;
@override@JsonKey() final  int rateLimitSecondsRemaining;
@override final  String? webFallbackUrl;
@override@JsonKey() final  bool canTryAnotherMirror;

/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleDataCopyWith<_ArticleData> get copyWith => __$ArticleDataCopyWithImpl<_ArticleData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArticleData&&(identical(other.target, target) || other.target == target)&&(identical(other.article, article) || other.article == article)&&(identical(other.card, card) || other.card == card)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.hasOfflineCopy, hasOfflineCopy) || other.hasOfflineCopy == hasOfflineCopy)&&(identical(other.hasUpdateAvailable, hasUpdateAvailable) || other.hasUpdateAvailable == hasUpdateAvailable)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading)&&(identical(other.downloadProgress, downloadProgress) || other.downloadProgress == downloadProgress)&&const DeepCollectionEquality().equals(other._attemptedMirrors, _attemptedMirrors)&&(identical(other.source, source) || other.source == source)&&(identical(other.resumeProgress, resumeProgress) || other.resumeProgress == resumeProgress)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.rateLimitSecondsRemaining, rateLimitSecondsRemaining) || other.rateLimitSecondsRemaining == rateLimitSecondsRemaining)&&(identical(other.webFallbackUrl, webFallbackUrl) || other.webFallbackUrl == webFallbackUrl)&&(identical(other.canTryAnotherMirror, canTryAnotherMirror) || other.canTryAnotherMirror == canTryAnotherMirror));
}


@override
int get hashCode => Object.hash(runtimeType,target,article,card,isFavorite,hasOfflineCopy,hasUpdateAvailable,isDownloading,downloadProgress,const DeepCollectionEquality().hash(_attemptedMirrors),source,resumeProgress,errorMessage,rateLimitSecondsRemaining,webFallbackUrl,canTryAnotherMirror);

@override
String toString() {
  return 'ArticleData(target: $target, article: $article, card: $card, isFavorite: $isFavorite, hasOfflineCopy: $hasOfflineCopy, hasUpdateAvailable: $hasUpdateAvailable, isDownloading: $isDownloading, downloadProgress: $downloadProgress, attemptedMirrors: $attemptedMirrors, source: $source, resumeProgress: $resumeProgress, errorMessage: $errorMessage, rateLimitSecondsRemaining: $rateLimitSecondsRemaining, webFallbackUrl: $webFallbackUrl, canTryAnotherMirror: $canTryAnotherMirror)';
}


}

/// @nodoc
abstract mixin class _$ArticleDataCopyWith<$Res> implements $ArticleDataCopyWith<$Res> {
  factory _$ArticleDataCopyWith(_ArticleData value, $Res Function(_ArticleData) _then) = __$ArticleDataCopyWithImpl;
@override @useResult
$Res call({
 String target, ArticleEntity? article, ArticleCardEntity? card, bool isFavorite, bool hasOfflineCopy, bool hasUpdateAvailable, bool isDownloading, double downloadProgress, Set<String> attemptedMirrors, ArticleSource source, double? resumeProgress, String? errorMessage, int rateLimitSecondsRemaining, String? webFallbackUrl, bool canTryAnotherMirror
});


@override $ArticleEntityCopyWith<$Res>? get article;@override $ArticleCardEntityCopyWith<$Res>? get card;

}
/// @nodoc
class __$ArticleDataCopyWithImpl<$Res>
    implements _$ArticleDataCopyWith<$Res> {
  __$ArticleDataCopyWithImpl(this._self, this._then);

  final _ArticleData _self;
  final $Res Function(_ArticleData) _then;

/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? target = null,Object? article = freezed,Object? card = freezed,Object? isFavorite = null,Object? hasOfflineCopy = null,Object? hasUpdateAvailable = null,Object? isDownloading = null,Object? downloadProgress = null,Object? attemptedMirrors = null,Object? source = null,Object? resumeProgress = freezed,Object? errorMessage = freezed,Object? rateLimitSecondsRemaining = null,Object? webFallbackUrl = freezed,Object? canTryAnotherMirror = null,}) {
  return _then(_ArticleData(
target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,article: freezed == article ? _self.article : article // ignore: cast_nullable_to_non_nullable
as ArticleEntity?,card: freezed == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as ArticleCardEntity?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,hasOfflineCopy: null == hasOfflineCopy ? _self.hasOfflineCopy : hasOfflineCopy // ignore: cast_nullable_to_non_nullable
as bool,hasUpdateAvailable: null == hasUpdateAvailable ? _self.hasUpdateAvailable : hasUpdateAvailable // ignore: cast_nullable_to_non_nullable
as bool,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,downloadProgress: null == downloadProgress ? _self.downloadProgress : downloadProgress // ignore: cast_nullable_to_non_nullable
as double,attemptedMirrors: null == attemptedMirrors ? _self._attemptedMirrors : attemptedMirrors // ignore: cast_nullable_to_non_nullable
as Set<String>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ArticleSource,resumeProgress: freezed == resumeProgress ? _self.resumeProgress : resumeProgress // ignore: cast_nullable_to_non_nullable
as double?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,rateLimitSecondsRemaining: null == rateLimitSecondsRemaining ? _self.rateLimitSecondsRemaining : rateLimitSecondsRemaining // ignore: cast_nullable_to_non_nullable
as int,webFallbackUrl: freezed == webFallbackUrl ? _self.webFallbackUrl : webFallbackUrl // ignore: cast_nullable_to_non_nullable
as String?,canTryAnotherMirror: null == canTryAnotherMirror ? _self.canTryAnotherMirror : canTryAnotherMirror // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleEntityCopyWith<$Res>? get article {
    if (_self.article == null) {
    return null;
  }

  return $ArticleEntityCopyWith<$Res>(_self.article!, (value) {
    return _then(_self.copyWith(article: value));
  });
}/// Create a copy of ArticleData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleCardEntityCopyWith<$Res>? get card {
    if (_self.card == null) {
    return null;
  }

  return $ArticleCardEntityCopyWith<$Res>(_self.card!, (value) {
    return _then(_self.copyWith(card: value));
  });
}
}

/// @nodoc
mixin _$ArticleState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArticleState()';
}


}

/// @nodoc
class $ArticleStateCopyWith<$Res>  {
$ArticleStateCopyWith(ArticleState _, $Res Function(ArticleState) __);
}


/// Adds pattern-matching-related methods to [ArticleState].
extension ArticleStatePatterns on ArticleState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ArticleInitial value)?  initial,TResult Function( ArticleLoading value)?  loading,TResult Function( ArticleLoaded value)?  loaded,TResult Function( ArticleOffline value)?  offline,TResult Function( ArticleFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ArticleInitial() when initial != null:
return initial(_that);case ArticleLoading() when loading != null:
return loading(_that);case ArticleLoaded() when loaded != null:
return loaded(_that);case ArticleOffline() when offline != null:
return offline(_that);case ArticleFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ArticleInitial value)  initial,required TResult Function( ArticleLoading value)  loading,required TResult Function( ArticleLoaded value)  loaded,required TResult Function( ArticleOffline value)  offline,required TResult Function( ArticleFailure value)  failure,}){
final _that = this;
switch (_that) {
case ArticleInitial():
return initial(_that);case ArticleLoading():
return loading(_that);case ArticleLoaded():
return loaded(_that);case ArticleOffline():
return offline(_that);case ArticleFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ArticleInitial value)?  initial,TResult? Function( ArticleLoading value)?  loading,TResult? Function( ArticleLoaded value)?  loaded,TResult? Function( ArticleOffline value)?  offline,TResult? Function( ArticleFailure value)?  failure,}){
final _that = this;
switch (_that) {
case ArticleInitial() when initial != null:
return initial(_that);case ArticleLoading() when loading != null:
return loading(_that);case ArticleLoaded() when loaded != null:
return loaded(_that);case ArticleOffline() when offline != null:
return offline(_that);case ArticleFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( ArticleData data)?  loading,TResult Function( ArticleData data)?  loaded,TResult Function( ArticleData data)?  offline,TResult Function( Failure failure,  ArticleData data)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ArticleInitial() when initial != null:
return initial();case ArticleLoading() when loading != null:
return loading(_that.data);case ArticleLoaded() when loaded != null:
return loaded(_that.data);case ArticleOffline() when offline != null:
return offline(_that.data);case ArticleFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( ArticleData data)  loading,required TResult Function( ArticleData data)  loaded,required TResult Function( ArticleData data)  offline,required TResult Function( Failure failure,  ArticleData data)  failure,}) {final _that = this;
switch (_that) {
case ArticleInitial():
return initial();case ArticleLoading():
return loading(_that.data);case ArticleLoaded():
return loaded(_that.data);case ArticleOffline():
return offline(_that.data);case ArticleFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( ArticleData data)?  loading,TResult? Function( ArticleData data)?  loaded,TResult? Function( ArticleData data)?  offline,TResult? Function( Failure failure,  ArticleData data)?  failure,}) {final _that = this;
switch (_that) {
case ArticleInitial() when initial != null:
return initial();case ArticleLoading() when loading != null:
return loading(_that.data);case ArticleLoaded() when loaded != null:
return loaded(_that.data);case ArticleOffline() when offline != null:
return offline(_that.data);case ArticleFailure() when failure != null:
return failure(_that.failure,_that.data);case _:
  return null;

}
}

}

/// @nodoc


class ArticleInitial implements ArticleState {
  const ArticleInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ArticleState.initial()';
}


}

/// @nodoc
class $ArticleInitialCopyWith<$Res> implements $ArticleStateCopyWith<$Res> {
$ArticleInitialCopyWith(ArticleInitial _, $Res Function(ArticleInitial) __);
}
/// @nodoc
class _$ArticleInitialCopyWithImpl<$Res>
    implements $ArticleInitialCopyWith<$Res> {
  _$ArticleInitialCopyWithImpl(this._self, this._then);

  final ArticleInitial _self;
  final $Res Function(ArticleInitial) _then;




}

/// @nodoc


class ArticleLoading implements ArticleState {
  const ArticleLoading(this.data);
  

 final  ArticleData data;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleLoadingCopyWith<ArticleLoading> get copyWith => _$ArticleLoadingCopyWithImpl<ArticleLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleLoading&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ArticleState.loading(data: $data)';
}


}

/// @nodoc
abstract mixin class $ArticleLoadingCopyWith<$Res> implements $ArticleStateCopyWith<$Res> {
  factory $ArticleLoadingCopyWith(ArticleLoading value, $Res Function(ArticleLoading) _then) = _$ArticleLoadingCopyWithImpl;
@useResult
$Res call({
 ArticleData data
});


$ArticleDataCopyWith<$Res> get data;

}
/// @nodoc
class _$ArticleLoadingCopyWithImpl<$Res>
    implements $ArticleLoadingCopyWith<$Res> {
  _$ArticleLoadingCopyWithImpl(this._self, this._then);

  final ArticleLoading _self;
  final $Res Function(ArticleLoading) _then;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(ArticleLoading(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ArticleData,
  ));
}

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleDataCopyWith<$Res> get data {
  
  return $ArticleDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class ArticleLoaded implements ArticleState {
  const ArticleLoaded(this.data);
  

 final  ArticleData data;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleLoadedCopyWith<ArticleLoaded> get copyWith => _$ArticleLoadedCopyWithImpl<ArticleLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleLoaded&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ArticleState.loaded(data: $data)';
}


}

/// @nodoc
abstract mixin class $ArticleLoadedCopyWith<$Res> implements $ArticleStateCopyWith<$Res> {
  factory $ArticleLoadedCopyWith(ArticleLoaded value, $Res Function(ArticleLoaded) _then) = _$ArticleLoadedCopyWithImpl;
@useResult
$Res call({
 ArticleData data
});


$ArticleDataCopyWith<$Res> get data;

}
/// @nodoc
class _$ArticleLoadedCopyWithImpl<$Res>
    implements $ArticleLoadedCopyWith<$Res> {
  _$ArticleLoadedCopyWithImpl(this._self, this._then);

  final ArticleLoaded _self;
  final $Res Function(ArticleLoaded) _then;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(ArticleLoaded(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ArticleData,
  ));
}

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleDataCopyWith<$Res> get data {
  
  return $ArticleDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class ArticleOffline implements ArticleState {
  const ArticleOffline(this.data);
  

 final  ArticleData data;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleOfflineCopyWith<ArticleOffline> get copyWith => _$ArticleOfflineCopyWithImpl<ArticleOffline>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleOffline&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'ArticleState.offline(data: $data)';
}


}

/// @nodoc
abstract mixin class $ArticleOfflineCopyWith<$Res> implements $ArticleStateCopyWith<$Res> {
  factory $ArticleOfflineCopyWith(ArticleOffline value, $Res Function(ArticleOffline) _then) = _$ArticleOfflineCopyWithImpl;
@useResult
$Res call({
 ArticleData data
});


$ArticleDataCopyWith<$Res> get data;

}
/// @nodoc
class _$ArticleOfflineCopyWithImpl<$Res>
    implements $ArticleOfflineCopyWith<$Res> {
  _$ArticleOfflineCopyWithImpl(this._self, this._then);

  final ArticleOffline _self;
  final $Res Function(ArticleOffline) _then;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(ArticleOffline(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ArticleData,
  ));
}

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleDataCopyWith<$Res> get data {
  
  return $ArticleDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc


class ArticleFailure implements ArticleState {
  const ArticleFailure(this.failure, this.data);
  

 final  Failure failure;
 final  ArticleData data;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleFailureCopyWith<ArticleFailure> get copyWith => _$ArticleFailureCopyWithImpl<ArticleFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArticleFailure&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,failure,data);

@override
String toString() {
  return 'ArticleState.failure(failure: $failure, data: $data)';
}


}

/// @nodoc
abstract mixin class $ArticleFailureCopyWith<$Res> implements $ArticleStateCopyWith<$Res> {
  factory $ArticleFailureCopyWith(ArticleFailure value, $Res Function(ArticleFailure) _then) = _$ArticleFailureCopyWithImpl;
@useResult
$Res call({
 Failure failure, ArticleData data
});


$ArticleDataCopyWith<$Res> get data;

}
/// @nodoc
class _$ArticleFailureCopyWithImpl<$Res>
    implements $ArticleFailureCopyWith<$Res> {
  _$ArticleFailureCopyWithImpl(this._self, this._then);

  final ArticleFailure _self;
  final $Res Function(ArticleFailure) _then;

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,Object? data = null,}) {
  return _then(ArticleFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ArticleData,
  ));
}

/// Create a copy of ArticleState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ArticleDataCopyWith<$Res> get data {
  
  return $ArticleDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

/// @nodoc
mixin _$DownloadProgressState {

 double get progress; int get done; int get total; bool get isDownloading;
/// Create a copy of DownloadProgressState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadProgressStateCopyWith<DownloadProgressState> get copyWith => _$DownloadProgressStateCopyWithImpl<DownloadProgressState>(this as DownloadProgressState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadProgressState&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading));
}


@override
int get hashCode => Object.hash(runtimeType,progress,done,total,isDownloading);

@override
String toString() {
  return 'DownloadProgressState(progress: $progress, done: $done, total: $total, isDownloading: $isDownloading)';
}


}

/// @nodoc
abstract mixin class $DownloadProgressStateCopyWith<$Res>  {
  factory $DownloadProgressStateCopyWith(DownloadProgressState value, $Res Function(DownloadProgressState) _then) = _$DownloadProgressStateCopyWithImpl;
@useResult
$Res call({
 double progress, int done, int total, bool isDownloading
});




}
/// @nodoc
class _$DownloadProgressStateCopyWithImpl<$Res>
    implements $DownloadProgressStateCopyWith<$Res> {
  _$DownloadProgressStateCopyWithImpl(this._self, this._then);

  final DownloadProgressState _self;
  final $Res Function(DownloadProgressState) _then;

/// Create a copy of DownloadProgressState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progress = null,Object? done = null,Object? total = null,Object? isDownloading = null,}) {
  return _then(_self.copyWith(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadProgressState].
extension DownloadProgressStatePatterns on DownloadProgressState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadProgressState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadProgressState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadProgressState value)  $default,){
final _that = this;
switch (_that) {
case _DownloadProgressState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadProgressState value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadProgressState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double progress,  int done,  int total,  bool isDownloading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadProgressState() when $default != null:
return $default(_that.progress,_that.done,_that.total,_that.isDownloading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double progress,  int done,  int total,  bool isDownloading)  $default,) {final _that = this;
switch (_that) {
case _DownloadProgressState():
return $default(_that.progress,_that.done,_that.total,_that.isDownloading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double progress,  int done,  int total,  bool isDownloading)?  $default,) {final _that = this;
switch (_that) {
case _DownloadProgressState() when $default != null:
return $default(_that.progress,_that.done,_that.total,_that.isDownloading);case _:
  return null;

}
}

}

/// @nodoc


class _DownloadProgressState implements DownloadProgressState {
  const _DownloadProgressState({this.progress = 0.0, this.done = 0, this.total = 0, this.isDownloading = false});
  

@override@JsonKey() final  double progress;
@override@JsonKey() final  int done;
@override@JsonKey() final  int total;
@override@JsonKey() final  bool isDownloading;

/// Create a copy of DownloadProgressState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadProgressStateCopyWith<_DownloadProgressState> get copyWith => __$DownloadProgressStateCopyWithImpl<_DownloadProgressState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadProgressState&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&(identical(other.isDownloading, isDownloading) || other.isDownloading == isDownloading));
}


@override
int get hashCode => Object.hash(runtimeType,progress,done,total,isDownloading);

@override
String toString() {
  return 'DownloadProgressState(progress: $progress, done: $done, total: $total, isDownloading: $isDownloading)';
}


}

/// @nodoc
abstract mixin class _$DownloadProgressStateCopyWith<$Res> implements $DownloadProgressStateCopyWith<$Res> {
  factory _$DownloadProgressStateCopyWith(_DownloadProgressState value, $Res Function(_DownloadProgressState) _then) = __$DownloadProgressStateCopyWithImpl;
@override @useResult
$Res call({
 double progress, int done, int total, bool isDownloading
});




}
/// @nodoc
class __$DownloadProgressStateCopyWithImpl<$Res>
    implements _$DownloadProgressStateCopyWith<$Res> {
  __$DownloadProgressStateCopyWithImpl(this._self, this._then);

  final _DownloadProgressState _self;
  final $Res Function(_DownloadProgressState) _then;

/// Create a copy of DownloadProgressState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progress = null,Object? done = null,Object? total = null,Object? isDownloading = null,}) {
  return _then(_DownloadProgressState(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,isDownloading: null == isDownloading ? _self.isDownloading : isDownloading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
