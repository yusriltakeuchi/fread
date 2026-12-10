// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mirror_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MirrorSourceEntity {

 String get id; String get name; String get displayUrl; String get urlTemplate; List<String> get aliases;@JsonKey(unknownEnumValue: MirrorKind.native) MirrorKind get kind; int get order;
/// Create a copy of MirrorSourceEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorSourceEntityCopyWith<MirrorSourceEntity> get copyWith => _$MirrorSourceEntityCopyWithImpl<MirrorSourceEntity>(this as MirrorSourceEntity, _$identity);

  /// Serializes this MirrorSourceEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorSourceEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.displayUrl, displayUrl) || other.displayUrl == displayUrl)&&(identical(other.urlTemplate, urlTemplate) || other.urlTemplate == urlTemplate)&&const DeepCollectionEquality().equals(other.aliases, aliases)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,displayUrl,urlTemplate,const DeepCollectionEquality().hash(aliases),kind,order);

@override
String toString() {
  return 'MirrorSourceEntity(id: $id, name: $name, displayUrl: $displayUrl, urlTemplate: $urlTemplate, aliases: $aliases, kind: $kind, order: $order)';
}


}

/// @nodoc
abstract mixin class $MirrorSourceEntityCopyWith<$Res>  {
  factory $MirrorSourceEntityCopyWith(MirrorSourceEntity value, $Res Function(MirrorSourceEntity) _then) = _$MirrorSourceEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String displayUrl, String urlTemplate, List<String> aliases,@JsonKey(unknownEnumValue: MirrorKind.native) MirrorKind kind, int order
});




}
/// @nodoc
class _$MirrorSourceEntityCopyWithImpl<$Res>
    implements $MirrorSourceEntityCopyWith<$Res> {
  _$MirrorSourceEntityCopyWithImpl(this._self, this._then);

  final MirrorSourceEntity _self;
  final $Res Function(MirrorSourceEntity) _then;

/// Create a copy of MirrorSourceEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? displayUrl = null,Object? urlTemplate = null,Object? aliases = null,Object? kind = null,Object? order = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayUrl: null == displayUrl ? _self.displayUrl : displayUrl // ignore: cast_nullable_to_non_nullable
as String,urlTemplate: null == urlTemplate ? _self.urlTemplate : urlTemplate // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MirrorKind,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MirrorSourceEntity].
extension MirrorSourceEntityPatterns on MirrorSourceEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MirrorSourceEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MirrorSourceEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MirrorSourceEntity value)  $default,){
final _that = this;
switch (_that) {
case _MirrorSourceEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MirrorSourceEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MirrorSourceEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String displayUrl,  String urlTemplate,  List<String> aliases, @JsonKey(unknownEnumValue: MirrorKind.native)  MirrorKind kind,  int order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MirrorSourceEntity() when $default != null:
return $default(_that.id,_that.name,_that.displayUrl,_that.urlTemplate,_that.aliases,_that.kind,_that.order);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String displayUrl,  String urlTemplate,  List<String> aliases, @JsonKey(unknownEnumValue: MirrorKind.native)  MirrorKind kind,  int order)  $default,) {final _that = this;
switch (_that) {
case _MirrorSourceEntity():
return $default(_that.id,_that.name,_that.displayUrl,_that.urlTemplate,_that.aliases,_that.kind,_that.order);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String displayUrl,  String urlTemplate,  List<String> aliases, @JsonKey(unknownEnumValue: MirrorKind.native)  MirrorKind kind,  int order)?  $default,) {final _that = this;
switch (_that) {
case _MirrorSourceEntity() when $default != null:
return $default(_that.id,_that.name,_that.displayUrl,_that.urlTemplate,_that.aliases,_that.kind,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MirrorSourceEntity implements MirrorSourceEntity {
  const _MirrorSourceEntity({required this.id, required this.name, required this.displayUrl, required this.urlTemplate, final  List<String> aliases = const <String>[], @JsonKey(unknownEnumValue: MirrorKind.native) this.kind = MirrorKind.native, this.order = 0}): _aliases = aliases;
  factory _MirrorSourceEntity.fromJson(Map<String, dynamic> json) => _$MirrorSourceEntityFromJson(json);

@override final  String id;
@override final  String name;
@override final  String displayUrl;
@override final  String urlTemplate;
 final  List<String> _aliases;
@override@JsonKey() List<String> get aliases {
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aliases);
}

@override@JsonKey(unknownEnumValue: MirrorKind.native) final  MirrorKind kind;
@override@JsonKey() final  int order;

/// Create a copy of MirrorSourceEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MirrorSourceEntityCopyWith<_MirrorSourceEntity> get copyWith => __$MirrorSourceEntityCopyWithImpl<_MirrorSourceEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MirrorSourceEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MirrorSourceEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.displayUrl, displayUrl) || other.displayUrl == displayUrl)&&(identical(other.urlTemplate, urlTemplate) || other.urlTemplate == urlTemplate)&&const DeepCollectionEquality().equals(other._aliases, _aliases)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,displayUrl,urlTemplate,const DeepCollectionEquality().hash(_aliases),kind,order);

@override
String toString() {
  return 'MirrorSourceEntity(id: $id, name: $name, displayUrl: $displayUrl, urlTemplate: $urlTemplate, aliases: $aliases, kind: $kind, order: $order)';
}


}

/// @nodoc
abstract mixin class _$MirrorSourceEntityCopyWith<$Res> implements $MirrorSourceEntityCopyWith<$Res> {
  factory _$MirrorSourceEntityCopyWith(_MirrorSourceEntity value, $Res Function(_MirrorSourceEntity) _then) = __$MirrorSourceEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String displayUrl, String urlTemplate, List<String> aliases,@JsonKey(unknownEnumValue: MirrorKind.native) MirrorKind kind, int order
});




}
/// @nodoc
class __$MirrorSourceEntityCopyWithImpl<$Res>
    implements _$MirrorSourceEntityCopyWith<$Res> {
  __$MirrorSourceEntityCopyWithImpl(this._self, this._then);

  final _MirrorSourceEntity _self;
  final $Res Function(_MirrorSourceEntity) _then;

/// Create a copy of MirrorSourceEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? displayUrl = null,Object? urlTemplate = null,Object? aliases = null,Object? kind = null,Object? order = null,}) {
  return _then(_MirrorSourceEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,displayUrl: null == displayUrl ? _self.displayUrl : displayUrl // ignore: cast_nullable_to_non_nullable
as String,urlTemplate: null == urlTemplate ? _self.urlTemplate : urlTemplate // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as MirrorKind,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MirrorHealthEntity {

 String get mirrorId;@JsonKey(unknownEnumValue: MirrorStatus.unknown) MirrorStatus get status; int get consecutiveFailures; DateTime? get lastSuccessAt; DateTime? get lastFailureAt; int? get latencyMs;@JsonKey(unknownEnumValue: ErrorCode.unknown) ErrorCode? get lastErrorCode; String? get lastErrorMessage;
/// Create a copy of MirrorHealthEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MirrorHealthEntityCopyWith<MirrorHealthEntity> get copyWith => _$MirrorHealthEntityCopyWithImpl<MirrorHealthEntity>(this as MirrorHealthEntity, _$identity);

  /// Serializes this MirrorHealthEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MirrorHealthEntity&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId)&&(identical(other.status, status) || other.status == status)&&(identical(other.consecutiveFailures, consecutiveFailures) || other.consecutiveFailures == consecutiveFailures)&&(identical(other.lastSuccessAt, lastSuccessAt) || other.lastSuccessAt == lastSuccessAt)&&(identical(other.lastFailureAt, lastFailureAt) || other.lastFailureAt == lastFailureAt)&&(identical(other.latencyMs, latencyMs) || other.latencyMs == latencyMs)&&(identical(other.lastErrorCode, lastErrorCode) || other.lastErrorCode == lastErrorCode)&&(identical(other.lastErrorMessage, lastErrorMessage) || other.lastErrorMessage == lastErrorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mirrorId,status,consecutiveFailures,lastSuccessAt,lastFailureAt,latencyMs,lastErrorCode,lastErrorMessage);

@override
String toString() {
  return 'MirrorHealthEntity(mirrorId: $mirrorId, status: $status, consecutiveFailures: $consecutiveFailures, lastSuccessAt: $lastSuccessAt, lastFailureAt: $lastFailureAt, latencyMs: $latencyMs, lastErrorCode: $lastErrorCode, lastErrorMessage: $lastErrorMessage)';
}


}

/// @nodoc
abstract mixin class $MirrorHealthEntityCopyWith<$Res>  {
  factory $MirrorHealthEntityCopyWith(MirrorHealthEntity value, $Res Function(MirrorHealthEntity) _then) = _$MirrorHealthEntityCopyWithImpl;
@useResult
$Res call({
 String mirrorId,@JsonKey(unknownEnumValue: MirrorStatus.unknown) MirrorStatus status, int consecutiveFailures, DateTime? lastSuccessAt, DateTime? lastFailureAt, int? latencyMs,@JsonKey(unknownEnumValue: ErrorCode.unknown) ErrorCode? lastErrorCode, String? lastErrorMessage
});




}
/// @nodoc
class _$MirrorHealthEntityCopyWithImpl<$Res>
    implements $MirrorHealthEntityCopyWith<$Res> {
  _$MirrorHealthEntityCopyWithImpl(this._self, this._then);

  final MirrorHealthEntity _self;
  final $Res Function(MirrorHealthEntity) _then;

/// Create a copy of MirrorHealthEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mirrorId = null,Object? status = null,Object? consecutiveFailures = null,Object? lastSuccessAt = freezed,Object? lastFailureAt = freezed,Object? latencyMs = freezed,Object? lastErrorCode = freezed,Object? lastErrorMessage = freezed,}) {
  return _then(_self.copyWith(
mirrorId: null == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MirrorStatus,consecutiveFailures: null == consecutiveFailures ? _self.consecutiveFailures : consecutiveFailures // ignore: cast_nullable_to_non_nullable
as int,lastSuccessAt: freezed == lastSuccessAt ? _self.lastSuccessAt : lastSuccessAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastFailureAt: freezed == lastFailureAt ? _self.lastFailureAt : lastFailureAt // ignore: cast_nullable_to_non_nullable
as DateTime?,latencyMs: freezed == latencyMs ? _self.latencyMs : latencyMs // ignore: cast_nullable_to_non_nullable
as int?,lastErrorCode: freezed == lastErrorCode ? _self.lastErrorCode : lastErrorCode // ignore: cast_nullable_to_non_nullable
as ErrorCode?,lastErrorMessage: freezed == lastErrorMessage ? _self.lastErrorMessage : lastErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MirrorHealthEntity].
extension MirrorHealthEntityPatterns on MirrorHealthEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MirrorHealthEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MirrorHealthEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MirrorHealthEntity value)  $default,){
final _that = this;
switch (_that) {
case _MirrorHealthEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MirrorHealthEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MirrorHealthEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mirrorId, @JsonKey(unknownEnumValue: MirrorStatus.unknown)  MirrorStatus status,  int consecutiveFailures,  DateTime? lastSuccessAt,  DateTime? lastFailureAt,  int? latencyMs, @JsonKey(unknownEnumValue: ErrorCode.unknown)  ErrorCode? lastErrorCode,  String? lastErrorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MirrorHealthEntity() when $default != null:
return $default(_that.mirrorId,_that.status,_that.consecutiveFailures,_that.lastSuccessAt,_that.lastFailureAt,_that.latencyMs,_that.lastErrorCode,_that.lastErrorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mirrorId, @JsonKey(unknownEnumValue: MirrorStatus.unknown)  MirrorStatus status,  int consecutiveFailures,  DateTime? lastSuccessAt,  DateTime? lastFailureAt,  int? latencyMs, @JsonKey(unknownEnumValue: ErrorCode.unknown)  ErrorCode? lastErrorCode,  String? lastErrorMessage)  $default,) {final _that = this;
switch (_that) {
case _MirrorHealthEntity():
return $default(_that.mirrorId,_that.status,_that.consecutiveFailures,_that.lastSuccessAt,_that.lastFailureAt,_that.latencyMs,_that.lastErrorCode,_that.lastErrorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mirrorId, @JsonKey(unknownEnumValue: MirrorStatus.unknown)  MirrorStatus status,  int consecutiveFailures,  DateTime? lastSuccessAt,  DateTime? lastFailureAt,  int? latencyMs, @JsonKey(unknownEnumValue: ErrorCode.unknown)  ErrorCode? lastErrorCode,  String? lastErrorMessage)?  $default,) {final _that = this;
switch (_that) {
case _MirrorHealthEntity() when $default != null:
return $default(_that.mirrorId,_that.status,_that.consecutiveFailures,_that.lastSuccessAt,_that.lastFailureAt,_that.latencyMs,_that.lastErrorCode,_that.lastErrorMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MirrorHealthEntity extends MirrorHealthEntity {
  const _MirrorHealthEntity({required this.mirrorId, @JsonKey(unknownEnumValue: MirrorStatus.unknown) this.status = MirrorStatus.unknown, this.consecutiveFailures = 0, this.lastSuccessAt, this.lastFailureAt, this.latencyMs, @JsonKey(unknownEnumValue: ErrorCode.unknown) this.lastErrorCode, this.lastErrorMessage}): super._();
  factory _MirrorHealthEntity.fromJson(Map<String, dynamic> json) => _$MirrorHealthEntityFromJson(json);

@override final  String mirrorId;
@override@JsonKey(unknownEnumValue: MirrorStatus.unknown) final  MirrorStatus status;
@override@JsonKey() final  int consecutiveFailures;
@override final  DateTime? lastSuccessAt;
@override final  DateTime? lastFailureAt;
@override final  int? latencyMs;
@override@JsonKey(unknownEnumValue: ErrorCode.unknown) final  ErrorCode? lastErrorCode;
@override final  String? lastErrorMessage;

/// Create a copy of MirrorHealthEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MirrorHealthEntityCopyWith<_MirrorHealthEntity> get copyWith => __$MirrorHealthEntityCopyWithImpl<_MirrorHealthEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MirrorHealthEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MirrorHealthEntity&&(identical(other.mirrorId, mirrorId) || other.mirrorId == mirrorId)&&(identical(other.status, status) || other.status == status)&&(identical(other.consecutiveFailures, consecutiveFailures) || other.consecutiveFailures == consecutiveFailures)&&(identical(other.lastSuccessAt, lastSuccessAt) || other.lastSuccessAt == lastSuccessAt)&&(identical(other.lastFailureAt, lastFailureAt) || other.lastFailureAt == lastFailureAt)&&(identical(other.latencyMs, latencyMs) || other.latencyMs == latencyMs)&&(identical(other.lastErrorCode, lastErrorCode) || other.lastErrorCode == lastErrorCode)&&(identical(other.lastErrorMessage, lastErrorMessage) || other.lastErrorMessage == lastErrorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,mirrorId,status,consecutiveFailures,lastSuccessAt,lastFailureAt,latencyMs,lastErrorCode,lastErrorMessage);

@override
String toString() {
  return 'MirrorHealthEntity(mirrorId: $mirrorId, status: $status, consecutiveFailures: $consecutiveFailures, lastSuccessAt: $lastSuccessAt, lastFailureAt: $lastFailureAt, latencyMs: $latencyMs, lastErrorCode: $lastErrorCode, lastErrorMessage: $lastErrorMessage)';
}


}

/// @nodoc
abstract mixin class _$MirrorHealthEntityCopyWith<$Res> implements $MirrorHealthEntityCopyWith<$Res> {
  factory _$MirrorHealthEntityCopyWith(_MirrorHealthEntity value, $Res Function(_MirrorHealthEntity) _then) = __$MirrorHealthEntityCopyWithImpl;
@override @useResult
$Res call({
 String mirrorId,@JsonKey(unknownEnumValue: MirrorStatus.unknown) MirrorStatus status, int consecutiveFailures, DateTime? lastSuccessAt, DateTime? lastFailureAt, int? latencyMs,@JsonKey(unknownEnumValue: ErrorCode.unknown) ErrorCode? lastErrorCode, String? lastErrorMessage
});




}
/// @nodoc
class __$MirrorHealthEntityCopyWithImpl<$Res>
    implements _$MirrorHealthEntityCopyWith<$Res> {
  __$MirrorHealthEntityCopyWithImpl(this._self, this._then);

  final _MirrorHealthEntity _self;
  final $Res Function(_MirrorHealthEntity) _then;

/// Create a copy of MirrorHealthEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mirrorId = null,Object? status = null,Object? consecutiveFailures = null,Object? lastSuccessAt = freezed,Object? lastFailureAt = freezed,Object? latencyMs = freezed,Object? lastErrorCode = freezed,Object? lastErrorMessage = freezed,}) {
  return _then(_MirrorHealthEntity(
mirrorId: null == mirrorId ? _self.mirrorId : mirrorId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MirrorStatus,consecutiveFailures: null == consecutiveFailures ? _self.consecutiveFailures : consecutiveFailures // ignore: cast_nullable_to_non_nullable
as int,lastSuccessAt: freezed == lastSuccessAt ? _self.lastSuccessAt : lastSuccessAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastFailureAt: freezed == lastFailureAt ? _self.lastFailureAt : lastFailureAt // ignore: cast_nullable_to_non_nullable
as DateTime?,latencyMs: freezed == latencyMs ? _self.latencyMs : latencyMs // ignore: cast_nullable_to_non_nullable
as int?,lastErrorCode: freezed == lastErrorCode ? _self.lastErrorCode : lastErrorCode // ignore: cast_nullable_to_non_nullable
as ErrorCode?,lastErrorMessage: freezed == lastErrorMessage ? _self.lastErrorMessage : lastErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
