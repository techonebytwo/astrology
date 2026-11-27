// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettings {

 String get languageCode; AppThemeMode get themeMode; ChartStyle get chartStyle; AstroSettings get astro; Place get defaultPlace; bool get onboardingDone;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.languageCode, _this.languageCode) || other.languageCode == _this.languageCode)&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.chartStyle, _this.chartStyle) || other.chartStyle == _this.chartStyle)&&(identical(other.astro, _this.astro) || other.astro == _this.astro)&&(identical(other.defaultPlace, _this.defaultPlace) || other.defaultPlace == _this.defaultPlace)&&(identical(other.onboardingDone, _this.onboardingDone) || other.onboardingDone == _this.onboardingDone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hash(runtimeType,_this.languageCode,_this.themeMode,_this.chartStyle,_this.astro,_this.defaultPlace,_this.onboardingDone);
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(languageCode: ${_this.languageCode}, themeMode: ${_this.themeMode}, chartStyle: ${_this.chartStyle}, astro: ${_this.astro}, defaultPlace: ${_this.defaultPlace}, onboardingDone: ${_this.onboardingDone})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 String languageCode, AppThemeMode themeMode, ChartStyle chartStyle, AstroSettings astro, Place defaultPlace, bool onboardingDone
});


$AstroSettingsCopyWith<$Res> get astro;$PlaceCopyWith<$Res> get defaultPlace;

}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? languageCode = null,Object? themeMode = null,Object? chartStyle = null,Object? astro = null,Object? defaultPlace = null,Object? onboardingDone = null,}) {
  return _then(AppSettings(
languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,chartStyle: null == chartStyle ? _self.chartStyle : chartStyle // ignore: cast_nullable_to_non_nullable
as ChartStyle,astro: null == astro ? _self.astro : astro // ignore: cast_nullable_to_non_nullable
as AstroSettings,defaultPlace: null == defaultPlace ? _self.defaultPlace : defaultPlace // ignore: cast_nullable_to_non_nullable
as Place,onboardingDone: null == onboardingDone ? _self.onboardingDone : onboardingDone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AstroSettingsCopyWith<$Res> get astro {
  
  return $AstroSettingsCopyWith<$Res>(_self.astro, (value) {
    return _then(_self.copyWith(astro: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceCopyWith<$Res> get defaultPlace {
  
  return $PlaceCopyWith<$Res>(_self.defaultPlace, (value) {
    return _then(_self.copyWith(defaultPlace: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String languageCode,  AppThemeMode themeMode,  ChartStyle chartStyle,  AstroSettings astro,  Place defaultPlace,  bool onboardingDone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.languageCode,_that.themeMode,_that.chartStyle,_that.astro,_that.defaultPlace,_that.onboardingDone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String languageCode,  AppThemeMode themeMode,  ChartStyle chartStyle,  AstroSettings astro,  Place defaultPlace,  bool onboardingDone)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.languageCode,_that.themeMode,_that.chartStyle,_that.astro,_that.defaultPlace,_that.onboardingDone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String languageCode,  AppThemeMode themeMode,  ChartStyle chartStyle,  AstroSettings astro,  Place defaultPlace,  bool onboardingDone)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.languageCode,_that.themeMode,_that.chartStyle,_that.astro,_that.defaultPlace,_that.onboardingDone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.languageCode = 'ta', this.themeMode = AppThemeMode.dark, this.chartStyle = ChartStyle.south, this.astro = const AstroSettings(), this.defaultPlace = Place.chennai, this.onboardingDone = false});
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  String languageCode;
@override@JsonKey() final  AppThemeMode themeMode;
@override@JsonKey() final  ChartStyle chartStyle;
@override@JsonKey() final  AstroSettings astro;
@override@JsonKey() final  Place defaultPlace;
@override@JsonKey() final  bool onboardingDone;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.languageCode, languageCode) || other.languageCode == languageCode)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.chartStyle, chartStyle) || other.chartStyle == chartStyle)&&(identical(other.astro, astro) || other.astro == astro)&&(identical(other.defaultPlace, defaultPlace) || other.defaultPlace == defaultPlace)&&(identical(other.onboardingDone, onboardingDone) || other.onboardingDone == onboardingDone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,languageCode,themeMode,chartStyle,astro,defaultPlace,onboardingDone);
}

@override
String toString() {
    return 'AppSettings(languageCode: $languageCode, themeMode: $themeMode, chartStyle: $chartStyle, astro: $astro, defaultPlace: $defaultPlace, onboardingDone: $onboardingDone)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 String languageCode, AppThemeMode themeMode, ChartStyle chartStyle, AstroSettings astro, Place defaultPlace, bool onboardingDone
});


@override $AstroSettingsCopyWith<$Res> get astro;@override $PlaceCopyWith<$Res> get defaultPlace;

}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? languageCode = null,Object? themeMode = null,Object? chartStyle = null,Object? astro = null,Object? defaultPlace = null,Object? onboardingDone = null,}) {
  return _then(_AppSettings(
languageCode: null == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,chartStyle: null == chartStyle ? _self.chartStyle : chartStyle // ignore: cast_nullable_to_non_nullable
as ChartStyle,astro: null == astro ? _self.astro : astro // ignore: cast_nullable_to_non_nullable
as AstroSettings,defaultPlace: null == defaultPlace ? _self.defaultPlace : defaultPlace // ignore: cast_nullable_to_non_nullable
as Place,onboardingDone: null == onboardingDone ? _self.onboardingDone : onboardingDone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AstroSettingsCopyWith<$Res> get astro {
  
  return $AstroSettingsCopyWith<$Res>(_self.astro, (value) {
    return _then(_self.copyWith(astro: value));
  });
}/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaceCopyWith<$Res> get defaultPlace {
  
  return $PlaceCopyWith<$Res>(_self.defaultPlace, (value) {
    return _then(_self.copyWith(defaultPlace: value));
  });
}
}

// dart format on
