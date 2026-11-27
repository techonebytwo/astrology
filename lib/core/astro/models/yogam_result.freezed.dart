// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'yogam_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$YogamResult {

/// Stable identifier, also the key into `yogam.json` content.
 String get id; YogamKind get kind;/// Planets that form the combination.
 List<Planet> get planets;/// True when a classical cancellation (bhanga / exception) applies.
 bool get cancelled;/// Machine-readable reason codes (localised by the UI), e.g.
/// `fromLagna`, `ownSign`, `jupiterAspect`.
 List<String> get reasons;
/// Create a copy of YogamResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YogamResultCopyWith<YogamResult> get copyWith => _$YogamResultCopyWithImpl<YogamResult>(this as YogamResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as YogamResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YogamResult&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.planets, _this.planets)&&(identical(other.cancelled, _this.cancelled) || other.cancelled == _this.cancelled)&&const DeepCollectionEquality().equals(other.reasons, _this.reasons));
}


@override
int get hashCode {
  final _this = this as YogamResult;
  return Object.hash(runtimeType,_this.id,_this.kind,const DeepCollectionEquality().hash(_this.planets),_this.cancelled,const DeepCollectionEquality().hash(_this.reasons));
}

@override
String toString() {
  final _this = this as YogamResult;
  return 'YogamResult(id: ${_this.id}, kind: ${_this.kind}, planets: ${_this.planets}, cancelled: ${_this.cancelled}, reasons: ${_this.reasons})';
}


}

/// @nodoc
abstract mixin class $YogamResultCopyWith<$Res>  {
  factory $YogamResultCopyWith(YogamResult value, $Res Function(YogamResult) _then) = _$YogamResultCopyWithImpl;
@useResult
$Res call({
 String id, YogamKind kind, List<Planet> planets, bool cancelled, List<String> reasons
});




}
/// @nodoc
class _$YogamResultCopyWithImpl<$Res>
    implements $YogamResultCopyWith<$Res> {
  _$YogamResultCopyWithImpl(this._self, this._then);

  final YogamResult _self;
  final $Res Function(YogamResult) _then;

/// Create a copy of YogamResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? planets = null,Object? cancelled = null,Object? reasons = null,}) {
  return _then(YogamResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as YogamKind,planets: null == planets ? _self.planets : planets // ignore: cast_nullable_to_non_nullable
as List<Planet>,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,reasons: null == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [YogamResult].
extension YogamResultPatterns on YogamResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _YogamResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _YogamResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _YogamResult value)  $default,){
final _that = this;
switch (_that) {
case _YogamResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _YogamResult value)?  $default,){
final _that = this;
switch (_that) {
case _YogamResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  YogamKind kind,  List<Planet> planets,  bool cancelled,  List<String> reasons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _YogamResult() when $default != null:
return $default(_that.id,_that.kind,_that.planets,_that.cancelled,_that.reasons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  YogamKind kind,  List<Planet> planets,  bool cancelled,  List<String> reasons)  $default,) {final _that = this;
switch (_that) {
case _YogamResult():
return $default(_that.id,_that.kind,_that.planets,_that.cancelled,_that.reasons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  YogamKind kind,  List<Planet> planets,  bool cancelled,  List<String> reasons)?  $default,) {final _that = this;
switch (_that) {
case _YogamResult() when $default != null:
return $default(_that.id,_that.kind,_that.planets,_that.cancelled,_that.reasons);case _:
  return null;

}
}

}

/// @nodoc


class _YogamResult implements YogamResult {
  const _YogamResult({required this.id, required this.kind,  List<Planet> planets = const <Planet>[], this.cancelled = false,  List<String> reasons = const <String>[]}): _planets = planets,_reasons = reasons;
  

/// Stable identifier, also the key into `yogam.json` content.
@override final  String id;
@override final  YogamKind kind;
/// Planets that form the combination.
 final  List<Planet> _planets;
/// Planets that form the combination.
@override@JsonKey() List<Planet> get planets {
  if (_planets is EqualUnmodifiableListView) return _planets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_planets);
}

/// True when a classical cancellation (bhanga / exception) applies.
@override@JsonKey() final  bool cancelled;
/// Machine-readable reason codes (localised by the UI), e.g.
/// `fromLagna`, `ownSign`, `jupiterAspect`.
 final  List<String> _reasons;
/// Machine-readable reason codes (localised by the UI), e.g.
/// `fromLagna`, `ownSign`, `jupiterAspect`.
@override@JsonKey() List<String> get reasons {
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reasons);
}


/// Create a copy of YogamResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YogamResultCopyWith<_YogamResult> get copyWith => __$YogamResultCopyWithImpl<_YogamResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _YogamResult&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.planets, _planets)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&const DeepCollectionEquality().equals(other.reasons, _reasons));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,const DeepCollectionEquality().hash(_planets),cancelled,const DeepCollectionEquality().hash(_reasons));
}

@override
String toString() {
    return 'YogamResult(id: $id, kind: $kind, planets: $planets, cancelled: $cancelled, reasons: $reasons)';
}


}

/// @nodoc
abstract mixin class _$YogamResultCopyWith<$Res> implements $YogamResultCopyWith<$Res> {
  factory _$YogamResultCopyWith(_YogamResult value, $Res Function(_YogamResult) _then) = __$YogamResultCopyWithImpl;
@override @useResult
$Res call({
 String id, YogamKind kind, List<Planet> planets, bool cancelled, List<String> reasons
});




}
/// @nodoc
class __$YogamResultCopyWithImpl<$Res>
    implements _$YogamResultCopyWith<$Res> {
  __$YogamResultCopyWithImpl(this._self, this._then);

  final _YogamResult _self;
  final $Res Function(_YogamResult) _then;

/// Create a copy of YogamResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? planets = null,Object? cancelled = null,Object? reasons = null,}) {
  return _then(_YogamResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as YogamKind,planets: null == planets ? _self._planets : planets // ignore: cast_nullable_to_non_nullable
as List<Planet>,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as bool,reasons: null == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
