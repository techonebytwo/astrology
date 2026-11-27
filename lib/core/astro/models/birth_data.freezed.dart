// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'birth_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BirthData {

 String get name; Gender get gender; int get year; int get month; int get day; int get hour; int get minute; String get placeName; double get latitude; double get longitude;/// IANA time-zone name, e.g. `Asia/Kolkata`.
 String get timeZone; int get second; bool get timeUnknown;
/// Create a copy of BirthData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BirthDataCopyWith<BirthData> get copyWith => _$BirthDataCopyWithImpl<BirthData>(this as BirthData, _$identity);

  /// Serializes this BirthData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BirthData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BirthData&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.gender, _this.gender) || other.gender == _this.gender)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.hour, _this.hour) || other.hour == _this.hour)&&(identical(other.minute, _this.minute) || other.minute == _this.minute)&&(identical(other.placeName, _this.placeName) || other.placeName == _this.placeName)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.timeZone, _this.timeZone) || other.timeZone == _this.timeZone)&&(identical(other.second, _this.second) || other.second == _this.second)&&(identical(other.timeUnknown, _this.timeUnknown) || other.timeUnknown == _this.timeUnknown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BirthData;
  return Object.hash(runtimeType,_this.name,_this.gender,_this.year,_this.month,_this.day,_this.hour,_this.minute,_this.placeName,_this.latitude,_this.longitude,_this.timeZone,_this.second,_this.timeUnknown);
}

@override
String toString() {
  final _this = this as BirthData;
  return 'BirthData(name: ${_this.name}, gender: ${_this.gender}, year: ${_this.year}, month: ${_this.month}, day: ${_this.day}, hour: ${_this.hour}, minute: ${_this.minute}, placeName: ${_this.placeName}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, timeZone: ${_this.timeZone}, second: ${_this.second}, timeUnknown: ${_this.timeUnknown})';
}


}

/// @nodoc
abstract mixin class $BirthDataCopyWith<$Res>  {
  factory $BirthDataCopyWith(BirthData value, $Res Function(BirthData) _then) = _$BirthDataCopyWithImpl;
@useResult
$Res call({
 String name, Gender gender, int year, int month, int day, int hour, int minute, String placeName, double latitude, double longitude, String timeZone, int second, bool timeUnknown
});




}
/// @nodoc
class _$BirthDataCopyWithImpl<$Res>
    implements $BirthDataCopyWith<$Res> {
  _$BirthDataCopyWithImpl(this._self, this._then);

  final BirthData _self;
  final $Res Function(BirthData) _then;

/// Create a copy of BirthData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? gender = null,Object? year = null,Object? month = null,Object? day = null,Object? hour = null,Object? minute = null,Object? placeName = null,Object? latitude = null,Object? longitude = null,Object? timeZone = null,Object? second = null,Object? timeUnknown = null,}) {
  return _then(BirthData(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,minute: null == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int,placeName: null == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timeZone: null == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String,second: null == second ? _self.second : second // ignore: cast_nullable_to_non_nullable
as int,timeUnknown: null == timeUnknown ? _self.timeUnknown : timeUnknown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BirthData].
extension BirthDataPatterns on BirthData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BirthData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BirthData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BirthData value)  $default,){
final _that = this;
switch (_that) {
case _BirthData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BirthData value)?  $default,){
final _that = this;
switch (_that) {
case _BirthData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  Gender gender,  int year,  int month,  int day,  int hour,  int minute,  String placeName,  double latitude,  double longitude,  String timeZone,  int second,  bool timeUnknown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BirthData() when $default != null:
return $default(_that.name,_that.gender,_that.year,_that.month,_that.day,_that.hour,_that.minute,_that.placeName,_that.latitude,_that.longitude,_that.timeZone,_that.second,_that.timeUnknown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  Gender gender,  int year,  int month,  int day,  int hour,  int minute,  String placeName,  double latitude,  double longitude,  String timeZone,  int second,  bool timeUnknown)  $default,) {final _that = this;
switch (_that) {
case _BirthData():
return $default(_that.name,_that.gender,_that.year,_that.month,_that.day,_that.hour,_that.minute,_that.placeName,_that.latitude,_that.longitude,_that.timeZone,_that.second,_that.timeUnknown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  Gender gender,  int year,  int month,  int day,  int hour,  int minute,  String placeName,  double latitude,  double longitude,  String timeZone,  int second,  bool timeUnknown)?  $default,) {final _that = this;
switch (_that) {
case _BirthData() when $default != null:
return $default(_that.name,_that.gender,_that.year,_that.month,_that.day,_that.hour,_that.minute,_that.placeName,_that.latitude,_that.longitude,_that.timeZone,_that.second,_that.timeUnknown);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BirthData implements BirthData {
  const _BirthData({required this.name, required this.gender, required this.year, required this.month, required this.day, required this.hour, required this.minute, required this.placeName, required this.latitude, required this.longitude, required this.timeZone, this.second = 0, this.timeUnknown = false});
  factory _BirthData.fromJson(Map<String, dynamic> json) => _$BirthDataFromJson(json);

@override final  String name;
@override final  Gender gender;
@override final  int year;
@override final  int month;
@override final  int day;
@override final  int hour;
@override final  int minute;
@override final  String placeName;
@override final  double latitude;
@override final  double longitude;
/// IANA time-zone name, e.g. `Asia/Kolkata`.
@override final  String timeZone;
@override@JsonKey() final  int second;
@override@JsonKey() final  bool timeUnknown;

/// Create a copy of BirthData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BirthDataCopyWith<_BirthData> get copyWith => __$BirthDataCopyWithImpl<_BirthData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BirthDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BirthData&&(identical(other.name, name) || other.name == name)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month)&&(identical(other.day, day) || other.day == day)&&(identical(other.hour, hour) || other.hour == hour)&&(identical(other.minute, minute) || other.minute == minute)&&(identical(other.placeName, placeName) || other.placeName == placeName)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.timeZone, timeZone) || other.timeZone == timeZone)&&(identical(other.second, second) || other.second == second)&&(identical(other.timeUnknown, timeUnknown) || other.timeUnknown == timeUnknown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,gender,year,month,day,hour,minute,placeName,latitude,longitude,timeZone,second,timeUnknown);
}

@override
String toString() {
    return 'BirthData(name: $name, gender: $gender, year: $year, month: $month, day: $day, hour: $hour, minute: $minute, placeName: $placeName, latitude: $latitude, longitude: $longitude, timeZone: $timeZone, second: $second, timeUnknown: $timeUnknown)';
}


}

/// @nodoc
abstract mixin class _$BirthDataCopyWith<$Res> implements $BirthDataCopyWith<$Res> {
  factory _$BirthDataCopyWith(_BirthData value, $Res Function(_BirthData) _then) = __$BirthDataCopyWithImpl;
@override @useResult
$Res call({
 String name, Gender gender, int year, int month, int day, int hour, int minute, String placeName, double latitude, double longitude, String timeZone, int second, bool timeUnknown
});




}
/// @nodoc
class __$BirthDataCopyWithImpl<$Res>
    implements _$BirthDataCopyWith<$Res> {
  __$BirthDataCopyWithImpl(this._self, this._then);

  final _BirthData _self;
  final $Res Function(_BirthData) _then;

/// Create a copy of BirthData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? gender = null,Object? year = null,Object? month = null,Object? day = null,Object? hour = null,Object? minute = null,Object? placeName = null,Object? latitude = null,Object? longitude = null,Object? timeZone = null,Object? second = null,Object? timeUnknown = null,}) {
  return _then(_BirthData(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,hour: null == hour ? _self.hour : hour // ignore: cast_nullable_to_non_nullable
as int,minute: null == minute ? _self.minute : minute // ignore: cast_nullable_to_non_nullable
as int,placeName: null == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,timeZone: null == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String,second: null == second ? _self.second : second // ignore: cast_nullable_to_non_nullable
as int,timeUnknown: null == timeUnknown ? _self.timeUnknown : timeUnknown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AstroSettings {

 Ayanamsa get ayanamsa; NodeType get nodeType; DasaYearLength get dasaYearLength;
/// Create a copy of AstroSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AstroSettingsCopyWith<AstroSettings> get copyWith => _$AstroSettingsCopyWithImpl<AstroSettings>(this as AstroSettings, _$identity);

  /// Serializes this AstroSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AstroSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AstroSettings&&(identical(other.ayanamsa, _this.ayanamsa) || other.ayanamsa == _this.ayanamsa)&&(identical(other.nodeType, _this.nodeType) || other.nodeType == _this.nodeType)&&(identical(other.dasaYearLength, _this.dasaYearLength) || other.dasaYearLength == _this.dasaYearLength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AstroSettings;
  return Object.hash(runtimeType,_this.ayanamsa,_this.nodeType,_this.dasaYearLength);
}

@override
String toString() {
  final _this = this as AstroSettings;
  return 'AstroSettings(ayanamsa: ${_this.ayanamsa}, nodeType: ${_this.nodeType}, dasaYearLength: ${_this.dasaYearLength})';
}


}

/// @nodoc
abstract mixin class $AstroSettingsCopyWith<$Res>  {
  factory $AstroSettingsCopyWith(AstroSettings value, $Res Function(AstroSettings) _then) = _$AstroSettingsCopyWithImpl;
@useResult
$Res call({
 Ayanamsa ayanamsa, NodeType nodeType, DasaYearLength dasaYearLength
});




}
/// @nodoc
class _$AstroSettingsCopyWithImpl<$Res>
    implements $AstroSettingsCopyWith<$Res> {
  _$AstroSettingsCopyWithImpl(this._self, this._then);

  final AstroSettings _self;
  final $Res Function(AstroSettings) _then;

/// Create a copy of AstroSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ayanamsa = null,Object? nodeType = null,Object? dasaYearLength = null,}) {
  return _then(AstroSettings(
ayanamsa: null == ayanamsa ? _self.ayanamsa : ayanamsa // ignore: cast_nullable_to_non_nullable
as Ayanamsa,nodeType: null == nodeType ? _self.nodeType : nodeType // ignore: cast_nullable_to_non_nullable
as NodeType,dasaYearLength: null == dasaYearLength ? _self.dasaYearLength : dasaYearLength // ignore: cast_nullable_to_non_nullable
as DasaYearLength,
  ));
}

}


/// Adds pattern-matching-related methods to [AstroSettings].
extension AstroSettingsPatterns on AstroSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AstroSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AstroSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AstroSettings value)  $default,){
final _that = this;
switch (_that) {
case _AstroSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AstroSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AstroSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Ayanamsa ayanamsa,  NodeType nodeType,  DasaYearLength dasaYearLength)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AstroSettings() when $default != null:
return $default(_that.ayanamsa,_that.nodeType,_that.dasaYearLength);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Ayanamsa ayanamsa,  NodeType nodeType,  DasaYearLength dasaYearLength)  $default,) {final _that = this;
switch (_that) {
case _AstroSettings():
return $default(_that.ayanamsa,_that.nodeType,_that.dasaYearLength);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Ayanamsa ayanamsa,  NodeType nodeType,  DasaYearLength dasaYearLength)?  $default,) {final _that = this;
switch (_that) {
case _AstroSettings() when $default != null:
return $default(_that.ayanamsa,_that.nodeType,_that.dasaYearLength);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AstroSettings implements AstroSettings {
  const _AstroSettings({this.ayanamsa = Ayanamsa.lahiri, this.nodeType = NodeType.mean, this.dasaYearLength = DasaYearLength.julian});
  factory _AstroSettings.fromJson(Map<String, dynamic> json) => _$AstroSettingsFromJson(json);

@override@JsonKey() final  Ayanamsa ayanamsa;
@override@JsonKey() final  NodeType nodeType;
@override@JsonKey() final  DasaYearLength dasaYearLength;

/// Create a copy of AstroSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AstroSettingsCopyWith<_AstroSettings> get copyWith => __$AstroSettingsCopyWithImpl<_AstroSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AstroSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AstroSettings&&(identical(other.ayanamsa, ayanamsa) || other.ayanamsa == ayanamsa)&&(identical(other.nodeType, nodeType) || other.nodeType == nodeType)&&(identical(other.dasaYearLength, dasaYearLength) || other.dasaYearLength == dasaYearLength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ayanamsa,nodeType,dasaYearLength);
}

@override
String toString() {
    return 'AstroSettings(ayanamsa: $ayanamsa, nodeType: $nodeType, dasaYearLength: $dasaYearLength)';
}


}

/// @nodoc
abstract mixin class _$AstroSettingsCopyWith<$Res> implements $AstroSettingsCopyWith<$Res> {
  factory _$AstroSettingsCopyWith(_AstroSettings value, $Res Function(_AstroSettings) _then) = __$AstroSettingsCopyWithImpl;
@override @useResult
$Res call({
 Ayanamsa ayanamsa, NodeType nodeType, DasaYearLength dasaYearLength
});




}
/// @nodoc
class __$AstroSettingsCopyWithImpl<$Res>
    implements _$AstroSettingsCopyWith<$Res> {
  __$AstroSettingsCopyWithImpl(this._self, this._then);

  final _AstroSettings _self;
  final $Res Function(_AstroSettings) _then;

/// Create a copy of AstroSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ayanamsa = null,Object? nodeType = null,Object? dasaYearLength = null,}) {
  return _then(_AstroSettings(
ayanamsa: null == ayanamsa ? _self.ayanamsa : ayanamsa // ignore: cast_nullable_to_non_nullable
as Ayanamsa,nodeType: null == nodeType ? _self.nodeType : nodeType // ignore: cast_nullable_to_non_nullable
as NodeType,dasaYearLength: null == dasaYearLength ? _self.dasaYearLength : dasaYearLength // ignore: cast_nullable_to_non_nullable
as DasaYearLength,
  ));
}


}

// dart format on
