// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chart.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlanetPosition {

 Planet get planet;/// Sidereal longitude in degrees [0, 360).
 double get longitude;/// Speed in longitude, degrees per day.
 double get speed; int get rasi; double get degreeInRasi; int get nakshatra; int get padam; Planet get nakshatraLord; bool get retrograde; bool get combust; Dignity get dignity; int get navamsaRasi;/// Whole-sign house from the Lagnam (1..12).
 int get house;
/// Create a copy of PlanetPosition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanetPositionCopyWith<PlanetPosition> get copyWith => _$PlanetPositionCopyWithImpl<PlanetPosition>(this as PlanetPosition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlanetPosition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanetPosition&&(identical(other.planet, _this.planet) || other.planet == _this.planet)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.speed, _this.speed) || other.speed == _this.speed)&&(identical(other.rasi, _this.rasi) || other.rasi == _this.rasi)&&(identical(other.degreeInRasi, _this.degreeInRasi) || other.degreeInRasi == _this.degreeInRasi)&&(identical(other.nakshatra, _this.nakshatra) || other.nakshatra == _this.nakshatra)&&(identical(other.padam, _this.padam) || other.padam == _this.padam)&&(identical(other.nakshatraLord, _this.nakshatraLord) || other.nakshatraLord == _this.nakshatraLord)&&(identical(other.retrograde, _this.retrograde) || other.retrograde == _this.retrograde)&&(identical(other.combust, _this.combust) || other.combust == _this.combust)&&(identical(other.dignity, _this.dignity) || other.dignity == _this.dignity)&&(identical(other.navamsaRasi, _this.navamsaRasi) || other.navamsaRasi == _this.navamsaRasi)&&(identical(other.house, _this.house) || other.house == _this.house));
}


@override
int get hashCode {
  final _this = this as PlanetPosition;
  return Object.hash(runtimeType,_this.planet,_this.longitude,_this.speed,_this.rasi,_this.degreeInRasi,_this.nakshatra,_this.padam,_this.nakshatraLord,_this.retrograde,_this.combust,_this.dignity,_this.navamsaRasi,_this.house);
}

@override
String toString() {
  final _this = this as PlanetPosition;
  return 'PlanetPosition(planet: ${_this.planet}, longitude: ${_this.longitude}, speed: ${_this.speed}, rasi: ${_this.rasi}, degreeInRasi: ${_this.degreeInRasi}, nakshatra: ${_this.nakshatra}, padam: ${_this.padam}, nakshatraLord: ${_this.nakshatraLord}, retrograde: ${_this.retrograde}, combust: ${_this.combust}, dignity: ${_this.dignity}, navamsaRasi: ${_this.navamsaRasi}, house: ${_this.house})';
}


}

/// @nodoc
abstract mixin class $PlanetPositionCopyWith<$Res>  {
  factory $PlanetPositionCopyWith(PlanetPosition value, $Res Function(PlanetPosition) _then) = _$PlanetPositionCopyWithImpl;
@useResult
$Res call({
 Planet planet, double longitude, double speed, int rasi, double degreeInRasi, int nakshatra, int padam, Planet nakshatraLord, bool retrograde, bool combust, Dignity dignity, int navamsaRasi, int house
});




}
/// @nodoc
class _$PlanetPositionCopyWithImpl<$Res>
    implements $PlanetPositionCopyWith<$Res> {
  _$PlanetPositionCopyWithImpl(this._self, this._then);

  final PlanetPosition _self;
  final $Res Function(PlanetPosition) _then;

/// Create a copy of PlanetPosition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? planet = null,Object? longitude = null,Object? speed = null,Object? rasi = null,Object? degreeInRasi = null,Object? nakshatra = null,Object? padam = null,Object? nakshatraLord = null,Object? retrograde = null,Object? combust = null,Object? dignity = null,Object? navamsaRasi = null,Object? house = null,}) {
  return _then(PlanetPosition(
planet: null == planet ? _self.planet : planet // ignore: cast_nullable_to_non_nullable
as Planet,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,degreeInRasi: null == degreeInRasi ? _self.degreeInRasi : degreeInRasi // ignore: cast_nullable_to_non_nullable
as double,nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as int,padam: null == padam ? _self.padam : padam // ignore: cast_nullable_to_non_nullable
as int,nakshatraLord: null == nakshatraLord ? _self.nakshatraLord : nakshatraLord // ignore: cast_nullable_to_non_nullable
as Planet,retrograde: null == retrograde ? _self.retrograde : retrograde // ignore: cast_nullable_to_non_nullable
as bool,combust: null == combust ? _self.combust : combust // ignore: cast_nullable_to_non_nullable
as bool,dignity: null == dignity ? _self.dignity : dignity // ignore: cast_nullable_to_non_nullable
as Dignity,navamsaRasi: null == navamsaRasi ? _self.navamsaRasi : navamsaRasi // ignore: cast_nullable_to_non_nullable
as int,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanetPosition].
extension PlanetPositionPatterns on PlanetPosition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanetPosition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanetPosition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanetPosition value)  $default,){
final _that = this;
switch (_that) {
case _PlanetPosition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanetPosition value)?  $default,){
final _that = this;
switch (_that) {
case _PlanetPosition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Planet planet,  double longitude,  double speed,  int rasi,  double degreeInRasi,  int nakshatra,  int padam,  Planet nakshatraLord,  bool retrograde,  bool combust,  Dignity dignity,  int navamsaRasi,  int house)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanetPosition() when $default != null:
return $default(_that.planet,_that.longitude,_that.speed,_that.rasi,_that.degreeInRasi,_that.nakshatra,_that.padam,_that.nakshatraLord,_that.retrograde,_that.combust,_that.dignity,_that.navamsaRasi,_that.house);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Planet planet,  double longitude,  double speed,  int rasi,  double degreeInRasi,  int nakshatra,  int padam,  Planet nakshatraLord,  bool retrograde,  bool combust,  Dignity dignity,  int navamsaRasi,  int house)  $default,) {final _that = this;
switch (_that) {
case _PlanetPosition():
return $default(_that.planet,_that.longitude,_that.speed,_that.rasi,_that.degreeInRasi,_that.nakshatra,_that.padam,_that.nakshatraLord,_that.retrograde,_that.combust,_that.dignity,_that.navamsaRasi,_that.house);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Planet planet,  double longitude,  double speed,  int rasi,  double degreeInRasi,  int nakshatra,  int padam,  Planet nakshatraLord,  bool retrograde,  bool combust,  Dignity dignity,  int navamsaRasi,  int house)?  $default,) {final _that = this;
switch (_that) {
case _PlanetPosition() when $default != null:
return $default(_that.planet,_that.longitude,_that.speed,_that.rasi,_that.degreeInRasi,_that.nakshatra,_that.padam,_that.nakshatraLord,_that.retrograde,_that.combust,_that.dignity,_that.navamsaRasi,_that.house);case _:
  return null;

}
}

}

/// @nodoc


class _PlanetPosition implements PlanetPosition {
  const _PlanetPosition({required this.planet, required this.longitude, required this.speed, required this.rasi, required this.degreeInRasi, required this.nakshatra, required this.padam, required this.nakshatraLord, required this.retrograde, required this.combust, required this.dignity, required this.navamsaRasi, required this.house});
  

@override final  Planet planet;
/// Sidereal longitude in degrees [0, 360).
@override final  double longitude;
/// Speed in longitude, degrees per day.
@override final  double speed;
@override final  int rasi;
@override final  double degreeInRasi;
@override final  int nakshatra;
@override final  int padam;
@override final  Planet nakshatraLord;
@override final  bool retrograde;
@override final  bool combust;
@override final  Dignity dignity;
@override final  int navamsaRasi;
/// Whole-sign house from the Lagnam (1..12).
@override final  int house;

/// Create a copy of PlanetPosition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanetPositionCopyWith<_PlanetPosition> get copyWith => __$PlanetPositionCopyWithImpl<_PlanetPosition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanetPosition&&(identical(other.planet, planet) || other.planet == planet)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rasi, rasi) || other.rasi == rasi)&&(identical(other.degreeInRasi, degreeInRasi) || other.degreeInRasi == degreeInRasi)&&(identical(other.nakshatra, nakshatra) || other.nakshatra == nakshatra)&&(identical(other.padam, padam) || other.padam == padam)&&(identical(other.nakshatraLord, nakshatraLord) || other.nakshatraLord == nakshatraLord)&&(identical(other.retrograde, retrograde) || other.retrograde == retrograde)&&(identical(other.combust, combust) || other.combust == combust)&&(identical(other.dignity, dignity) || other.dignity == dignity)&&(identical(other.navamsaRasi, navamsaRasi) || other.navamsaRasi == navamsaRasi)&&(identical(other.house, house) || other.house == house));
}


@override
int get hashCode {
    return Object.hash(runtimeType,planet,longitude,speed,rasi,degreeInRasi,nakshatra,padam,nakshatraLord,retrograde,combust,dignity,navamsaRasi,house);
}

@override
String toString() {
    return 'PlanetPosition(planet: $planet, longitude: $longitude, speed: $speed, rasi: $rasi, degreeInRasi: $degreeInRasi, nakshatra: $nakshatra, padam: $padam, nakshatraLord: $nakshatraLord, retrograde: $retrograde, combust: $combust, dignity: $dignity, navamsaRasi: $navamsaRasi, house: $house)';
}


}

/// @nodoc
abstract mixin class _$PlanetPositionCopyWith<$Res> implements $PlanetPositionCopyWith<$Res> {
  factory _$PlanetPositionCopyWith(_PlanetPosition value, $Res Function(_PlanetPosition) _then) = __$PlanetPositionCopyWithImpl;
@override @useResult
$Res call({
 Planet planet, double longitude, double speed, int rasi, double degreeInRasi, int nakshatra, int padam, Planet nakshatraLord, bool retrograde, bool combust, Dignity dignity, int navamsaRasi, int house
});




}
/// @nodoc
class __$PlanetPositionCopyWithImpl<$Res>
    implements _$PlanetPositionCopyWith<$Res> {
  __$PlanetPositionCopyWithImpl(this._self, this._then);

  final _PlanetPosition _self;
  final $Res Function(_PlanetPosition) _then;

/// Create a copy of PlanetPosition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? planet = null,Object? longitude = null,Object? speed = null,Object? rasi = null,Object? degreeInRasi = null,Object? nakshatra = null,Object? padam = null,Object? nakshatraLord = null,Object? retrograde = null,Object? combust = null,Object? dignity = null,Object? navamsaRasi = null,Object? house = null,}) {
  return _then(_PlanetPosition(
planet: null == planet ? _self.planet : planet // ignore: cast_nullable_to_non_nullable
as Planet,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,degreeInRasi: null == degreeInRasi ? _self.degreeInRasi : degreeInRasi // ignore: cast_nullable_to_non_nullable
as double,nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as int,padam: null == padam ? _self.padam : padam // ignore: cast_nullable_to_non_nullable
as int,nakshatraLord: null == nakshatraLord ? _self.nakshatraLord : nakshatraLord // ignore: cast_nullable_to_non_nullable
as Planet,retrograde: null == retrograde ? _self.retrograde : retrograde // ignore: cast_nullable_to_non_nullable
as bool,combust: null == combust ? _self.combust : combust // ignore: cast_nullable_to_non_nullable
as bool,dignity: null == dignity ? _self.dignity : dignity // ignore: cast_nullable_to_non_nullable
as Dignity,navamsaRasi: null == navamsaRasi ? _self.navamsaRasi : navamsaRasi // ignore: cast_nullable_to_non_nullable
as int,house: null == house ? _self.house : house // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$LagnaPosition {

 double get longitude; int get rasi; double get degreeInRasi; int get nakshatra; int get padam; int get navamsaRasi;
/// Create a copy of LagnaPosition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LagnaPositionCopyWith<LagnaPosition> get copyWith => _$LagnaPositionCopyWithImpl<LagnaPosition>(this as LagnaPosition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LagnaPosition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LagnaPosition&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.rasi, _this.rasi) || other.rasi == _this.rasi)&&(identical(other.degreeInRasi, _this.degreeInRasi) || other.degreeInRasi == _this.degreeInRasi)&&(identical(other.nakshatra, _this.nakshatra) || other.nakshatra == _this.nakshatra)&&(identical(other.padam, _this.padam) || other.padam == _this.padam)&&(identical(other.navamsaRasi, _this.navamsaRasi) || other.navamsaRasi == _this.navamsaRasi));
}


@override
int get hashCode {
  final _this = this as LagnaPosition;
  return Object.hash(runtimeType,_this.longitude,_this.rasi,_this.degreeInRasi,_this.nakshatra,_this.padam,_this.navamsaRasi);
}

@override
String toString() {
  final _this = this as LagnaPosition;
  return 'LagnaPosition(longitude: ${_this.longitude}, rasi: ${_this.rasi}, degreeInRasi: ${_this.degreeInRasi}, nakshatra: ${_this.nakshatra}, padam: ${_this.padam}, navamsaRasi: ${_this.navamsaRasi})';
}


}

/// @nodoc
abstract mixin class $LagnaPositionCopyWith<$Res>  {
  factory $LagnaPositionCopyWith(LagnaPosition value, $Res Function(LagnaPosition) _then) = _$LagnaPositionCopyWithImpl;
@useResult
$Res call({
 double longitude, int rasi, double degreeInRasi, int nakshatra, int padam, int navamsaRasi
});




}
/// @nodoc
class _$LagnaPositionCopyWithImpl<$Res>
    implements $LagnaPositionCopyWith<$Res> {
  _$LagnaPositionCopyWithImpl(this._self, this._then);

  final LagnaPosition _self;
  final $Res Function(LagnaPosition) _then;

/// Create a copy of LagnaPosition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? longitude = null,Object? rasi = null,Object? degreeInRasi = null,Object? nakshatra = null,Object? padam = null,Object? navamsaRasi = null,}) {
  return _then(LagnaPosition(
longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,degreeInRasi: null == degreeInRasi ? _self.degreeInRasi : degreeInRasi // ignore: cast_nullable_to_non_nullable
as double,nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as int,padam: null == padam ? _self.padam : padam // ignore: cast_nullable_to_non_nullable
as int,navamsaRasi: null == navamsaRasi ? _self.navamsaRasi : navamsaRasi // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LagnaPosition].
extension LagnaPositionPatterns on LagnaPosition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LagnaPosition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LagnaPosition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LagnaPosition value)  $default,){
final _that = this;
switch (_that) {
case _LagnaPosition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LagnaPosition value)?  $default,){
final _that = this;
switch (_that) {
case _LagnaPosition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double longitude,  int rasi,  double degreeInRasi,  int nakshatra,  int padam,  int navamsaRasi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LagnaPosition() when $default != null:
return $default(_that.longitude,_that.rasi,_that.degreeInRasi,_that.nakshatra,_that.padam,_that.navamsaRasi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double longitude,  int rasi,  double degreeInRasi,  int nakshatra,  int padam,  int navamsaRasi)  $default,) {final _that = this;
switch (_that) {
case _LagnaPosition():
return $default(_that.longitude,_that.rasi,_that.degreeInRasi,_that.nakshatra,_that.padam,_that.navamsaRasi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double longitude,  int rasi,  double degreeInRasi,  int nakshatra,  int padam,  int navamsaRasi)?  $default,) {final _that = this;
switch (_that) {
case _LagnaPosition() when $default != null:
return $default(_that.longitude,_that.rasi,_that.degreeInRasi,_that.nakshatra,_that.padam,_that.navamsaRasi);case _:
  return null;

}
}

}

/// @nodoc


class _LagnaPosition implements LagnaPosition {
  const _LagnaPosition({required this.longitude, required this.rasi, required this.degreeInRasi, required this.nakshatra, required this.padam, required this.navamsaRasi});
  

@override final  double longitude;
@override final  int rasi;
@override final  double degreeInRasi;
@override final  int nakshatra;
@override final  int padam;
@override final  int navamsaRasi;

/// Create a copy of LagnaPosition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LagnaPositionCopyWith<_LagnaPosition> get copyWith => __$LagnaPositionCopyWithImpl<_LagnaPosition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LagnaPosition&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.rasi, rasi) || other.rasi == rasi)&&(identical(other.degreeInRasi, degreeInRasi) || other.degreeInRasi == degreeInRasi)&&(identical(other.nakshatra, nakshatra) || other.nakshatra == nakshatra)&&(identical(other.padam, padam) || other.padam == padam)&&(identical(other.navamsaRasi, navamsaRasi) || other.navamsaRasi == navamsaRasi));
}


@override
int get hashCode {
    return Object.hash(runtimeType,longitude,rasi,degreeInRasi,nakshatra,padam,navamsaRasi);
}

@override
String toString() {
    return 'LagnaPosition(longitude: $longitude, rasi: $rasi, degreeInRasi: $degreeInRasi, nakshatra: $nakshatra, padam: $padam, navamsaRasi: $navamsaRasi)';
}


}

/// @nodoc
abstract mixin class _$LagnaPositionCopyWith<$Res> implements $LagnaPositionCopyWith<$Res> {
  factory _$LagnaPositionCopyWith(_LagnaPosition value, $Res Function(_LagnaPosition) _then) = __$LagnaPositionCopyWithImpl;
@override @useResult
$Res call({
 double longitude, int rasi, double degreeInRasi, int nakshatra, int padam, int navamsaRasi
});




}
/// @nodoc
class __$LagnaPositionCopyWithImpl<$Res>
    implements _$LagnaPositionCopyWith<$Res> {
  __$LagnaPositionCopyWithImpl(this._self, this._then);

  final _LagnaPosition _self;
  final $Res Function(_LagnaPosition) _then;

/// Create a copy of LagnaPosition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? longitude = null,Object? rasi = null,Object? degreeInRasi = null,Object? nakshatra = null,Object? padam = null,Object? navamsaRasi = null,}) {
  return _then(_LagnaPosition(
longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,degreeInRasi: null == degreeInRasi ? _self.degreeInRasi : degreeInRasi // ignore: cast_nullable_to_non_nullable
as double,nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as int,padam: null == padam ? _self.padam : padam // ignore: cast_nullable_to_non_nullable
as int,navamsaRasi: null == navamsaRasi ? _self.navamsaRasi : navamsaRasi // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Bhava {

/// 1..12
 int get number;/// Whole-sign rasi of this house.
 int get rasi; Planet get lord; List<Planet> get occupants;/// Sripati bhava madhya (house middle), sidereal degrees.
 double get madhya;/// Sripati bhava sandhi (house start), sidereal degrees.
 double get sandhi;
/// Create a copy of Bhava
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BhavaCopyWith<Bhava> get copyWith => _$BhavaCopyWithImpl<Bhava>(this as Bhava, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Bhava;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Bhava&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.rasi, _this.rasi) || other.rasi == _this.rasi)&&(identical(other.lord, _this.lord) || other.lord == _this.lord)&&const DeepCollectionEquality().equals(other.occupants, _this.occupants)&&(identical(other.madhya, _this.madhya) || other.madhya == _this.madhya)&&(identical(other.sandhi, _this.sandhi) || other.sandhi == _this.sandhi));
}


@override
int get hashCode {
  final _this = this as Bhava;
  return Object.hash(runtimeType,_this.number,_this.rasi,_this.lord,const DeepCollectionEquality().hash(_this.occupants),_this.madhya,_this.sandhi);
}

@override
String toString() {
  final _this = this as Bhava;
  return 'Bhava(number: ${_this.number}, rasi: ${_this.rasi}, lord: ${_this.lord}, occupants: ${_this.occupants}, madhya: ${_this.madhya}, sandhi: ${_this.sandhi})';
}


}

/// @nodoc
abstract mixin class $BhavaCopyWith<$Res>  {
  factory $BhavaCopyWith(Bhava value, $Res Function(Bhava) _then) = _$BhavaCopyWithImpl;
@useResult
$Res call({
 int number, int rasi, Planet lord, List<Planet> occupants, double madhya, double sandhi
});




}
/// @nodoc
class _$BhavaCopyWithImpl<$Res>
    implements $BhavaCopyWith<$Res> {
  _$BhavaCopyWithImpl(this._self, this._then);

  final Bhava _self;
  final $Res Function(Bhava) _then;

/// Create a copy of Bhava
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? number = null,Object? rasi = null,Object? lord = null,Object? occupants = null,Object? madhya = null,Object? sandhi = null,}) {
  return _then(Bhava(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,lord: null == lord ? _self.lord : lord // ignore: cast_nullable_to_non_nullable
as Planet,occupants: null == occupants ? _self.occupants : occupants // ignore: cast_nullable_to_non_nullable
as List<Planet>,madhya: null == madhya ? _self.madhya : madhya // ignore: cast_nullable_to_non_nullable
as double,sandhi: null == sandhi ? _self.sandhi : sandhi // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Bhava].
extension BhavaPatterns on Bhava {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Bhava value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Bhava() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Bhava value)  $default,){
final _that = this;
switch (_that) {
case _Bhava():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Bhava value)?  $default,){
final _that = this;
switch (_that) {
case _Bhava() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int number,  int rasi,  Planet lord,  List<Planet> occupants,  double madhya,  double sandhi)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Bhava() when $default != null:
return $default(_that.number,_that.rasi,_that.lord,_that.occupants,_that.madhya,_that.sandhi);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int number,  int rasi,  Planet lord,  List<Planet> occupants,  double madhya,  double sandhi)  $default,) {final _that = this;
switch (_that) {
case _Bhava():
return $default(_that.number,_that.rasi,_that.lord,_that.occupants,_that.madhya,_that.sandhi);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int number,  int rasi,  Planet lord,  List<Planet> occupants,  double madhya,  double sandhi)?  $default,) {final _that = this;
switch (_that) {
case _Bhava() when $default != null:
return $default(_that.number,_that.rasi,_that.lord,_that.occupants,_that.madhya,_that.sandhi);case _:
  return null;

}
}

}

/// @nodoc


class _Bhava implements Bhava {
  const _Bhava({required this.number, required this.rasi, required this.lord, required  List<Planet> occupants, required this.madhya, required this.sandhi}): _occupants = occupants;
  

/// 1..12
@override final  int number;
/// Whole-sign rasi of this house.
@override final  int rasi;
@override final  Planet lord;
 final  List<Planet> _occupants;
@override List<Planet> get occupants {
  if (_occupants is EqualUnmodifiableListView) return _occupants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_occupants);
}

/// Sripati bhava madhya (house middle), sidereal degrees.
@override final  double madhya;
/// Sripati bhava sandhi (house start), sidereal degrees.
@override final  double sandhi;

/// Create a copy of Bhava
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BhavaCopyWith<_Bhava> get copyWith => __$BhavaCopyWithImpl<_Bhava>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Bhava&&(identical(other.number, number) || other.number == number)&&(identical(other.rasi, rasi) || other.rasi == rasi)&&(identical(other.lord, lord) || other.lord == lord)&&const DeepCollectionEquality().equals(other.occupants, _occupants)&&(identical(other.madhya, madhya) || other.madhya == madhya)&&(identical(other.sandhi, sandhi) || other.sandhi == sandhi));
}


@override
int get hashCode {
    return Object.hash(runtimeType,number,rasi,lord,const DeepCollectionEquality().hash(_occupants),madhya,sandhi);
}

@override
String toString() {
    return 'Bhava(number: $number, rasi: $rasi, lord: $lord, occupants: $occupants, madhya: $madhya, sandhi: $sandhi)';
}


}

/// @nodoc
abstract mixin class _$BhavaCopyWith<$Res> implements $BhavaCopyWith<$Res> {
  factory _$BhavaCopyWith(_Bhava value, $Res Function(_Bhava) _then) = __$BhavaCopyWithImpl;
@override @useResult
$Res call({
 int number, int rasi, Planet lord, List<Planet> occupants, double madhya, double sandhi
});




}
/// @nodoc
class __$BhavaCopyWithImpl<$Res>
    implements _$BhavaCopyWith<$Res> {
  __$BhavaCopyWithImpl(this._self, this._then);

  final _Bhava _self;
  final $Res Function(_Bhava) _then;

/// Create a copy of Bhava
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? number = null,Object? rasi = null,Object? lord = null,Object? occupants = null,Object? madhya = null,Object? sandhi = null,}) {
  return _then(_Bhava(
number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,rasi: null == rasi ? _self.rasi : rasi // ignore: cast_nullable_to_non_nullable
as int,lord: null == lord ? _self.lord : lord // ignore: cast_nullable_to_non_nullable
as Planet,occupants: null == occupants ? _self._occupants : occupants // ignore: cast_nullable_to_non_nullable
as List<Planet>,madhya: null == madhya ? _self.madhya : madhya // ignore: cast_nullable_to_non_nullable
as double,sandhi: null == sandhi ? _self.sandhi : sandhi // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$JathagamChart {

 BirthData get birth; AstroSettings get settings; DateTime get utc;/// Resolved UTC offset of the birth place on the birth date.
 Duration get utcOffset; double get julianDayUt; double get ayanamsaValue; LagnaPosition get lagna; List<PlanetPosition> get planets; List<Bhava> get bhavas; DasaBalance get dasaBalance; List<DasaPeriod> get dasas; List<YogamResult> get yogams;
/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JathagamChartCopyWith<JathagamChart> get copyWith => _$JathagamChartCopyWithImpl<JathagamChart>(this as JathagamChart, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JathagamChart;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JathagamChart&&(identical(other.birth, _this.birth) || other.birth == _this.birth)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&(identical(other.utc, _this.utc) || other.utc == _this.utc)&&(identical(other.utcOffset, _this.utcOffset) || other.utcOffset == _this.utcOffset)&&(identical(other.julianDayUt, _this.julianDayUt) || other.julianDayUt == _this.julianDayUt)&&(identical(other.ayanamsaValue, _this.ayanamsaValue) || other.ayanamsaValue == _this.ayanamsaValue)&&(identical(other.lagna, _this.lagna) || other.lagna == _this.lagna)&&const DeepCollectionEquality().equals(other.planets, _this.planets)&&const DeepCollectionEquality().equals(other.bhavas, _this.bhavas)&&(identical(other.dasaBalance, _this.dasaBalance) || other.dasaBalance == _this.dasaBalance)&&const DeepCollectionEquality().equals(other.dasas, _this.dasas)&&const DeepCollectionEquality().equals(other.yogams, _this.yogams));
}


@override
int get hashCode {
  final _this = this as JathagamChart;
  return Object.hash(runtimeType,_this.birth,_this.settings,_this.utc,_this.utcOffset,_this.julianDayUt,_this.ayanamsaValue,_this.lagna,const DeepCollectionEquality().hash(_this.planets),const DeepCollectionEquality().hash(_this.bhavas),_this.dasaBalance,const DeepCollectionEquality().hash(_this.dasas),const DeepCollectionEquality().hash(_this.yogams));
}

@override
String toString() {
  final _this = this as JathagamChart;
  return 'JathagamChart(birth: ${_this.birth}, settings: ${_this.settings}, utc: ${_this.utc}, utcOffset: ${_this.utcOffset}, julianDayUt: ${_this.julianDayUt}, ayanamsaValue: ${_this.ayanamsaValue}, lagna: ${_this.lagna}, planets: ${_this.planets}, bhavas: ${_this.bhavas}, dasaBalance: ${_this.dasaBalance}, dasas: ${_this.dasas}, yogams: ${_this.yogams})';
}


}

/// @nodoc
abstract mixin class $JathagamChartCopyWith<$Res>  {
  factory $JathagamChartCopyWith(JathagamChart value, $Res Function(JathagamChart) _then) = _$JathagamChartCopyWithImpl;
@useResult
$Res call({
 BirthData birth, AstroSettings settings, DateTime utc, Duration utcOffset, double julianDayUt, double ayanamsaValue, LagnaPosition lagna, List<PlanetPosition> planets, List<Bhava> bhavas, DasaBalance dasaBalance, List<DasaPeriod> dasas, List<YogamResult> yogams
});


$BirthDataCopyWith<$Res> get birth;$AstroSettingsCopyWith<$Res> get settings;$LagnaPositionCopyWith<$Res> get lagna;$DasaBalanceCopyWith<$Res> get dasaBalance;

}
/// @nodoc
class _$JathagamChartCopyWithImpl<$Res>
    implements $JathagamChartCopyWith<$Res> {
  _$JathagamChartCopyWithImpl(this._self, this._then);

  final JathagamChart _self;
  final $Res Function(JathagamChart) _then;

/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? birth = null,Object? settings = null,Object? utc = null,Object? utcOffset = null,Object? julianDayUt = null,Object? ayanamsaValue = null,Object? lagna = null,Object? planets = null,Object? bhavas = null,Object? dasaBalance = null,Object? dasas = null,Object? yogams = null,}) {
  return _then(JathagamChart(
birth: null == birth ? _self.birth : birth // ignore: cast_nullable_to_non_nullable
as BirthData,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AstroSettings,utc: null == utc ? _self.utc : utc // ignore: cast_nullable_to_non_nullable
as DateTime,utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,julianDayUt: null == julianDayUt ? _self.julianDayUt : julianDayUt // ignore: cast_nullable_to_non_nullable
as double,ayanamsaValue: null == ayanamsaValue ? _self.ayanamsaValue : ayanamsaValue // ignore: cast_nullable_to_non_nullable
as double,lagna: null == lagna ? _self.lagna : lagna // ignore: cast_nullable_to_non_nullable
as LagnaPosition,planets: null == planets ? _self.planets : planets // ignore: cast_nullable_to_non_nullable
as List<PlanetPosition>,bhavas: null == bhavas ? _self.bhavas : bhavas // ignore: cast_nullable_to_non_nullable
as List<Bhava>,dasaBalance: null == dasaBalance ? _self.dasaBalance : dasaBalance // ignore: cast_nullable_to_non_nullable
as DasaBalance,dasas: null == dasas ? _self.dasas : dasas // ignore: cast_nullable_to_non_nullable
as List<DasaPeriod>,yogams: null == yogams ? _self.yogams : yogams // ignore: cast_nullable_to_non_nullable
as List<YogamResult>,
  ));
}
/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BirthDataCopyWith<$Res> get birth {
  
  return $BirthDataCopyWith<$Res>(_self.birth, (value) {
    return _then(_self.copyWith(birth: value));
  });
}/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AstroSettingsCopyWith<$Res> get settings {
  
  return $AstroSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LagnaPositionCopyWith<$Res> get lagna {
  
  return $LagnaPositionCopyWith<$Res>(_self.lagna, (value) {
    return _then(_self.copyWith(lagna: value));
  });
}/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DasaBalanceCopyWith<$Res> get dasaBalance {
  
  return $DasaBalanceCopyWith<$Res>(_self.dasaBalance, (value) {
    return _then(_self.copyWith(dasaBalance: value));
  });
}
}


/// Adds pattern-matching-related methods to [JathagamChart].
extension JathagamChartPatterns on JathagamChart {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JathagamChart value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JathagamChart() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JathagamChart value)  $default,){
final _that = this;
switch (_that) {
case _JathagamChart():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JathagamChart value)?  $default,){
final _that = this;
switch (_that) {
case _JathagamChart() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BirthData birth,  AstroSettings settings,  DateTime utc,  Duration utcOffset,  double julianDayUt,  double ayanamsaValue,  LagnaPosition lagna,  List<PlanetPosition> planets,  List<Bhava> bhavas,  DasaBalance dasaBalance,  List<DasaPeriod> dasas,  List<YogamResult> yogams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JathagamChart() when $default != null:
return $default(_that.birth,_that.settings,_that.utc,_that.utcOffset,_that.julianDayUt,_that.ayanamsaValue,_that.lagna,_that.planets,_that.bhavas,_that.dasaBalance,_that.dasas,_that.yogams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BirthData birth,  AstroSettings settings,  DateTime utc,  Duration utcOffset,  double julianDayUt,  double ayanamsaValue,  LagnaPosition lagna,  List<PlanetPosition> planets,  List<Bhava> bhavas,  DasaBalance dasaBalance,  List<DasaPeriod> dasas,  List<YogamResult> yogams)  $default,) {final _that = this;
switch (_that) {
case _JathagamChart():
return $default(_that.birth,_that.settings,_that.utc,_that.utcOffset,_that.julianDayUt,_that.ayanamsaValue,_that.lagna,_that.planets,_that.bhavas,_that.dasaBalance,_that.dasas,_that.yogams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BirthData birth,  AstroSettings settings,  DateTime utc,  Duration utcOffset,  double julianDayUt,  double ayanamsaValue,  LagnaPosition lagna,  List<PlanetPosition> planets,  List<Bhava> bhavas,  DasaBalance dasaBalance,  List<DasaPeriod> dasas,  List<YogamResult> yogams)?  $default,) {final _that = this;
switch (_that) {
case _JathagamChart() when $default != null:
return $default(_that.birth,_that.settings,_that.utc,_that.utcOffset,_that.julianDayUt,_that.ayanamsaValue,_that.lagna,_that.planets,_that.bhavas,_that.dasaBalance,_that.dasas,_that.yogams);case _:
  return null;

}
}

}

/// @nodoc


class _JathagamChart extends JathagamChart {
  const _JathagamChart({required this.birth, required this.settings, required this.utc, required this.utcOffset, required this.julianDayUt, required this.ayanamsaValue, required this.lagna, required  List<PlanetPosition> planets, required  List<Bhava> bhavas, required this.dasaBalance, required  List<DasaPeriod> dasas, required  List<YogamResult> yogams}): _planets = planets,_bhavas = bhavas,_dasas = dasas,_yogams = yogams,super._();
  

@override final  BirthData birth;
@override final  AstroSettings settings;
@override final  DateTime utc;
/// Resolved UTC offset of the birth place on the birth date.
@override final  Duration utcOffset;
@override final  double julianDayUt;
@override final  double ayanamsaValue;
@override final  LagnaPosition lagna;
 final  List<PlanetPosition> _planets;
@override List<PlanetPosition> get planets {
  if (_planets is EqualUnmodifiableListView) return _planets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_planets);
}

 final  List<Bhava> _bhavas;
@override List<Bhava> get bhavas {
  if (_bhavas is EqualUnmodifiableListView) return _bhavas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bhavas);
}

@override final  DasaBalance dasaBalance;
 final  List<DasaPeriod> _dasas;
@override List<DasaPeriod> get dasas {
  if (_dasas is EqualUnmodifiableListView) return _dasas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dasas);
}

 final  List<YogamResult> _yogams;
@override List<YogamResult> get yogams {
  if (_yogams is EqualUnmodifiableListView) return _yogams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_yogams);
}


/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JathagamChartCopyWith<_JathagamChart> get copyWith => __$JathagamChartCopyWithImpl<_JathagamChart>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JathagamChart&&(identical(other.birth, birth) || other.birth == birth)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.utc, utc) || other.utc == utc)&&(identical(other.utcOffset, utcOffset) || other.utcOffset == utcOffset)&&(identical(other.julianDayUt, julianDayUt) || other.julianDayUt == julianDayUt)&&(identical(other.ayanamsaValue, ayanamsaValue) || other.ayanamsaValue == ayanamsaValue)&&(identical(other.lagna, lagna) || other.lagna == lagna)&&const DeepCollectionEquality().equals(other.planets, _planets)&&const DeepCollectionEquality().equals(other.bhavas, _bhavas)&&(identical(other.dasaBalance, dasaBalance) || other.dasaBalance == dasaBalance)&&const DeepCollectionEquality().equals(other.dasas, _dasas)&&const DeepCollectionEquality().equals(other.yogams, _yogams));
}


@override
int get hashCode {
    return Object.hash(runtimeType,birth,settings,utc,utcOffset,julianDayUt,ayanamsaValue,lagna,const DeepCollectionEquality().hash(_planets),const DeepCollectionEquality().hash(_bhavas),dasaBalance,const DeepCollectionEquality().hash(_dasas),const DeepCollectionEquality().hash(_yogams));
}

@override
String toString() {
    return 'JathagamChart(birth: $birth, settings: $settings, utc: $utc, utcOffset: $utcOffset, julianDayUt: $julianDayUt, ayanamsaValue: $ayanamsaValue, lagna: $lagna, planets: $planets, bhavas: $bhavas, dasaBalance: $dasaBalance, dasas: $dasas, yogams: $yogams)';
}


}

/// @nodoc
abstract mixin class _$JathagamChartCopyWith<$Res> implements $JathagamChartCopyWith<$Res> {
  factory _$JathagamChartCopyWith(_JathagamChart value, $Res Function(_JathagamChart) _then) = __$JathagamChartCopyWithImpl;
@override @useResult
$Res call({
 BirthData birth, AstroSettings settings, DateTime utc, Duration utcOffset, double julianDayUt, double ayanamsaValue, LagnaPosition lagna, List<PlanetPosition> planets, List<Bhava> bhavas, DasaBalance dasaBalance, List<DasaPeriod> dasas, List<YogamResult> yogams
});


@override $BirthDataCopyWith<$Res> get birth;@override $AstroSettingsCopyWith<$Res> get settings;@override $LagnaPositionCopyWith<$Res> get lagna;@override $DasaBalanceCopyWith<$Res> get dasaBalance;

}
/// @nodoc
class __$JathagamChartCopyWithImpl<$Res>
    implements _$JathagamChartCopyWith<$Res> {
  __$JathagamChartCopyWithImpl(this._self, this._then);

  final _JathagamChart _self;
  final $Res Function(_JathagamChart) _then;

/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? birth = null,Object? settings = null,Object? utc = null,Object? utcOffset = null,Object? julianDayUt = null,Object? ayanamsaValue = null,Object? lagna = null,Object? planets = null,Object? bhavas = null,Object? dasaBalance = null,Object? dasas = null,Object? yogams = null,}) {
  return _then(_JathagamChart(
birth: null == birth ? _self.birth : birth // ignore: cast_nullable_to_non_nullable
as BirthData,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AstroSettings,utc: null == utc ? _self.utc : utc // ignore: cast_nullable_to_non_nullable
as DateTime,utcOffset: null == utcOffset ? _self.utcOffset : utcOffset // ignore: cast_nullable_to_non_nullable
as Duration,julianDayUt: null == julianDayUt ? _self.julianDayUt : julianDayUt // ignore: cast_nullable_to_non_nullable
as double,ayanamsaValue: null == ayanamsaValue ? _self.ayanamsaValue : ayanamsaValue // ignore: cast_nullable_to_non_nullable
as double,lagna: null == lagna ? _self.lagna : lagna // ignore: cast_nullable_to_non_nullable
as LagnaPosition,planets: null == planets ? _self._planets : planets // ignore: cast_nullable_to_non_nullable
as List<PlanetPosition>,bhavas: null == bhavas ? _self._bhavas : bhavas // ignore: cast_nullable_to_non_nullable
as List<Bhava>,dasaBalance: null == dasaBalance ? _self.dasaBalance : dasaBalance // ignore: cast_nullable_to_non_nullable
as DasaBalance,dasas: null == dasas ? _self._dasas : dasas // ignore: cast_nullable_to_non_nullable
as List<DasaPeriod>,yogams: null == yogams ? _self._yogams : yogams // ignore: cast_nullable_to_non_nullable
as List<YogamResult>,
  ));
}

/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BirthDataCopyWith<$Res> get birth {
  
  return $BirthDataCopyWith<$Res>(_self.birth, (value) {
    return _then(_self.copyWith(birth: value));
  });
}/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AstroSettingsCopyWith<$Res> get settings {
  
  return $AstroSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LagnaPositionCopyWith<$Res> get lagna {
  
  return $LagnaPositionCopyWith<$Res>(_self.lagna, (value) {
    return _then(_self.copyWith(lagna: value));
  });
}/// Create a copy of JathagamChart
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DasaBalanceCopyWith<$Res> get dasaBalance {
  
  return $DasaBalanceCopyWith<$Res>(_self.dasaBalance, (value) {
    return _then(_self.copyWith(dasaBalance: value));
  });
}
}

// dart format on
