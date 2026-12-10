// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pagination_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginationEntity<T> {

 List<T> get items; int get page; int get perPage; int get total;
/// Create a copy of PaginationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginationEntityCopyWith<T, PaginationEntity<T>> get copyWith => _$PaginationEntityCopyWithImpl<T, PaginationEntity<T>>(this as PaginationEntity<T>, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginationEntity<T>&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,perPage,total);

@override
String toString() {
  return 'PaginationEntity<$T>(items: $items, page: $page, perPage: $perPage, total: $total)';
}


}

/// @nodoc
abstract mixin class $PaginationEntityCopyWith<T,$Res>  {
  factory $PaginationEntityCopyWith(PaginationEntity<T> value, $Res Function(PaginationEntity<T>) _then) = _$PaginationEntityCopyWithImpl;
@useResult
$Res call({
 List<T> items, int page, int perPage, int total
});




}
/// @nodoc
class _$PaginationEntityCopyWithImpl<T,$Res>
    implements $PaginationEntityCopyWith<T, $Res> {
  _$PaginationEntityCopyWithImpl(this._self, this._then);

  final PaginationEntity<T> _self;
  final $Res Function(PaginationEntity<T>) _then;

/// Create a copy of PaginationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? perPage = null,Object? total = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginationEntity].
extension PaginationEntityPatterns<T> on PaginationEntity<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginationEntity<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginationEntity<T> value)  $default,){
final _that = this;
switch (_that) {
case _PaginationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginationEntity<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PaginationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int page,  int perPage,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginationEntity() when $default != null:
return $default(_that.items,_that.page,_that.perPage,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int page,  int perPage,  int total)  $default,) {final _that = this;
switch (_that) {
case _PaginationEntity():
return $default(_that.items,_that.page,_that.perPage,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int page,  int perPage,  int total)?  $default,) {final _that = this;
switch (_that) {
case _PaginationEntity() when $default != null:
return $default(_that.items,_that.page,_that.perPage,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _PaginationEntity<T> extends PaginationEntity<T> {
  const _PaginationEntity({required final  List<T> items, this.page = 1, this.perPage = 20, this.total = 0}): _items = items,super._();
  

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  int perPage;
@override@JsonKey() final  int total;

/// Create a copy of PaginationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginationEntityCopyWith<T, _PaginationEntity<T>> get copyWith => __$PaginationEntityCopyWithImpl<T, _PaginationEntity<T>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginationEntity<T>&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.perPage, perPage) || other.perPage == perPage)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,perPage,total);

@override
String toString() {
  return 'PaginationEntity<$T>(items: $items, page: $page, perPage: $perPage, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PaginationEntityCopyWith<T,$Res> implements $PaginationEntityCopyWith<T, $Res> {
  factory _$PaginationEntityCopyWith(_PaginationEntity<T> value, $Res Function(_PaginationEntity<T>) _then) = __$PaginationEntityCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int page, int perPage, int total
});




}
/// @nodoc
class __$PaginationEntityCopyWithImpl<T,$Res>
    implements _$PaginationEntityCopyWith<T, $Res> {
  __$PaginationEntityCopyWithImpl(this._self, this._then);

  final _PaginationEntity<T> _self;
  final $Res Function(_PaginationEntity<T>) _then;

/// Create a copy of PaginationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? perPage = null,Object? total = null,}) {
  return _then(_PaginationEntity<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,perPage: null == perPage ? _self.perPage : perPage // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
