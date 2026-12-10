// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppSettingsState {

 AppSettingsEntity get settings;
/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsStateCopyWith<AppSettingsState> get copyWith => _$AppSettingsStateCopyWithImpl<AppSettingsState>(this as AppSettingsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsState&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,settings);

@override
String toString() {
  return 'AppSettingsState(settings: $settings)';
}


}

/// @nodoc
abstract mixin class $AppSettingsStateCopyWith<$Res>  {
  factory $AppSettingsStateCopyWith(AppSettingsState value, $Res Function(AppSettingsState) _then) = _$AppSettingsStateCopyWithImpl;
@useResult
$Res call({
 AppSettingsEntity settings
});


$AppSettingsEntityCopyWith<$Res> get settings;

}
/// @nodoc
class _$AppSettingsStateCopyWithImpl<$Res>
    implements $AppSettingsStateCopyWith<$Res> {
  _$AppSettingsStateCopyWithImpl(this._self, this._then);

  final AppSettingsState _self;
  final $Res Function(AppSettingsState) _then;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = null,}) {
  return _then(_self.copyWith(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettingsEntity,
  ));
}
/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsEntityCopyWith<$Res> get settings {
  
  return $AppSettingsEntityCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppSettingsState].
extension AppSettingsStatePatterns on AppSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppSettingsInitial value)?  initial,TResult Function( AppSettingsLoading value)?  loading,TResult Function( AppSettingsReady value)?  ready,TResult Function( AppSettingsFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppSettingsInitial() when initial != null:
return initial(_that);case AppSettingsLoading() when loading != null:
return loading(_that);case AppSettingsReady() when ready != null:
return ready(_that);case AppSettingsFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppSettingsInitial value)  initial,required TResult Function( AppSettingsLoading value)  loading,required TResult Function( AppSettingsReady value)  ready,required TResult Function( AppSettingsFailure value)  failure,}){
final _that = this;
switch (_that) {
case AppSettingsInitial():
return initial(_that);case AppSettingsLoading():
return loading(_that);case AppSettingsReady():
return ready(_that);case AppSettingsFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppSettingsInitial value)?  initial,TResult? Function( AppSettingsLoading value)?  loading,TResult? Function( AppSettingsReady value)?  ready,TResult? Function( AppSettingsFailure value)?  failure,}){
final _that = this;
switch (_that) {
case AppSettingsInitial() when initial != null:
return initial(_that);case AppSettingsLoading() when loading != null:
return loading(_that);case AppSettingsReady() when ready != null:
return ready(_that);case AppSettingsFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppSettingsEntity settings)?  initial,TResult Function( AppSettingsEntity settings)?  loading,TResult Function( AppSettingsEntity settings)?  ready,TResult Function( String message,  AppSettingsEntity settings)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppSettingsInitial() when initial != null:
return initial(_that.settings);case AppSettingsLoading() when loading != null:
return loading(_that.settings);case AppSettingsReady() when ready != null:
return ready(_that.settings);case AppSettingsFailure() when failure != null:
return failure(_that.message,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppSettingsEntity settings)  initial,required TResult Function( AppSettingsEntity settings)  loading,required TResult Function( AppSettingsEntity settings)  ready,required TResult Function( String message,  AppSettingsEntity settings)  failure,}) {final _that = this;
switch (_that) {
case AppSettingsInitial():
return initial(_that.settings);case AppSettingsLoading():
return loading(_that.settings);case AppSettingsReady():
return ready(_that.settings);case AppSettingsFailure():
return failure(_that.message,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppSettingsEntity settings)?  initial,TResult? Function( AppSettingsEntity settings)?  loading,TResult? Function( AppSettingsEntity settings)?  ready,TResult? Function( String message,  AppSettingsEntity settings)?  failure,}) {final _that = this;
switch (_that) {
case AppSettingsInitial() when initial != null:
return initial(_that.settings);case AppSettingsLoading() when loading != null:
return loading(_that.settings);case AppSettingsReady() when ready != null:
return ready(_that.settings);case AppSettingsFailure() when failure != null:
return failure(_that.message,_that.settings);case _:
  return null;

}
}

}

/// @nodoc


class AppSettingsInitial implements AppSettingsState {
  const AppSettingsInitial(this.settings);
  

@override final  AppSettingsEntity settings;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsInitialCopyWith<AppSettingsInitial> get copyWith => _$AppSettingsInitialCopyWithImpl<AppSettingsInitial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsInitial&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,settings);

@override
String toString() {
  return 'AppSettingsState.initial(settings: $settings)';
}


}

/// @nodoc
abstract mixin class $AppSettingsInitialCopyWith<$Res> implements $AppSettingsStateCopyWith<$Res> {
  factory $AppSettingsInitialCopyWith(AppSettingsInitial value, $Res Function(AppSettingsInitial) _then) = _$AppSettingsInitialCopyWithImpl;
@override @useResult
$Res call({
 AppSettingsEntity settings
});


@override $AppSettingsEntityCopyWith<$Res> get settings;

}
/// @nodoc
class _$AppSettingsInitialCopyWithImpl<$Res>
    implements $AppSettingsInitialCopyWith<$Res> {
  _$AppSettingsInitialCopyWithImpl(this._self, this._then);

  final AppSettingsInitial _self;
  final $Res Function(AppSettingsInitial) _then;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,}) {
  return _then(AppSettingsInitial(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettingsEntity,
  ));
}

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsEntityCopyWith<$Res> get settings {
  
  return $AppSettingsEntityCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc


class AppSettingsLoading implements AppSettingsState {
  const AppSettingsLoading(this.settings);
  

@override final  AppSettingsEntity settings;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsLoadingCopyWith<AppSettingsLoading> get copyWith => _$AppSettingsLoadingCopyWithImpl<AppSettingsLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsLoading&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,settings);

@override
String toString() {
  return 'AppSettingsState.loading(settings: $settings)';
}


}

/// @nodoc
abstract mixin class $AppSettingsLoadingCopyWith<$Res> implements $AppSettingsStateCopyWith<$Res> {
  factory $AppSettingsLoadingCopyWith(AppSettingsLoading value, $Res Function(AppSettingsLoading) _then) = _$AppSettingsLoadingCopyWithImpl;
@override @useResult
$Res call({
 AppSettingsEntity settings
});


@override $AppSettingsEntityCopyWith<$Res> get settings;

}
/// @nodoc
class _$AppSettingsLoadingCopyWithImpl<$Res>
    implements $AppSettingsLoadingCopyWith<$Res> {
  _$AppSettingsLoadingCopyWithImpl(this._self, this._then);

  final AppSettingsLoading _self;
  final $Res Function(AppSettingsLoading) _then;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,}) {
  return _then(AppSettingsLoading(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettingsEntity,
  ));
}

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsEntityCopyWith<$Res> get settings {
  
  return $AppSettingsEntityCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc


class AppSettingsReady implements AppSettingsState {
  const AppSettingsReady(this.settings);
  

@override final  AppSettingsEntity settings;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsReadyCopyWith<AppSettingsReady> get copyWith => _$AppSettingsReadyCopyWithImpl<AppSettingsReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsReady&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,settings);

@override
String toString() {
  return 'AppSettingsState.ready(settings: $settings)';
}


}

/// @nodoc
abstract mixin class $AppSettingsReadyCopyWith<$Res> implements $AppSettingsStateCopyWith<$Res> {
  factory $AppSettingsReadyCopyWith(AppSettingsReady value, $Res Function(AppSettingsReady) _then) = _$AppSettingsReadyCopyWithImpl;
@override @useResult
$Res call({
 AppSettingsEntity settings
});


@override $AppSettingsEntityCopyWith<$Res> get settings;

}
/// @nodoc
class _$AppSettingsReadyCopyWithImpl<$Res>
    implements $AppSettingsReadyCopyWith<$Res> {
  _$AppSettingsReadyCopyWithImpl(this._self, this._then);

  final AppSettingsReady _self;
  final $Res Function(AppSettingsReady) _then;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,}) {
  return _then(AppSettingsReady(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettingsEntity,
  ));
}

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsEntityCopyWith<$Res> get settings {
  
  return $AppSettingsEntityCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc


class AppSettingsFailure implements AppSettingsState {
  const AppSettingsFailure(this.message, this.settings);
  

 final  String message;
@override final  AppSettingsEntity settings;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsFailureCopyWith<AppSettingsFailure> get copyWith => _$AppSettingsFailureCopyWithImpl<AppSettingsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettingsFailure&&(identical(other.message, message) || other.message == message)&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,message,settings);

@override
String toString() {
  return 'AppSettingsState.failure(message: $message, settings: $settings)';
}


}

/// @nodoc
abstract mixin class $AppSettingsFailureCopyWith<$Res> implements $AppSettingsStateCopyWith<$Res> {
  factory $AppSettingsFailureCopyWith(AppSettingsFailure value, $Res Function(AppSettingsFailure) _then) = _$AppSettingsFailureCopyWithImpl;
@override @useResult
$Res call({
 String message, AppSettingsEntity settings
});


@override $AppSettingsEntityCopyWith<$Res> get settings;

}
/// @nodoc
class _$AppSettingsFailureCopyWithImpl<$Res>
    implements $AppSettingsFailureCopyWith<$Res> {
  _$AppSettingsFailureCopyWithImpl(this._self, this._then);

  final AppSettingsFailure _self;
  final $Res Function(AppSettingsFailure) _then;

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? settings = null,}) {
  return _then(AppSettingsFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettingsEntity,
  ));
}

/// Create a copy of AppSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsEntityCopyWith<$Res> get settings {
  
  return $AppSettingsEntityCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc
mixin _$ReaderSettingsState {

 ReaderPreferencesEntity get prefs;
/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderSettingsStateCopyWith<ReaderSettingsState> get copyWith => _$ReaderSettingsStateCopyWithImpl<ReaderSettingsState>(this as ReaderSettingsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderSettingsState&&(identical(other.prefs, prefs) || other.prefs == prefs));
}


@override
int get hashCode => Object.hash(runtimeType,prefs);

@override
String toString() {
  return 'ReaderSettingsState(prefs: $prefs)';
}


}

/// @nodoc
abstract mixin class $ReaderSettingsStateCopyWith<$Res>  {
  factory $ReaderSettingsStateCopyWith(ReaderSettingsState value, $Res Function(ReaderSettingsState) _then) = _$ReaderSettingsStateCopyWithImpl;
@useResult
$Res call({
 ReaderPreferencesEntity prefs
});


$ReaderPreferencesEntityCopyWith<$Res> get prefs;

}
/// @nodoc
class _$ReaderSettingsStateCopyWithImpl<$Res>
    implements $ReaderSettingsStateCopyWith<$Res> {
  _$ReaderSettingsStateCopyWithImpl(this._self, this._then);

  final ReaderSettingsState _self;
  final $Res Function(ReaderSettingsState) _then;

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? prefs = null,}) {
  return _then(_self.copyWith(
prefs: null == prefs ? _self.prefs : prefs // ignore: cast_nullable_to_non_nullable
as ReaderPreferencesEntity,
  ));
}
/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReaderPreferencesEntityCopyWith<$Res> get prefs {
  
  return $ReaderPreferencesEntityCopyWith<$Res>(_self.prefs, (value) {
    return _then(_self.copyWith(prefs: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReaderSettingsState].
extension ReaderSettingsStatePatterns on ReaderSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReaderSettingsInitial value)?  initial,TResult Function( ReaderSettingsReady value)?  ready,TResult Function( ReaderSettingsFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReaderSettingsInitial() when initial != null:
return initial(_that);case ReaderSettingsReady() when ready != null:
return ready(_that);case ReaderSettingsFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReaderSettingsInitial value)  initial,required TResult Function( ReaderSettingsReady value)  ready,required TResult Function( ReaderSettingsFailure value)  failure,}){
final _that = this;
switch (_that) {
case ReaderSettingsInitial():
return initial(_that);case ReaderSettingsReady():
return ready(_that);case ReaderSettingsFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReaderSettingsInitial value)?  initial,TResult? Function( ReaderSettingsReady value)?  ready,TResult? Function( ReaderSettingsFailure value)?  failure,}){
final _that = this;
switch (_that) {
case ReaderSettingsInitial() when initial != null:
return initial(_that);case ReaderSettingsReady() when ready != null:
return ready(_that);case ReaderSettingsFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ReaderPreferencesEntity prefs)?  initial,TResult Function( ReaderPreferencesEntity prefs)?  ready,TResult Function( String message,  ReaderPreferencesEntity prefs)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReaderSettingsInitial() when initial != null:
return initial(_that.prefs);case ReaderSettingsReady() when ready != null:
return ready(_that.prefs);case ReaderSettingsFailure() when failure != null:
return failure(_that.message,_that.prefs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ReaderPreferencesEntity prefs)  initial,required TResult Function( ReaderPreferencesEntity prefs)  ready,required TResult Function( String message,  ReaderPreferencesEntity prefs)  failure,}) {final _that = this;
switch (_that) {
case ReaderSettingsInitial():
return initial(_that.prefs);case ReaderSettingsReady():
return ready(_that.prefs);case ReaderSettingsFailure():
return failure(_that.message,_that.prefs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ReaderPreferencesEntity prefs)?  initial,TResult? Function( ReaderPreferencesEntity prefs)?  ready,TResult? Function( String message,  ReaderPreferencesEntity prefs)?  failure,}) {final _that = this;
switch (_that) {
case ReaderSettingsInitial() when initial != null:
return initial(_that.prefs);case ReaderSettingsReady() when ready != null:
return ready(_that.prefs);case ReaderSettingsFailure() when failure != null:
return failure(_that.message,_that.prefs);case _:
  return null;

}
}

}

/// @nodoc


class ReaderSettingsInitial implements ReaderSettingsState {
  const ReaderSettingsInitial(this.prefs);
  

@override final  ReaderPreferencesEntity prefs;

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderSettingsInitialCopyWith<ReaderSettingsInitial> get copyWith => _$ReaderSettingsInitialCopyWithImpl<ReaderSettingsInitial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderSettingsInitial&&(identical(other.prefs, prefs) || other.prefs == prefs));
}


@override
int get hashCode => Object.hash(runtimeType,prefs);

@override
String toString() {
  return 'ReaderSettingsState.initial(prefs: $prefs)';
}


}

/// @nodoc
abstract mixin class $ReaderSettingsInitialCopyWith<$Res> implements $ReaderSettingsStateCopyWith<$Res> {
  factory $ReaderSettingsInitialCopyWith(ReaderSettingsInitial value, $Res Function(ReaderSettingsInitial) _then) = _$ReaderSettingsInitialCopyWithImpl;
@override @useResult
$Res call({
 ReaderPreferencesEntity prefs
});


@override $ReaderPreferencesEntityCopyWith<$Res> get prefs;

}
/// @nodoc
class _$ReaderSettingsInitialCopyWithImpl<$Res>
    implements $ReaderSettingsInitialCopyWith<$Res> {
  _$ReaderSettingsInitialCopyWithImpl(this._self, this._then);

  final ReaderSettingsInitial _self;
  final $Res Function(ReaderSettingsInitial) _then;

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefs = null,}) {
  return _then(ReaderSettingsInitial(
null == prefs ? _self.prefs : prefs // ignore: cast_nullable_to_non_nullable
as ReaderPreferencesEntity,
  ));
}

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReaderPreferencesEntityCopyWith<$Res> get prefs {
  
  return $ReaderPreferencesEntityCopyWith<$Res>(_self.prefs, (value) {
    return _then(_self.copyWith(prefs: value));
  });
}
}

/// @nodoc


class ReaderSettingsReady implements ReaderSettingsState {
  const ReaderSettingsReady(this.prefs);
  

@override final  ReaderPreferencesEntity prefs;

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderSettingsReadyCopyWith<ReaderSettingsReady> get copyWith => _$ReaderSettingsReadyCopyWithImpl<ReaderSettingsReady>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderSettingsReady&&(identical(other.prefs, prefs) || other.prefs == prefs));
}


@override
int get hashCode => Object.hash(runtimeType,prefs);

@override
String toString() {
  return 'ReaderSettingsState.ready(prefs: $prefs)';
}


}

/// @nodoc
abstract mixin class $ReaderSettingsReadyCopyWith<$Res> implements $ReaderSettingsStateCopyWith<$Res> {
  factory $ReaderSettingsReadyCopyWith(ReaderSettingsReady value, $Res Function(ReaderSettingsReady) _then) = _$ReaderSettingsReadyCopyWithImpl;
@override @useResult
$Res call({
 ReaderPreferencesEntity prefs
});


@override $ReaderPreferencesEntityCopyWith<$Res> get prefs;

}
/// @nodoc
class _$ReaderSettingsReadyCopyWithImpl<$Res>
    implements $ReaderSettingsReadyCopyWith<$Res> {
  _$ReaderSettingsReadyCopyWithImpl(this._self, this._then);

  final ReaderSettingsReady _self;
  final $Res Function(ReaderSettingsReady) _then;

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prefs = null,}) {
  return _then(ReaderSettingsReady(
null == prefs ? _self.prefs : prefs // ignore: cast_nullable_to_non_nullable
as ReaderPreferencesEntity,
  ));
}

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReaderPreferencesEntityCopyWith<$Res> get prefs {
  
  return $ReaderPreferencesEntityCopyWith<$Res>(_self.prefs, (value) {
    return _then(_self.copyWith(prefs: value));
  });
}
}

/// @nodoc


class ReaderSettingsFailure implements ReaderSettingsState {
  const ReaderSettingsFailure(this.message, this.prefs);
  

 final  String message;
@override final  ReaderPreferencesEntity prefs;

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReaderSettingsFailureCopyWith<ReaderSettingsFailure> get copyWith => _$ReaderSettingsFailureCopyWithImpl<ReaderSettingsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReaderSettingsFailure&&(identical(other.message, message) || other.message == message)&&(identical(other.prefs, prefs) || other.prefs == prefs));
}


@override
int get hashCode => Object.hash(runtimeType,message,prefs);

@override
String toString() {
  return 'ReaderSettingsState.failure(message: $message, prefs: $prefs)';
}


}

/// @nodoc
abstract mixin class $ReaderSettingsFailureCopyWith<$Res> implements $ReaderSettingsStateCopyWith<$Res> {
  factory $ReaderSettingsFailureCopyWith(ReaderSettingsFailure value, $Res Function(ReaderSettingsFailure) _then) = _$ReaderSettingsFailureCopyWithImpl;
@override @useResult
$Res call({
 String message, ReaderPreferencesEntity prefs
});


@override $ReaderPreferencesEntityCopyWith<$Res> get prefs;

}
/// @nodoc
class _$ReaderSettingsFailureCopyWithImpl<$Res>
    implements $ReaderSettingsFailureCopyWith<$Res> {
  _$ReaderSettingsFailureCopyWithImpl(this._self, this._then);

  final ReaderSettingsFailure _self;
  final $Res Function(ReaderSettingsFailure) _then;

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? prefs = null,}) {
  return _then(ReaderSettingsFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,null == prefs ? _self.prefs : prefs // ignore: cast_nullable_to_non_nullable
as ReaderPreferencesEntity,
  ));
}

/// Create a copy of ReaderSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReaderPreferencesEntityCopyWith<$Res> get prefs {
  
  return $ReaderPreferencesEntityCopyWith<$Res>(_self.prefs, (value) {
    return _then(_self.copyWith(prefs: value));
  });
}
}

/// @nodoc
mixin _$UnlockState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlockState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UnlockState()';
}


}

/// @nodoc
class $UnlockStateCopyWith<$Res>  {
$UnlockStateCopyWith(UnlockState _, $Res Function(UnlockState) __);
}


/// Adds pattern-matching-related methods to [UnlockState].
extension UnlockStatePatterns on UnlockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UnlockIdle value)?  idle,TResult Function( UnlockLoading value)?  loading,TResult Function( UnlockValid value)?  valid,TResult Function( UnlockError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UnlockIdle() when idle != null:
return idle(_that);case UnlockLoading() when loading != null:
return loading(_that);case UnlockValid() when valid != null:
return valid(_that);case UnlockError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UnlockIdle value)  idle,required TResult Function( UnlockLoading value)  loading,required TResult Function( UnlockValid value)  valid,required TResult Function( UnlockError value)  error,}){
final _that = this;
switch (_that) {
case UnlockIdle():
return idle(_that);case UnlockLoading():
return loading(_that);case UnlockValid():
return valid(_that);case UnlockError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UnlockIdle value)?  idle,TResult? Function( UnlockLoading value)?  loading,TResult? Function( UnlockValid value)?  valid,TResult? Function( UnlockError value)?  error,}){
final _that = this;
switch (_that) {
case UnlockIdle() when idle != null:
return idle(_that);case UnlockLoading() when loading != null:
return loading(_that);case UnlockValid() when valid != null:
return valid(_that);case UnlockError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  loading,TResult Function( String target,  String? mirrorUrl)?  valid,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UnlockIdle() when idle != null:
return idle();case UnlockLoading() when loading != null:
return loading();case UnlockValid() when valid != null:
return valid(_that.target,_that.mirrorUrl);case UnlockError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  loading,required TResult Function( String target,  String? mirrorUrl)  valid,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case UnlockIdle():
return idle();case UnlockLoading():
return loading();case UnlockValid():
return valid(_that.target,_that.mirrorUrl);case UnlockError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  loading,TResult? Function( String target,  String? mirrorUrl)?  valid,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case UnlockIdle() when idle != null:
return idle();case UnlockLoading() when loading != null:
return loading();case UnlockValid() when valid != null:
return valid(_that.target,_that.mirrorUrl);case UnlockError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class UnlockIdle implements UnlockState {
  const UnlockIdle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlockIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UnlockState.idle()';
}


}

/// @nodoc
class $UnlockIdleCopyWith<$Res> implements $UnlockStateCopyWith<$Res> {
$UnlockIdleCopyWith(UnlockIdle _, $Res Function(UnlockIdle) __);
}
/// @nodoc
class _$UnlockIdleCopyWithImpl<$Res>
    implements $UnlockIdleCopyWith<$Res> {
  _$UnlockIdleCopyWithImpl(this._self, this._then);

  final UnlockIdle _self;
  final $Res Function(UnlockIdle) _then;




}

/// @nodoc


class UnlockLoading implements UnlockState {
  const UnlockLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlockLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UnlockState.loading()';
}


}

/// @nodoc
class $UnlockLoadingCopyWith<$Res> implements $UnlockStateCopyWith<$Res> {
$UnlockLoadingCopyWith(UnlockLoading _, $Res Function(UnlockLoading) __);
}
/// @nodoc
class _$UnlockLoadingCopyWithImpl<$Res>
    implements $UnlockLoadingCopyWith<$Res> {
  _$UnlockLoadingCopyWithImpl(this._self, this._then);

  final UnlockLoading _self;
  final $Res Function(UnlockLoading) _then;




}

/// @nodoc


class UnlockValid implements UnlockState {
  const UnlockValid(this.target, {this.mirrorUrl});
  

 final  String target;
 final  String? mirrorUrl;

/// Create a copy of UnlockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnlockValidCopyWith<UnlockValid> get copyWith => _$UnlockValidCopyWithImpl<UnlockValid>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlockValid&&(identical(other.target, target) || other.target == target)&&(identical(other.mirrorUrl, mirrorUrl) || other.mirrorUrl == mirrorUrl));
}


@override
int get hashCode => Object.hash(runtimeType,target,mirrorUrl);

@override
String toString() {
  return 'UnlockState.valid(target: $target, mirrorUrl: $mirrorUrl)';
}


}

/// @nodoc
abstract mixin class $UnlockValidCopyWith<$Res> implements $UnlockStateCopyWith<$Res> {
  factory $UnlockValidCopyWith(UnlockValid value, $Res Function(UnlockValid) _then) = _$UnlockValidCopyWithImpl;
@useResult
$Res call({
 String target, String? mirrorUrl
});




}
/// @nodoc
class _$UnlockValidCopyWithImpl<$Res>
    implements $UnlockValidCopyWith<$Res> {
  _$UnlockValidCopyWithImpl(this._self, this._then);

  final UnlockValid _self;
  final $Res Function(UnlockValid) _then;

/// Create a copy of UnlockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? target = null,Object? mirrorUrl = freezed,}) {
  return _then(UnlockValid(
null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String,mirrorUrl: freezed == mirrorUrl ? _self.mirrorUrl : mirrorUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class UnlockError implements UnlockState {
  const UnlockError(this.message);
  

 final  String message;

/// Create a copy of UnlockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnlockErrorCopyWith<UnlockError> get copyWith => _$UnlockErrorCopyWithImpl<UnlockError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnlockError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UnlockState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $UnlockErrorCopyWith<$Res> implements $UnlockStateCopyWith<$Res> {
  factory $UnlockErrorCopyWith(UnlockError value, $Res Function(UnlockError) _then) = _$UnlockErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$UnlockErrorCopyWithImpl<$Res>
    implements $UnlockErrorCopyWith<$Res> {
  _$UnlockErrorCopyWithImpl(this._self, this._then);

  final UnlockError _self;
  final $Res Function(UnlockError) _then;

/// Create a copy of UnlockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(UnlockError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ShareIntakeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareIntakeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShareIntakeState()';
}


}

/// @nodoc
class $ShareIntakeStateCopyWith<$Res>  {
$ShareIntakeStateCopyWith(ShareIntakeState _, $Res Function(ShareIntakeState) __);
}


/// Adds pattern-matching-related methods to [ShareIntakeState].
extension ShareIntakeStatePatterns on ShareIntakeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ShareIntakeNone value)?  none,TResult Function( ShareIntakePending value)?  pending,TResult Function( ShareIntakeInvalid value)?  invalid,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ShareIntakeNone() when none != null:
return none(_that);case ShareIntakePending() when pending != null:
return pending(_that);case ShareIntakeInvalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ShareIntakeNone value)  none,required TResult Function( ShareIntakePending value)  pending,required TResult Function( ShareIntakeInvalid value)  invalid,}){
final _that = this;
switch (_that) {
case ShareIntakeNone():
return none(_that);case ShareIntakePending():
return pending(_that);case ShareIntakeInvalid():
return invalid(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ShareIntakeNone value)?  none,TResult? Function( ShareIntakePending value)?  pending,TResult? Function( ShareIntakeInvalid value)?  invalid,}){
final _that = this;
switch (_that) {
case ShareIntakeNone() when none != null:
return none(_that);case ShareIntakePending() when pending != null:
return pending(_that);case ShareIntakeInvalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  none,TResult Function( String url,  String rawText)?  pending,TResult Function( String rawText)?  invalid,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ShareIntakeNone() when none != null:
return none();case ShareIntakePending() when pending != null:
return pending(_that.url,_that.rawText);case ShareIntakeInvalid() when invalid != null:
return invalid(_that.rawText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  none,required TResult Function( String url,  String rawText)  pending,required TResult Function( String rawText)  invalid,}) {final _that = this;
switch (_that) {
case ShareIntakeNone():
return none();case ShareIntakePending():
return pending(_that.url,_that.rawText);case ShareIntakeInvalid():
return invalid(_that.rawText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  none,TResult? Function( String url,  String rawText)?  pending,TResult? Function( String rawText)?  invalid,}) {final _that = this;
switch (_that) {
case ShareIntakeNone() when none != null:
return none();case ShareIntakePending() when pending != null:
return pending(_that.url,_that.rawText);case ShareIntakeInvalid() when invalid != null:
return invalid(_that.rawText);case _:
  return null;

}
}

}

/// @nodoc


class ShareIntakeNone implements ShareIntakeState {
  const ShareIntakeNone();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareIntakeNone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ShareIntakeState.none()';
}


}

/// @nodoc
class $ShareIntakeNoneCopyWith<$Res> implements $ShareIntakeStateCopyWith<$Res> {
$ShareIntakeNoneCopyWith(ShareIntakeNone _, $Res Function(ShareIntakeNone) __);
}
/// @nodoc
class _$ShareIntakeNoneCopyWithImpl<$Res>
    implements $ShareIntakeNoneCopyWith<$Res> {
  _$ShareIntakeNoneCopyWithImpl(this._self, this._then);

  final ShareIntakeNone _self;
  final $Res Function(ShareIntakeNone) _then;




}

/// @nodoc


class ShareIntakePending implements ShareIntakeState {
  const ShareIntakePending({required this.url, required this.rawText});
  

 final  String url;
 final  String rawText;

/// Create a copy of ShareIntakeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareIntakePendingCopyWith<ShareIntakePending> get copyWith => _$ShareIntakePendingCopyWithImpl<ShareIntakePending>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareIntakePending&&(identical(other.url, url) || other.url == url)&&(identical(other.rawText, rawText) || other.rawText == rawText));
}


@override
int get hashCode => Object.hash(runtimeType,url,rawText);

@override
String toString() {
  return 'ShareIntakeState.pending(url: $url, rawText: $rawText)';
}


}

/// @nodoc
abstract mixin class $ShareIntakePendingCopyWith<$Res> implements $ShareIntakeStateCopyWith<$Res> {
  factory $ShareIntakePendingCopyWith(ShareIntakePending value, $Res Function(ShareIntakePending) _then) = _$ShareIntakePendingCopyWithImpl;
@useResult
$Res call({
 String url, String rawText
});




}
/// @nodoc
class _$ShareIntakePendingCopyWithImpl<$Res>
    implements $ShareIntakePendingCopyWith<$Res> {
  _$ShareIntakePendingCopyWithImpl(this._self, this._then);

  final ShareIntakePending _self;
  final $Res Function(ShareIntakePending) _then;

/// Create a copy of ShareIntakeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? url = null,Object? rawText = null,}) {
  return _then(ShareIntakePending(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ShareIntakeInvalid implements ShareIntakeState {
  const ShareIntakeInvalid({required this.rawText});
  

 final  String rawText;

/// Create a copy of ShareIntakeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareIntakeInvalidCopyWith<ShareIntakeInvalid> get copyWith => _$ShareIntakeInvalidCopyWithImpl<ShareIntakeInvalid>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareIntakeInvalid&&(identical(other.rawText, rawText) || other.rawText == rawText));
}


@override
int get hashCode => Object.hash(runtimeType,rawText);

@override
String toString() {
  return 'ShareIntakeState.invalid(rawText: $rawText)';
}


}

/// @nodoc
abstract mixin class $ShareIntakeInvalidCopyWith<$Res> implements $ShareIntakeStateCopyWith<$Res> {
  factory $ShareIntakeInvalidCopyWith(ShareIntakeInvalid value, $Res Function(ShareIntakeInvalid) _then) = _$ShareIntakeInvalidCopyWithImpl;
@useResult
$Res call({
 String rawText
});




}
/// @nodoc
class _$ShareIntakeInvalidCopyWithImpl<$Res>
    implements $ShareIntakeInvalidCopyWith<$Res> {
  _$ShareIntakeInvalidCopyWithImpl(this._self, this._then);

  final ShareIntakeInvalid _self;
  final $Res Function(ShareIntakeInvalid) _then;

/// Create a copy of ShareIntakeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rawText = null,}) {
  return _then(ShareIntakeInvalid(
rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
