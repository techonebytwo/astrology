// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dasa_period.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DasaPeriod {

 Planet get lord; int get level; DateTime get start; DateTime get end; List<DasaPeriod> get children;
/// Create a copy of DasaPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DasaPeriodCopyWith<DasaPeriod> get copyWith => _$DasaPeriodCopyWithImpl<DasaPeriod>(this as DasaPeriod, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DasaPeriod;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DasaPeriod&&(identical(other.lord, _this.lord) || other.lord == _this.lord)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&const DeepCollectionEquality().equals(other.children, _this.children));
}


@override
int get hashCode {
  final _this = this as DasaPeriod;
  return Object.hash(runtimeType,_this.lord,_this.level,_this.start,_this.end,const DeepCollectionEquality().hash(_this.children));
}

@override
String toString() {
  final _this = this as DasaPeriod;
  return 'DasaPeriod(lord: ${_this.lord}, level: ${_this.level}, start: ${_this.start}, end: ${_this.end}, children: ${_this.children})';
}


}

/// @nodoc
abstract mixin class $DasaPeriodCopyWith<$Res>  {
  factory $DasaPeriodCopyWith(DasaPeriod value, $Res Function(DasaPeriod) _then) = _$DasaPeriodCopyWithImpl;
@useResult
$Res call({
 Planet lord, int level, DateTime start, DateTime end, List<DasaPeriod> children
});




}
/// @nodoc
class _$DasaPeriodCopyWithImpl<$Res>
    implements $DasaPeriodCopyWith<$Res> {
  _$DasaPeriodCopyWithImpl(this._self, this._then);

  final DasaPeriod _self;
  final $Res Function(DasaPeriod) _then;

/// Create a copy of DasaPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lord = null,Object? level = null,Object? start = null,Object? end = null,Object? children = null,}) {
  return _then(DasaPeriod(
lord: null == lord ? _self.lord : lord // ignore: cast_nullable_to_non_nullable
as Planet,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,children: null == children ? _self.children : children // ignore: cast_nullable_to_non_nullable
as List<DasaPeriod>,
  ));
}

}


/// Adds pattern-matching-related methods to [DasaPeriod].
extension DasaPeriodPatterns on DasaPeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DasaPeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DasaPeriod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DasaPeriod value)  $default,){
final _that = this;
switch (_that) {
case _DasaPeriod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DasaPeriod value)?  $default,){
final _that = this;
switch (_that) {
case _DasaPeriod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Planet lord,  int level,  DateTime start,  DateTime end,  List<DasaPeriod> children)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DasaPeriod() when $default != null:
return $default(_that.lord,_that.level,_that.start,_that.end,_that.children);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Planet lord,  int level,  DateTime start,  DateTime end,  List<DasaPeriod> children)  $default,) {final _that = this;
switch (_that) {
case _DasaPeriod():
return $default(_that.lord,_that.level,_that.start,_that.end,_that.children);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Planet lord,  int level,  DateTime start,  DateTime end,  List<DasaPeriod> children)?  $default,) {final _that = this;
switch (_that) {
case _DasaPeriod() when $default != null:
return $default(_that.lord,_that.level,_that.start,_that.end,_that.children);case _:
  return null;

}
}

}

/// @nodoc


class _DasaPeriod extends DasaPeriod {
  const _DasaPeriod({required this.lord, required this.level, required this.start, required this.end,  List<DasaPeriod> children = const <DasaPeriod>[]}): _children = children,super._();
  

@override final  Planet lord;
@override final  int level;
@override final  DateTime start;
@override final  DateTime end;
 final  List<DasaPeriod> _children;
@override@JsonKey() List<DasaPeriod> get children {
  if (_children is EqualUnmodifiableListView) return _children;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_children);
}


/// Create a copy of DasaPeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DasaPeriodCopyWith<_DasaPeriod> get copyWith => __$DasaPeriodCopyWithImpl<_DasaPeriod>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DasaPeriod&&(identical(other.lord, lord) || other.lord == lord)&&(identical(other.level, level) || other.level == level)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&const DeepCollectionEquality().equals(other.children, _children));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lord,level,start,end,const DeepCollectionEquality().hash(_children));
}

@override
String toString() {
    return 'DasaPeriod(lord: $lord, level: $level, start: $start, end: $end, children: $children)';
}


}

/// @nodoc
abstract mixin class _$DasaPeriodCopyWith<$Res> implements $DasaPeriodCopyWith<$Res> {
  factory _$DasaPeriodCopyWith(_DasaPeriod value, $Res Function(_DasaPeriod) _then) = __$DasaPeriodCopyWithImpl;
@override @useResult
$Res call({
 Planet lord, int level, DateTime start, DateTime end, List<DasaPeriod> children
});




}
/// @nodoc
class __$DasaPeriodCopyWithImpl<$Res>
    implements _$DasaPeriodCopyWith<$Res> {
  __$DasaPeriodCopyWithImpl(this._self, this._then);

  final _DasaPeriod _self;
  final $Res Function(_DasaPeriod) _then;

/// Create a copy of DasaPeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lord = null,Object? level = null,Object? start = null,Object? end = null,Object? children = null,}) {
  return _then(_DasaPeriod(
lord: null == lord ? _self.lord : lord // ignore: cast_nullable_to_non_nullable
as Planet,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,children: null == children ? _self._children : children // ignore: cast_nullable_to_non_nullable
as List<DasaPeriod>,
  ));
}


}

/// @nodoc
mixin _$DasaBalance {

 Planet get lord;/// Remaining length of the birth maha dasa, in (dasa) years.
 double get years;/// Same balance as a duration, using the chosen dasa-year length.
 Duration get duration;
/// Create a copy of DasaBalance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DasaBalanceCopyWith<DasaBalance> get copyWith => _$DasaBalanceCopyWithImpl<DasaBalance>(this as DasaBalance, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DasaBalance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DasaBalance&&(identical(other.lord, _this.lord) || other.lord == _this.lord)&&(identical(other.years, _this.years) || other.years == _this.years)&&(identical(other.duration, _this.duration) || other.duration == _this.duration));
}


@override
int get hashCode {
  final _this = this as DasaBalance;
  return Object.hash(runtimeType,_this.lord,_this.years,_this.duration);
}

@override
String toString() {
  final _this = this as DasaBalance;
  return 'DasaBalance(lord: ${_this.lord}, years: ${_this.years}, duration: ${_this.duration})';
}


}

/// @nodoc
abstract mixin class $DasaBalanceCopyWith<$Res>  {
  factory $DasaBalanceCopyWith(DasaBalance value, $Res Function(DasaBalance) _then) = _$DasaBalanceCopyWithImpl;
@useResult
$Res call({
 Planet lord, double years, Duration duration
});




}
/// @nodoc
class _$DasaBalanceCopyWithImpl<$Res>
    implements $DasaBalanceCopyWith<$Res> {
  _$DasaBalanceCopyWithImpl(this._self, this._then);

  final DasaBalance _self;
  final $Res Function(DasaBalance) _then;

/// Create a copy of DasaBalance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lord = null,Object? years = null,Object? duration = null,}) {
  return _then(DasaBalance(
lord: null == lord ? _self.lord : lord // ignore: cast_nullable_to_non_nullable
as Planet,years: null == years ? _self.years : years // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [DasaBalance].
extension DasaBalancePatterns on DasaBalance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DasaBalance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DasaBalance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DasaBalance value)  $default,){
final _that = this;
switch (_that) {
case _DasaBalance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DasaBalance value)?  $default,){
final _that = this;
switch (_that) {
case _DasaBalance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Planet lord,  double years,  Duration duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DasaBalance() when $default != null:
return $default(_that.lord,_that.years,_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Planet lord,  double years,  Duration duration)  $default,) {final _that = this;
switch (_that) {
case _DasaBalance():
return $default(_that.lord,_that.years,_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Planet lord,  double years,  Duration duration)?  $default,) {final _that = this;
switch (_that) {
case _DasaBalance() when $default != null:
return $default(_that.lord,_that.years,_that.duration);case _:
  return null;

}
}

}

/// @nodoc


class _DasaBalance implements DasaBalance {
  const _DasaBalance({required this.lord, required this.years, required this.duration});
  

@override final  Planet lord;
/// Remaining length of the birth maha dasa, in (dasa) years.
@override final  double years;
/// Same balance as a duration, using the chosen dasa-year length.
@override final  Duration duration;

/// Create a copy of DasaBalance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DasaBalanceCopyWith<_DasaBalance> get copyWith => __$DasaBalanceCopyWithImpl<_DasaBalance>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DasaBalance&&(identical(other.lord, lord) || other.lord == lord)&&(identical(other.years, years) || other.years == years)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lord,years,duration);
}

@override
String toString() {
    return 'DasaBalance(lord: $lord, years: $years, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$DasaBalanceCopyWith<$Res> implements $DasaBalanceCopyWith<$Res> {
  factory _$DasaBalanceCopyWith(_DasaBalance value, $Res Function(_DasaBalance) _then) = __$DasaBalanceCopyWithImpl;
@override @useResult
$Res call({
 Planet lord, double years, Duration duration
});




}
/// @nodoc
class __$DasaBalanceCopyWithImpl<$Res>
    implements _$DasaBalanceCopyWith<$Res> {
  __$DasaBalanceCopyWithImpl(this._self, this._then);

  final _DasaBalance _self;
  final $Res Function(_DasaBalance) _then;

/// Create a copy of DasaBalance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lord = null,Object? years = null,Object? duration = null,}) {
  return _then(_DasaBalance(
lord: null == lord ? _self.lord : lord // ignore: cast_nullable_to_non_nullable
as Planet,years: null == years ? _self.years : years // ignore: cast_nullable_to_non_nullable
as double,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
