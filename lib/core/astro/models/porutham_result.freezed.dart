// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'porutham_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PoruthamItem {

 PoruthamKind get kind; MatchStatus get status;/// Reason code used to pick the explanation text, e.g. `count`,
/// `sameGanam`, `enemyYoni`, `exception`.
 String get reason;/// Values interpolated into the explanation (counts, names...).
 Map<String, Object> get params;
/// Create a copy of PoruthamItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PoruthamItemCopyWith<PoruthamItem> get copyWith => _$PoruthamItemCopyWithImpl<PoruthamItem>(this as PoruthamItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PoruthamItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PoruthamItem&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&const DeepCollectionEquality().equals(other.params, _this.params));
}


@override
int get hashCode {
  final _this = this as PoruthamItem;
  return Object.hash(runtimeType,_this.kind,_this.status,_this.reason,const DeepCollectionEquality().hash(_this.params));
}

@override
String toString() {
  final _this = this as PoruthamItem;
  return 'PoruthamItem(kind: ${_this.kind}, status: ${_this.status}, reason: ${_this.reason}, params: ${_this.params})';
}


}

/// @nodoc
abstract mixin class $PoruthamItemCopyWith<$Res>  {
  factory $PoruthamItemCopyWith(PoruthamItem value, $Res Function(PoruthamItem) _then) = _$PoruthamItemCopyWithImpl;
@useResult
$Res call({
 PoruthamKind kind, MatchStatus status, String reason, Map<String, Object> params
});




}
/// @nodoc
class _$PoruthamItemCopyWithImpl<$Res>
    implements $PoruthamItemCopyWith<$Res> {
  _$PoruthamItemCopyWithImpl(this._self, this._then);

  final PoruthamItem _self;
  final $Res Function(PoruthamItem) _then;

/// Create a copy of PoruthamItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? status = null,Object? reason = null,Object? params = null,}) {
  return _then(PoruthamItem(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PoruthamKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MatchStatus,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, Object>,
  ));
}

}


/// Adds pattern-matching-related methods to [PoruthamItem].
extension PoruthamItemPatterns on PoruthamItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PoruthamItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PoruthamItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PoruthamItem value)  $default,){
final _that = this;
switch (_that) {
case _PoruthamItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PoruthamItem value)?  $default,){
final _that = this;
switch (_that) {
case _PoruthamItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PoruthamKind kind,  MatchStatus status,  String reason,  Map<String, Object> params)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PoruthamItem() when $default != null:
return $default(_that.kind,_that.status,_that.reason,_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PoruthamKind kind,  MatchStatus status,  String reason,  Map<String, Object> params)  $default,) {final _that = this;
switch (_that) {
case _PoruthamItem():
return $default(_that.kind,_that.status,_that.reason,_that.params);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PoruthamKind kind,  MatchStatus status,  String reason,  Map<String, Object> params)?  $default,) {final _that = this;
switch (_that) {
case _PoruthamItem() when $default != null:
return $default(_that.kind,_that.status,_that.reason,_that.params);case _:
  return null;

}
}

}

/// @nodoc


class _PoruthamItem implements PoruthamItem {
  const _PoruthamItem({required this.kind, required this.status, required this.reason,  Map<String, Object> params = const <String, Object>{}}): _params = params;
  

@override final  PoruthamKind kind;
@override final  MatchStatus status;
/// Reason code used to pick the explanation text, e.g. `count`,
/// `sameGanam`, `enemyYoni`, `exception`.
@override final  String reason;
/// Values interpolated into the explanation (counts, names...).
 final  Map<String, Object> _params;
/// Values interpolated into the explanation (counts, names...).
@override@JsonKey() Map<String, Object> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of PoruthamItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PoruthamItemCopyWith<_PoruthamItem> get copyWith => __$PoruthamItemCopyWithImpl<_PoruthamItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PoruthamItem&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.status, status) || other.status == status)&&(identical(other.reason, reason) || other.reason == reason)&&const DeepCollectionEquality().equals(other.params, _params));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,status,reason,const DeepCollectionEquality().hash(_params));
}

@override
String toString() {
    return 'PoruthamItem(kind: $kind, status: $status, reason: $reason, params: $params)';
}


}

/// @nodoc
abstract mixin class _$PoruthamItemCopyWith<$Res> implements $PoruthamItemCopyWith<$Res> {
  factory _$PoruthamItemCopyWith(_PoruthamItem value, $Res Function(_PoruthamItem) _then) = __$PoruthamItemCopyWithImpl;
@override @useResult
$Res call({
 PoruthamKind kind, MatchStatus status, String reason, Map<String, Object> params
});




}
/// @nodoc
class __$PoruthamItemCopyWithImpl<$Res>
    implements _$PoruthamItemCopyWith<$Res> {
  __$PoruthamItemCopyWithImpl(this._self, this._then);

  final _PoruthamItem _self;
  final $Res Function(_PoruthamItem) _then;

/// Create a copy of PoruthamItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? status = null,Object? reason = null,Object? params = null,}) {
  return _then(_PoruthamItem(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as PoruthamKind,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MatchStatus,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,params: null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, Object>,
  ));
}


}

/// @nodoc
mixin _$PoruthamPartner {

 int get nakshatra; int get rasi;
/// Create a copy of PoruthamPartner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PoruthamPartnerCopyWith<PoruthamPartner> get copyWith => _$PoruthamPartnerCopyWithImpl<PoruthamPartner>(this as PoruthamPartner, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PoruthamPartner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PoruthamPartner&&(identical(other.nakshatra, _this.nakshatra) || other.nakshatra == _this.nakshatra)&&(identical(other.rasi, _this.rasi) || other.rasi == _this.rasi));
}


@override
int get hashCode {
  final _this = this as PoruthamPartner;
  return Object.hash(runtimeType,_this.nakshatra,_this.rasi);
}

@override
String toString() {
  final _this = this as PoruthamPartner;
  return 'PoruthamPartner(nakshatra: ${_this.nakshatra}, rasi: ${_this.rasi})';
}


}

/// @nodoc
abstract mixin class $PoruthamPartnerCopyWith<$Res>  {
  factory $PoruthamPartnerCopyWith(PoruthamPartner value, $Res Function(PoruthamPartner) _then) = _$PoruthamPartnerCopyWithImpl;
@useResult
$Res call({
 int nakshatra, int rasi
});




}
/// @nodoc
class _$PoruthamPartnerCopyWithImpl<$Res>
    implements $PoruthamPartnerCopyWith<$Res> {
  _$PoruthamPartnerCopyWithImpl(this._self, this._then);

  final PoruthamPartner _self;
  final $Res Function(PoruthamPartner) _then;

/// Create a copy of PoruthamPartner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nakshatra = null,Object? rasi = null,}) {
  return _then(PoruthamPartner(
nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as int,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PoruthamPartner].
extension PoruthamPartnerPatterns on PoruthamPartner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PoruthamPartner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PoruthamPartner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PoruthamPartner value)  $default,){
final _that = this;
switch (_that) {
case _PoruthamPartner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PoruthamPartner value)?  $default,){
final _that = this;
switch (_that) {
case _PoruthamPartner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int nakshatra,  int rasi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PoruthamPartner() when $default != null:
return $default(_that.nakshatra,_that.rasi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int nakshatra,  int rasi)  $default,) {final _that = this;
switch (_that) {
case _PoruthamPartner():
return $default(_that.nakshatra,_that.rasi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int nakshatra,  int rasi)?  $default,) {final _that = this;
switch (_that) {
case _PoruthamPartner() when $default != null:
return $default(_that.nakshatra,_that.rasi);case _:
  return null;

}
}

}

/// @nodoc


class _PoruthamPartner implements PoruthamPartner {
  const _PoruthamPartner({required this.nakshatra, required this.rasi});
  

@override final  int nakshatra;
@override final  int rasi;

/// Create a copy of PoruthamPartner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PoruthamPartnerCopyWith<_PoruthamPartner> get copyWith => __$PoruthamPartnerCopyWithImpl<_PoruthamPartner>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PoruthamPartner&&(identical(other.nakshatra, nakshatra) || other.nakshatra == nakshatra)&&(identical(other.rasi, rasi) || other.rasi == rasi));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nakshatra,rasi);
}

@override
String toString() {
    return 'PoruthamPartner(nakshatra: $nakshatra, rasi: $rasi)';
}


}

/// @nodoc
abstract mixin class _$PoruthamPartnerCopyWith<$Res> implements $PoruthamPartnerCopyWith<$Res> {
  factory _$PoruthamPartnerCopyWith(_PoruthamPartner value, $Res Function(_PoruthamPartner) _then) = __$PoruthamPartnerCopyWithImpl;
@override @useResult
$Res call({
 int nakshatra, int rasi
});




}
/// @nodoc
class __$PoruthamPartnerCopyWithImpl<$Res>
    implements _$PoruthamPartnerCopyWith<$Res> {
  __$PoruthamPartnerCopyWithImpl(this._self, this._then);

  final _PoruthamPartner _self;
  final $Res Function(_PoruthamPartner) _then;

/// Create a copy of PoruthamPartner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nakshatra = null,Object? rasi = null,}) {
  return _then(_PoruthamPartner(
nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as int,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$PoruthamResult {

 PoruthamPartner get bride; PoruthamPartner get groom; List<PoruthamItem> get items;
/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PoruthamResultCopyWith<PoruthamResult> get copyWith => _$PoruthamResultCopyWithImpl<PoruthamResult>(this as PoruthamResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PoruthamResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PoruthamResult&&(identical(other.bride, _this.bride) || other.bride == _this.bride)&&(identical(other.groom, _this.groom) || other.groom == _this.groom)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as PoruthamResult;
  return Object.hash(runtimeType,_this.bride,_this.groom,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as PoruthamResult;
  return 'PoruthamResult(bride: ${_this.bride}, groom: ${_this.groom}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $PoruthamResultCopyWith<$Res>  {
  factory $PoruthamResultCopyWith(PoruthamResult value, $Res Function(PoruthamResult) _then) = _$PoruthamResultCopyWithImpl;
@useResult
$Res call({
 PoruthamPartner bride, PoruthamPartner groom, List<PoruthamItem> items
});


$PoruthamPartnerCopyWith<$Res> get bride;$PoruthamPartnerCopyWith<$Res> get groom;

}
/// @nodoc
class _$PoruthamResultCopyWithImpl<$Res>
    implements $PoruthamResultCopyWith<$Res> {
  _$PoruthamResultCopyWithImpl(this._self, this._then);

  final PoruthamResult _self;
  final $Res Function(PoruthamResult) _then;

/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bride = null,Object? groom = null,Object? items = null,}) {
  return _then(PoruthamResult(
bride: null == bride ? _self.bride : bride // ignore: cast_nullable_to_non_nullable
as PoruthamPartner,groom: null == groom ? _self.groom : groom // ignore: cast_nullable_to_non_nullable
as PoruthamPartner,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PoruthamItem>,
  ));
}
/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PoruthamPartnerCopyWith<$Res> get bride {
  
  return $PoruthamPartnerCopyWith<$Res>(_self.bride, (value) {
    return _then(_self.copyWith(bride: value));
  });
}/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PoruthamPartnerCopyWith<$Res> get groom {
  
  return $PoruthamPartnerCopyWith<$Res>(_self.groom, (value) {
    return _then(_self.copyWith(groom: value));
  });
}
}


/// Adds pattern-matching-related methods to [PoruthamResult].
extension PoruthamResultPatterns on PoruthamResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PoruthamResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PoruthamResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PoruthamResult value)  $default,){
final _that = this;
switch (_that) {
case _PoruthamResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PoruthamResult value)?  $default,){
final _that = this;
switch (_that) {
case _PoruthamResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PoruthamPartner bride,  PoruthamPartner groom,  List<PoruthamItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PoruthamResult() when $default != null:
return $default(_that.bride,_that.groom,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PoruthamPartner bride,  PoruthamPartner groom,  List<PoruthamItem> items)  $default,) {final _that = this;
switch (_that) {
case _PoruthamResult():
return $default(_that.bride,_that.groom,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PoruthamPartner bride,  PoruthamPartner groom,  List<PoruthamItem> items)?  $default,) {final _that = this;
switch (_that) {
case _PoruthamResult() when $default != null:
return $default(_that.bride,_that.groom,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _PoruthamResult extends PoruthamResult {
  const _PoruthamResult({required this.bride, required this.groom, required  List<PoruthamItem> items}): _items = items,super._();
  

@override final  PoruthamPartner bride;
@override final  PoruthamPartner groom;
 final  List<PoruthamItem> _items;
@override List<PoruthamItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PoruthamResultCopyWith<_PoruthamResult> get copyWith => __$PoruthamResultCopyWithImpl<_PoruthamResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PoruthamResult&&(identical(other.bride, bride) || other.bride == bride)&&(identical(other.groom, groom) || other.groom == groom)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,bride,groom,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'PoruthamResult(bride: $bride, groom: $groom, items: $items)';
}


}

/// @nodoc
abstract mixin class _$PoruthamResultCopyWith<$Res> implements $PoruthamResultCopyWith<$Res> {
  factory _$PoruthamResultCopyWith(_PoruthamResult value, $Res Function(_PoruthamResult) _then) = __$PoruthamResultCopyWithImpl;
@override @useResult
$Res call({
 PoruthamPartner bride, PoruthamPartner groom, List<PoruthamItem> items
});


@override $PoruthamPartnerCopyWith<$Res> get bride;@override $PoruthamPartnerCopyWith<$Res> get groom;

}
/// @nodoc
class __$PoruthamResultCopyWithImpl<$Res>
    implements _$PoruthamResultCopyWith<$Res> {
  __$PoruthamResultCopyWithImpl(this._self, this._then);

  final _PoruthamResult _self;
  final $Res Function(_PoruthamResult) _then;

/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bride = null,Object? groom = null,Object? items = null,}) {
  return _then(_PoruthamResult(
bride: null == bride ? _self.bride : bride // ignore: cast_nullable_to_non_nullable
as PoruthamPartner,groom: null == groom ? _self.groom : groom // ignore: cast_nullable_to_non_nullable
as PoruthamPartner,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PoruthamItem>,
  ));
}

/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PoruthamPartnerCopyWith<$Res> get bride {
  
  return $PoruthamPartnerCopyWith<$Res>(_self.bride, (value) {
    return _then(_self.copyWith(bride: value));
  });
}/// Create a copy of PoruthamResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PoruthamPartnerCopyWith<$Res> get groom {
  
  return $PoruthamPartnerCopyWith<$Res>(_self.groom, (value) {
    return _then(_self.copyWith(groom: value));
  });
}
}

// dart format on
