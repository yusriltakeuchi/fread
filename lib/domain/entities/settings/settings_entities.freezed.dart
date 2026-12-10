// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReaderPreferencesEntity {

@JsonKey(unknownEnumValue: ReaderThemeMode.system) ReaderThemeMode get themeMode;@JsonKey(unknownEnumValue: ReaderFontFamily.sans) ReaderFontFamily get fontFamily; double get fontSize; double get lineHeight;@JsonKey(unknownEnumValue: ReaderTextAlign.start) ReaderTextAlign get textAlign; bool get showProgress;
/// Create a copy of ReaderPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderPreferencesEntityCopyWith<ReaderPreferencesEntity> get copyWith => _$ReaderPreferencesEntityCopyWithImpl<ReaderPreferencesEntity>(this as ReaderPreferencesEntity, _$identity);

  /// Serializes this ReaderPreferencesEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderPreferencesEntity&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily)&&(identical(other.fontSize, fontSize) || other.fontSize == fontSize)&&(identical(other.lineHeight, lineHeight) || other.lineHeight == lineHeight)&&(identical(other.textAlign, textAlign) || other.textAlign == textAlign)&&(identical(other.showProgress, showProgress) || other.showProgress == showProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeMode,fontFamily,fontSize,lineHeight,textAlign,showProgress);

@override
String toString() {
  return 'ReaderPreferencesEntity(themeMode: $themeMode, fontFamily: $fontFamily, fontSize: $fontSize, lineHeight: $lineHeight, textAlign: $textAlign, showProgress: $showProgress)';
}


}

/// @nodoc
abstract mixin class $ReaderPreferencesEntityCopyWith<$Res>  {
  factory $ReaderPreferencesEntityCopyWith(ReaderPreferencesEntity value, $Res Function(ReaderPreferencesEntity) _then) = _$ReaderPreferencesEntityCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: ReaderThemeMode.system) ReaderThemeMode themeMode,@JsonKey(unknownEnumValue: ReaderFontFamily.sans) ReaderFontFamily fontFamily, double fontSize, double lineHeight,@JsonKey(unknownEnumValue: ReaderTextAlign.start) ReaderTextAlign textAlign, bool showProgress
});




}
/// @nodoc
class _$ReaderPreferencesEntityCopyWithImpl<$Res>
    implements $ReaderPreferencesEntityCopyWith<$Res> {
  _$ReaderPreferencesEntityCopyWithImpl(this._self, this._then);

  final ReaderPreferencesEntity _self;
  final $Res Function(ReaderPreferencesEntity) _then;

/// Create a copy of ReaderPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,Object? fontFamily = null,Object? fontSize = null,Object? lineHeight = null,Object? textAlign = null,Object? showProgress = null,}) {
  return _then(_self.copyWith(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ReaderThemeMode,fontFamily: null == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as ReaderFontFamily,fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as double,lineHeight: null == lineHeight ? _self.lineHeight : lineHeight // ignore: cast_nullable_to_non_nullable
as double,textAlign: null == textAlign ? _self.textAlign : textAlign // ignore: cast_nullable_to_non_nullable
as ReaderTextAlign,showProgress: null == showProgress ? _self.showProgress : showProgress // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReaderPreferencesEntity].
extension ReaderPreferencesEntityPatterns on ReaderPreferencesEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReaderPreferencesEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReaderPreferencesEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReaderPreferencesEntity value)  $default,){
final _that = this;
switch (_that) {
case _ReaderPreferencesEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReaderPreferencesEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ReaderPreferencesEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: ReaderThemeMode.system)  ReaderThemeMode themeMode, @JsonKey(unknownEnumValue: ReaderFontFamily.sans)  ReaderFontFamily fontFamily,  double fontSize,  double lineHeight, @JsonKey(unknownEnumValue: ReaderTextAlign.start)  ReaderTextAlign textAlign,  bool showProgress)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReaderPreferencesEntity() when $default != null:
return $default(_that.themeMode,_that.fontFamily,_that.fontSize,_that.lineHeight,_that.textAlign,_that.showProgress);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: ReaderThemeMode.system)  ReaderThemeMode themeMode, @JsonKey(unknownEnumValue: ReaderFontFamily.sans)  ReaderFontFamily fontFamily,  double fontSize,  double lineHeight, @JsonKey(unknownEnumValue: ReaderTextAlign.start)  ReaderTextAlign textAlign,  bool showProgress)  $default,) {final _that = this;
switch (_that) {
case _ReaderPreferencesEntity():
return $default(_that.themeMode,_that.fontFamily,_that.fontSize,_that.lineHeight,_that.textAlign,_that.showProgress);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: ReaderThemeMode.system)  ReaderThemeMode themeMode, @JsonKey(unknownEnumValue: ReaderFontFamily.sans)  ReaderFontFamily fontFamily,  double fontSize,  double lineHeight, @JsonKey(unknownEnumValue: ReaderTextAlign.start)  ReaderTextAlign textAlign,  bool showProgress)?  $default,) {final _that = this;
switch (_that) {
case _ReaderPreferencesEntity() when $default != null:
return $default(_that.themeMode,_that.fontFamily,_that.fontSize,_that.lineHeight,_that.textAlign,_that.showProgress);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReaderPreferencesEntity extends ReaderPreferencesEntity {
  const _ReaderPreferencesEntity({@JsonKey(unknownEnumValue: ReaderThemeMode.system) this.themeMode = ReaderThemeMode.system, @JsonKey(unknownEnumValue: ReaderFontFamily.sans) this.fontFamily = ReaderFontFamily.sans, this.fontSize = 17.0, this.lineHeight = 1.6, @JsonKey(unknownEnumValue: ReaderTextAlign.start) this.textAlign = ReaderTextAlign.start, this.showProgress = true}): super._();
  factory _ReaderPreferencesEntity.fromJson(Map<String, dynamic> json) => _$ReaderPreferencesEntityFromJson(json);

@override@JsonKey(unknownEnumValue: ReaderThemeMode.system) final  ReaderThemeMode themeMode;
@override@JsonKey(unknownEnumValue: ReaderFontFamily.sans) final  ReaderFontFamily fontFamily;
@override@JsonKey() final  double fontSize;
@override@JsonKey() final  double lineHeight;
@override@JsonKey(unknownEnumValue: ReaderTextAlign.start) final  ReaderTextAlign textAlign;
@override@JsonKey() final  bool showProgress;

/// Create a copy of ReaderPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReaderPreferencesEntityCopyWith<_ReaderPreferencesEntity> get copyWith => __$ReaderPreferencesEntityCopyWithImpl<_ReaderPreferencesEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReaderPreferencesEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReaderPreferencesEntity&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.fontFamily, fontFamily) || other.fontFamily == fontFamily)&&(identical(other.fontSize, fontSize) || other.fontSize == fontSize)&&(identical(other.lineHeight, lineHeight) || other.lineHeight == lineHeight)&&(identical(other.textAlign, textAlign) || other.textAlign == textAlign)&&(identical(other.showProgress, showProgress) || other.showProgress == showProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,themeMode,fontFamily,fontSize,lineHeight,textAlign,showProgress);

@override
String toString() {
  return 'ReaderPreferencesEntity(themeMode: $themeMode, fontFamily: $fontFamily, fontSize: $fontSize, lineHeight: $lineHeight, textAlign: $textAlign, showProgress: $showProgress)';
}


}

/// @nodoc
abstract mixin class _$ReaderPreferencesEntityCopyWith<$Res> implements $ReaderPreferencesEntityCopyWith<$Res> {
  factory _$ReaderPreferencesEntityCopyWith(_ReaderPreferencesEntity value, $Res Function(_ReaderPreferencesEntity) _then) = __$ReaderPreferencesEntityCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: ReaderThemeMode.system) ReaderThemeMode themeMode,@JsonKey(unknownEnumValue: ReaderFontFamily.sans) ReaderFontFamily fontFamily, double fontSize, double lineHeight,@JsonKey(unknownEnumValue: ReaderTextAlign.start) ReaderTextAlign textAlign, bool showProgress
});




}
/// @nodoc
class __$ReaderPreferencesEntityCopyWithImpl<$Res>
    implements _$ReaderPreferencesEntityCopyWith<$Res> {
  __$ReaderPreferencesEntityCopyWithImpl(this._self, this._then);

  final _ReaderPreferencesEntity _self;
  final $Res Function(_ReaderPreferencesEntity) _then;

/// Create a copy of ReaderPreferencesEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? fontFamily = null,Object? fontSize = null,Object? lineHeight = null,Object? textAlign = null,Object? showProgress = null,}) {
  return _then(_ReaderPreferencesEntity(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ReaderThemeMode,fontFamily: null == fontFamily ? _self.fontFamily : fontFamily // ignore: cast_nullable_to_non_nullable
as ReaderFontFamily,fontSize: null == fontSize ? _self.fontSize : fontSize // ignore: cast_nullable_to_non_nullable
as double,lineHeight: null == lineHeight ? _self.lineHeight : lineHeight // ignore: cast_nullable_to_non_nullable
as double,textAlign: null == textAlign ? _self.textAlign : textAlign // ignore: cast_nullable_to_non_nullable
as ReaderTextAlign,showProgress: null == showProgress ? _self.showProgress : showProgress // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AppSettingsEntity {

 String get localeCode; String? get preferredMirrorId; bool get autoFallback; bool get onboardingDone; bool get autoOpenSharedUrl; int get cacheBudgetMb; String? get lastSharedUrl; DateTime? get updatedAt;
/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsEntityCopyWith<AppSettingsEntity> get copyWith => _$AppSettingsEntityCopyWithImpl<AppSettingsEntity>(this as AppSettingsEntity, _$identity);

  /// Serializes this AppSettingsEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsEntity&&(identical(other.localeCode, localeCode) || other.localeCode == localeCode)&&(identical(other.preferredMirrorId, preferredMirrorId) || other.preferredMirrorId == preferredMirrorId)&&(identical(other.autoFallback, autoFallback) || other.autoFallback == autoFallback)&&(identical(other.onboardingDone, onboardingDone) || other.onboardingDone == onboardingDone)&&(identical(other.autoOpenSharedUrl, autoOpenSharedUrl) || other.autoOpenSharedUrl == autoOpenSharedUrl)&&(identical(other.cacheBudgetMb, cacheBudgetMb) || other.cacheBudgetMb == cacheBudgetMb)&&(identical(other.lastSharedUrl, lastSharedUrl) || other.lastSharedUrl == lastSharedUrl)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,localeCode,preferredMirrorId,autoFallback,onboardingDone,autoOpenSharedUrl,cacheBudgetMb,lastSharedUrl,updatedAt);

@override
String toString() {
  return 'AppSettingsEntity(localeCode: $localeCode, preferredMirrorId: $preferredMirrorId, autoFallback: $autoFallback, onboardingDone: $onboardingDone, autoOpenSharedUrl: $autoOpenSharedUrl, cacheBudgetMb: $cacheBudgetMb, lastSharedUrl: $lastSharedUrl, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $AppSettingsEntityCopyWith<$Res>  {
  factory $AppSettingsEntityCopyWith(AppSettingsEntity value, $Res Function(AppSettingsEntity) _then) = _$AppSettingsEntityCopyWithImpl;
@useResult
$Res call({
 String localeCode, String? preferredMirrorId, bool autoFallback, bool onboardingDone, bool autoOpenSharedUrl, int cacheBudgetMb, String? lastSharedUrl, DateTime? updatedAt
});




}
/// @nodoc
class _$AppSettingsEntityCopyWithImpl<$Res>
    implements $AppSettingsEntityCopyWith<$Res> {
  _$AppSettingsEntityCopyWithImpl(this._self, this._then);

  final AppSettingsEntity _self;
  final $Res Function(AppSettingsEntity) _then;

/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localeCode = null,Object? preferredMirrorId = freezed,Object? autoFallback = null,Object? onboardingDone = null,Object? autoOpenSharedUrl = null,Object? cacheBudgetMb = null,Object? lastSharedUrl = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
localeCode: null == localeCode ? _self.localeCode : localeCode // ignore: cast_nullable_to_non_nullable
as String,preferredMirrorId: freezed == preferredMirrorId ? _self.preferredMirrorId : preferredMirrorId // ignore: cast_nullable_to_non_nullable
as String?,autoFallback: null == autoFallback ? _self.autoFallback : autoFallback // ignore: cast_nullable_to_non_nullable
as bool,onboardingDone: null == onboardingDone ? _self.onboardingDone : onboardingDone // ignore: cast_nullable_to_non_nullable
as bool,autoOpenSharedUrl: null == autoOpenSharedUrl ? _self.autoOpenSharedUrl : autoOpenSharedUrl // ignore: cast_nullable_to_non_nullable
as bool,cacheBudgetMb: null == cacheBudgetMb ? _self.cacheBudgetMb : cacheBudgetMb // ignore: cast_nullable_to_non_nullable
as int,lastSharedUrl: freezed == lastSharedUrl ? _self.lastSharedUrl : lastSharedUrl // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettingsEntity].
extension AppSettingsEntityPatterns on AppSettingsEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettingsEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettingsEntity value)  $default,){
final _that = this;
switch (_that) {
case _AppSettingsEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettingsEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String localeCode,  String? preferredMirrorId,  bool autoFallback,  bool onboardingDone,  bool autoOpenSharedUrl,  int cacheBudgetMb,  String? lastSharedUrl,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
return $default(_that.localeCode,_that.preferredMirrorId,_that.autoFallback,_that.onboardingDone,_that.autoOpenSharedUrl,_that.cacheBudgetMb,_that.lastSharedUrl,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String localeCode,  String? preferredMirrorId,  bool autoFallback,  bool onboardingDone,  bool autoOpenSharedUrl,  int cacheBudgetMb,  String? lastSharedUrl,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AppSettingsEntity():
return $default(_that.localeCode,_that.preferredMirrorId,_that.autoFallback,_that.onboardingDone,_that.autoOpenSharedUrl,_that.cacheBudgetMb,_that.lastSharedUrl,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String localeCode,  String? preferredMirrorId,  bool autoFallback,  bool onboardingDone,  bool autoOpenSharedUrl,  int cacheBudgetMb,  String? lastSharedUrl,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AppSettingsEntity() when $default != null:
return $default(_that.localeCode,_that.preferredMirrorId,_that.autoFallback,_that.onboardingDone,_that.autoOpenSharedUrl,_that.cacheBudgetMb,_that.lastSharedUrl,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettingsEntity implements AppSettingsEntity {
  const _AppSettingsEntity({this.localeCode = 'system', this.preferredMirrorId, this.autoFallback = true, this.onboardingDone = false, this.autoOpenSharedUrl = true, this.cacheBudgetMb = 250, this.lastSharedUrl, this.updatedAt});
  factory _AppSettingsEntity.fromJson(Map<String, dynamic> json) => _$AppSettingsEntityFromJson(json);

@override@JsonKey() final  String localeCode;
@override final  String? preferredMirrorId;
@override@JsonKey() final  bool autoFallback;
@override@JsonKey() final  bool onboardingDone;
@override@JsonKey() final  bool autoOpenSharedUrl;
@override@JsonKey() final  int cacheBudgetMb;
@override final  String? lastSharedUrl;
@override final  DateTime? updatedAt;

/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsEntityCopyWith<_AppSettingsEntity> get copyWith => __$AppSettingsEntityCopyWithImpl<_AppSettingsEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettingsEntity&&(identical(other.localeCode, localeCode) || other.localeCode == localeCode)&&(identical(other.preferredMirrorId, preferredMirrorId) || other.preferredMirrorId == preferredMirrorId)&&(identical(other.autoFallback, autoFallback) || other.autoFallback == autoFallback)&&(identical(other.onboardingDone, onboardingDone) || other.onboardingDone == onboardingDone)&&(identical(other.autoOpenSharedUrl, autoOpenSharedUrl) || other.autoOpenSharedUrl == autoOpenSharedUrl)&&(identical(other.cacheBudgetMb, cacheBudgetMb) || other.cacheBudgetMb == cacheBudgetMb)&&(identical(other.lastSharedUrl, lastSharedUrl) || other.lastSharedUrl == lastSharedUrl)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,localeCode,preferredMirrorId,autoFallback,onboardingDone,autoOpenSharedUrl,cacheBudgetMb,lastSharedUrl,updatedAt);

@override
String toString() {
  return 'AppSettingsEntity(localeCode: $localeCode, preferredMirrorId: $preferredMirrorId, autoFallback: $autoFallback, onboardingDone: $onboardingDone, autoOpenSharedUrl: $autoOpenSharedUrl, cacheBudgetMb: $cacheBudgetMb, lastSharedUrl: $lastSharedUrl, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsEntityCopyWith<$Res> implements $AppSettingsEntityCopyWith<$Res> {
  factory _$AppSettingsEntityCopyWith(_AppSettingsEntity value, $Res Function(_AppSettingsEntity) _then) = __$AppSettingsEntityCopyWithImpl;
@override @useResult
$Res call({
 String localeCode, String? preferredMirrorId, bool autoFallback, bool onboardingDone, bool autoOpenSharedUrl, int cacheBudgetMb, String? lastSharedUrl, DateTime? updatedAt
});




}
/// @nodoc
class __$AppSettingsEntityCopyWithImpl<$Res>
    implements _$AppSettingsEntityCopyWith<$Res> {
  __$AppSettingsEntityCopyWithImpl(this._self, this._then);

  final _AppSettingsEntity _self;
  final $Res Function(_AppSettingsEntity) _then;

/// Create a copy of AppSettingsEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localeCode = null,Object? preferredMirrorId = freezed,Object? autoFallback = null,Object? onboardingDone = null,Object? autoOpenSharedUrl = null,Object? cacheBudgetMb = null,Object? lastSharedUrl = freezed,Object? updatedAt = freezed,}) {
  return _then(_AppSettingsEntity(
localeCode: null == localeCode ? _self.localeCode : localeCode // ignore: cast_nullable_to_non_nullable
as String,preferredMirrorId: freezed == preferredMirrorId ? _self.preferredMirrorId : preferredMirrorId // ignore: cast_nullable_to_non_nullable
as String?,autoFallback: null == autoFallback ? _self.autoFallback : autoFallback // ignore: cast_nullable_to_non_nullable
as bool,onboardingDone: null == onboardingDone ? _self.onboardingDone : onboardingDone // ignore: cast_nullable_to_non_nullable
as bool,autoOpenSharedUrl: null == autoOpenSharedUrl ? _self.autoOpenSharedUrl : autoOpenSharedUrl // ignore: cast_nullable_to_non_nullable
as bool,cacheBudgetMb: null == cacheBudgetMb ? _self.cacheBudgetMb : cacheBudgetMb // ignore: cast_nullable_to_non_nullable
as int,lastSharedUrl: freezed == lastSharedUrl ? _self.lastSharedUrl : lastSharedUrl // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
