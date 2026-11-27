// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'panchangam.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TimeWindow {

 DateTime get start; DateTime get end;
/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<TimeWindow> get copyWith => _$TimeWindowCopyWithImpl<TimeWindow>(this as TimeWindow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TimeWindow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeWindow&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end));
}


@override
int get hashCode {
  final _this = this as TimeWindow;
  return Object.hash(runtimeType,_this.start,_this.end);
}

@override
String toString() {
  final _this = this as TimeWindow;
  return 'TimeWindow(start: ${_this.start}, end: ${_this.end})';
}


}

/// @nodoc
abstract mixin class $TimeWindowCopyWith<$Res>  {
  factory $TimeWindowCopyWith(TimeWindow value, $Res Function(TimeWindow) _then) = _$TimeWindowCopyWithImpl;
@useResult
$Res call({
 DateTime start, DateTime end
});




}
/// @nodoc
class _$TimeWindowCopyWithImpl<$Res>
    implements $TimeWindowCopyWith<$Res> {
  _$TimeWindowCopyWithImpl(this._self, this._then);

  final TimeWindow _self;
  final $Res Function(TimeWindow) _then;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,}) {
  return _then(TimeWindow(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeWindow].
extension TimeWindowPatterns on TimeWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeWindow value)  $default,){
final _that = this;
switch (_that) {
case _TimeWindow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeWindow value)?  $default,){
final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime start,  DateTime end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime start,  DateTime end)  $default,) {final _that = this;
switch (_that) {
case _TimeWindow():
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime start,  DateTime end)?  $default,) {final _that = this;
switch (_that) {
case _TimeWindow() when $default != null:
return $default(_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc


class _TimeWindow extends TimeWindow {
  const _TimeWindow({required this.start, required this.end}): super._();
  

@override final  DateTime start;
@override final  DateTime end;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeWindowCopyWith<_TimeWindow> get copyWith => __$TimeWindowCopyWithImpl<_TimeWindow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeWindow&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,end);
}

@override
String toString() {
    return 'TimeWindow(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$TimeWindowCopyWith<$Res> implements $TimeWindowCopyWith<$Res> {
  factory _$TimeWindowCopyWith(_TimeWindow value, $Res Function(_TimeWindow) _then) = __$TimeWindowCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, DateTime end
});




}
/// @nodoc
class __$TimeWindowCopyWithImpl<$Res>
    implements _$TimeWindowCopyWith<$Res> {
  __$TimeWindowCopyWithImpl(this._self, this._then);

  final _TimeWindow _self;
  final $Res Function(_TimeWindow) _then;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,}) {
  return _then(_TimeWindow(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$PanchangaElement {

/// Zero-based index into the respective name table.
 int get index;/// UTC instant at which this element ends (null if beyond search range).
 DateTime? get endsAt;
/// Create a copy of PanchangaElement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<PanchangaElement> get copyWith => _$PanchangaElementCopyWithImpl<PanchangaElement>(this as PanchangaElement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PanchangaElement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PanchangaElement&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt));
}


@override
int get hashCode {
  final _this = this as PanchangaElement;
  return Object.hash(runtimeType,_this.index,_this.endsAt);
}

@override
String toString() {
  final _this = this as PanchangaElement;
  return 'PanchangaElement(index: ${_this.index}, endsAt: ${_this.endsAt})';
}


}

/// @nodoc
abstract mixin class $PanchangaElementCopyWith<$Res>  {
  factory $PanchangaElementCopyWith(PanchangaElement value, $Res Function(PanchangaElement) _then) = _$PanchangaElementCopyWithImpl;
@useResult
$Res call({
 int index, DateTime? endsAt
});




}
/// @nodoc
class _$PanchangaElementCopyWithImpl<$Res>
    implements $PanchangaElementCopyWith<$Res> {
  _$PanchangaElementCopyWithImpl(this._self, this._then);

  final PanchangaElement _self;
  final $Res Function(PanchangaElement) _then;

/// Create a copy of PanchangaElement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? endsAt = freezed,}) {
  return _then(PanchangaElement(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PanchangaElement].
extension PanchangaElementPatterns on PanchangaElement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PanchangaElement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PanchangaElement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PanchangaElement value)  $default,){
final _that = this;
switch (_that) {
case _PanchangaElement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PanchangaElement value)?  $default,){
final _that = this;
switch (_that) {
case _PanchangaElement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  DateTime? endsAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PanchangaElement() when $default != null:
return $default(_that.index,_that.endsAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  DateTime? endsAt)  $default,) {final _that = this;
switch (_that) {
case _PanchangaElement():
return $default(_that.index,_that.endsAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  DateTime? endsAt)?  $default,) {final _that = this;
switch (_that) {
case _PanchangaElement() when $default != null:
return $default(_that.index,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc


class _PanchangaElement implements PanchangaElement {
  const _PanchangaElement({required this.index, this.endsAt});
  

/// Zero-based index into the respective name table.
@override final  int index;
/// UTC instant at which this element ends (null if beyond search range).
@override final  DateTime? endsAt;

/// Create a copy of PanchangaElement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PanchangaElementCopyWith<_PanchangaElement> get copyWith => __$PanchangaElementCopyWithImpl<_PanchangaElement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PanchangaElement&&(identical(other.index, index) || other.index == index)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,index,endsAt);
}

@override
String toString() {
    return 'PanchangaElement(index: $index, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class _$PanchangaElementCopyWith<$Res> implements $PanchangaElementCopyWith<$Res> {
  factory _$PanchangaElementCopyWith(_PanchangaElement value, $Res Function(_PanchangaElement) _then) = __$PanchangaElementCopyWithImpl;
@override @useResult
$Res call({
 int index, DateTime? endsAt
});




}
/// @nodoc
class __$PanchangaElementCopyWithImpl<$Res>
    implements _$PanchangaElementCopyWith<$Res> {
  __$PanchangaElementCopyWithImpl(this._self, this._then);

  final _PanchangaElement _self;
  final $Res Function(_PanchangaElement) _then;

/// Create a copy of PanchangaElement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? endsAt = freezed,}) {
  return _then(_PanchangaElement(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$TamilDate {

/// 0 = Chithirai … 11 = Panguni.
 int get month;/// Day of the month, 1-based.
 int get day;/// 0-based index in the 60-year cycle (0 = Prabhava).
 int get yearIndex;
/// Create a copy of TamilDate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TamilDateCopyWith<TamilDate> get copyWith => _$TamilDateCopyWithImpl<TamilDate>(this as TamilDate, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TamilDate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TamilDate&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.yearIndex, _this.yearIndex) || other.yearIndex == _this.yearIndex));
}


@override
int get hashCode {
  final _this = this as TamilDate;
  return Object.hash(runtimeType,_this.month,_this.day,_this.yearIndex);
}

@override
String toString() {
  final _this = this as TamilDate;
  return 'TamilDate(month: ${_this.month}, day: ${_this.day}, yearIndex: ${_this.yearIndex})';
}


}

/// @nodoc
abstract mixin class $TamilDateCopyWith<$Res>  {
  factory $TamilDateCopyWith(TamilDate value, $Res Function(TamilDate) _then) = _$TamilDateCopyWithImpl;
@useResult
$Res call({
 int month, int day, int yearIndex
});




}
/// @nodoc
class _$TamilDateCopyWithImpl<$Res>
    implements $TamilDateCopyWith<$Res> {
  _$TamilDateCopyWithImpl(this._self, this._then);

  final TamilDate _self;
  final $Res Function(TamilDate) _then;

/// Create a copy of TamilDate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? day = null,Object? yearIndex = null,}) {
  return _then(TamilDate(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,yearIndex: null == yearIndex ? _self.yearIndex : yearIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TamilDate].
extension TamilDatePatterns on TamilDate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TamilDate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TamilDate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TamilDate value)  $default,){
final _that = this;
switch (_that) {
case _TamilDate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TamilDate value)?  $default,){
final _that = this;
switch (_that) {
case _TamilDate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int month,  int day,  int yearIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TamilDate() when $default != null:
return $default(_that.month,_that.day,_that.yearIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int month,  int day,  int yearIndex)  $default,) {final _that = this;
switch (_that) {
case _TamilDate():
return $default(_that.month,_that.day,_that.yearIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int month,  int day,  int yearIndex)?  $default,) {final _that = this;
switch (_that) {
case _TamilDate() when $default != null:
return $default(_that.month,_that.day,_that.yearIndex);case _:
  return null;

}
}

}

/// @nodoc


class _TamilDate implements TamilDate {
  const _TamilDate({required this.month, required this.day, required this.yearIndex});
  

/// 0 = Chithirai … 11 = Panguni.
@override final  int month;
/// Day of the month, 1-based.
@override final  int day;
/// 0-based index in the 60-year cycle (0 = Prabhava).
@override final  int yearIndex;

/// Create a copy of TamilDate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TamilDateCopyWith<_TamilDate> get copyWith => __$TamilDateCopyWithImpl<_TamilDate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TamilDate&&(identical(other.month, month) || other.month == month)&&(identical(other.day, day) || other.day == day)&&(identical(other.yearIndex, yearIndex) || other.yearIndex == yearIndex));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,day,yearIndex);
}

@override
String toString() {
    return 'TamilDate(month: $month, day: $day, yearIndex: $yearIndex)';
}


}

/// @nodoc
abstract mixin class _$TamilDateCopyWith<$Res> implements $TamilDateCopyWith<$Res> {
  factory _$TamilDateCopyWith(_TamilDate value, $Res Function(_TamilDate) _then) = __$TamilDateCopyWithImpl;
@override @useResult
$Res call({
 int month, int day, int yearIndex
});




}
/// @nodoc
class __$TamilDateCopyWithImpl<$Res>
    implements _$TamilDateCopyWith<$Res> {
  __$TamilDateCopyWithImpl(this._self, this._then);

  final _TamilDate _self;
  final $Res Function(_TamilDate) _then;

/// Create a copy of TamilDate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? day = null,Object? yearIndex = null,}) {
  return _then(_TamilDate(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,yearIndex: null == yearIndex ? _self.yearIndex : yearIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Panchangam {

/// Local civil date (year, month, day at the place).
 DateTime get localDate;/// 1 = Monday … 7 = Sunday (ISO, same as [DateTime.weekday]).
 int get weekday; TamilDate get tamilDate; PanchangaElement get tithi; PanchangaElement get nakshatra; PanchangaElement get yogam; PanchangaElement get karanam; DateTime get sunrise; DateTime get sunset; TimeWindow get rahuKalam; TimeWindow get yamagandam; TimeWindow get kuligai; List<TimeWindow> get nallaNeram; TimeWindow get abhijit;
/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PanchangamCopyWith<Panchangam> get copyWith => _$PanchangamCopyWithImpl<Panchangam>(this as Panchangam, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Panchangam;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Panchangam&&(identical(other.localDate, _this.localDate) || other.localDate == _this.localDate)&&(identical(other.weekday, _this.weekday) || other.weekday == _this.weekday)&&(identical(other.tamilDate, _this.tamilDate) || other.tamilDate == _this.tamilDate)&&(identical(other.tithi, _this.tithi) || other.tithi == _this.tithi)&&(identical(other.nakshatra, _this.nakshatra) || other.nakshatra == _this.nakshatra)&&(identical(other.yogam, _this.yogam) || other.yogam == _this.yogam)&&(identical(other.karanam, _this.karanam) || other.karanam == _this.karanam)&&(identical(other.sunrise, _this.sunrise) || other.sunrise == _this.sunrise)&&(identical(other.sunset, _this.sunset) || other.sunset == _this.sunset)&&(identical(other.rahuKalam, _this.rahuKalam) || other.rahuKalam == _this.rahuKalam)&&(identical(other.yamagandam, _this.yamagandam) || other.yamagandam == _this.yamagandam)&&(identical(other.kuligai, _this.kuligai) || other.kuligai == _this.kuligai)&&const DeepCollectionEquality().equals(other.nallaNeram, _this.nallaNeram)&&(identical(other.abhijit, _this.abhijit) || other.abhijit == _this.abhijit));
}


@override
int get hashCode {
  final _this = this as Panchangam;
  return Object.hash(runtimeType,_this.localDate,_this.weekday,_this.tamilDate,_this.tithi,_this.nakshatra,_this.yogam,_this.karanam,_this.sunrise,_this.sunset,_this.rahuKalam,_this.yamagandam,_this.kuligai,const DeepCollectionEquality().hash(_this.nallaNeram),_this.abhijit);
}

@override
String toString() {
  final _this = this as Panchangam;
  return 'Panchangam(localDate: ${_this.localDate}, weekday: ${_this.weekday}, tamilDate: ${_this.tamilDate}, tithi: ${_this.tithi}, nakshatra: ${_this.nakshatra}, yogam: ${_this.yogam}, karanam: ${_this.karanam}, sunrise: ${_this.sunrise}, sunset: ${_this.sunset}, rahuKalam: ${_this.rahuKalam}, yamagandam: ${_this.yamagandam}, kuligai: ${_this.kuligai}, nallaNeram: ${_this.nallaNeram}, abhijit: ${_this.abhijit})';
}


}

/// @nodoc
abstract mixin class $PanchangamCopyWith<$Res>  {
  factory $PanchangamCopyWith(Panchangam value, $Res Function(Panchangam) _then) = _$PanchangamCopyWithImpl;
@useResult
$Res call({
 DateTime localDate, int weekday, TamilDate tamilDate, PanchangaElement tithi, PanchangaElement nakshatra, PanchangaElement yogam, PanchangaElement karanam, DateTime sunrise, DateTime sunset, TimeWindow rahuKalam, TimeWindow yamagandam, TimeWindow kuligai, List<TimeWindow> nallaNeram, TimeWindow abhijit
});


$TamilDateCopyWith<$Res> get tamilDate;$PanchangaElementCopyWith<$Res> get tithi;$PanchangaElementCopyWith<$Res> get nakshatra;$PanchangaElementCopyWith<$Res> get yogam;$PanchangaElementCopyWith<$Res> get karanam;$TimeWindowCopyWith<$Res> get rahuKalam;$TimeWindowCopyWith<$Res> get yamagandam;$TimeWindowCopyWith<$Res> get kuligai;$TimeWindowCopyWith<$Res> get abhijit;

}
/// @nodoc
class _$PanchangamCopyWithImpl<$Res>
    implements $PanchangamCopyWith<$Res> {
  _$PanchangamCopyWithImpl(this._self, this._then);

  final Panchangam _self;
  final $Res Function(Panchangam) _then;

/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localDate = null,Object? weekday = null,Object? tamilDate = null,Object? tithi = null,Object? nakshatra = null,Object? yogam = null,Object? karanam = null,Object? sunrise = null,Object? sunset = null,Object? rahuKalam = null,Object? yamagandam = null,Object? kuligai = null,Object? nallaNeram = null,Object? abhijit = null,}) {
  return _then(Panchangam(
localDate: null == localDate ? _self.localDate : localDate // ignore: cast_nullable_to_non_nullable
as DateTime,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,tamilDate: null == tamilDate ? _self.tamilDate : tamilDate // ignore: cast_nullable_to_non_nullable
as TamilDate,tithi: null == tithi ? _self.tithi : tithi // ignore: cast_nullable_to_non_nullable
as PanchangaElement,nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as PanchangaElement,yogam: null == yogam ? _self.yogam : yogam // ignore: cast_nullable_to_non_nullable
as PanchangaElement,karanam: null == karanam ? _self.karanam : karanam // ignore: cast_nullable_to_non_nullable
as PanchangaElement,sunrise: null == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as DateTime,sunset: null == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as DateTime,rahuKalam: null == rahuKalam ? _self.rahuKalam : rahuKalam // ignore: cast_nullable_to_non_nullable
as TimeWindow,yamagandam: null == yamagandam ? _self.yamagandam : yamagandam // ignore: cast_nullable_to_non_nullable
as TimeWindow,kuligai: null == kuligai ? _self.kuligai : kuligai // ignore: cast_nullable_to_non_nullable
as TimeWindow,nallaNeram: null == nallaNeram ? _self.nallaNeram : nallaNeram // ignore: cast_nullable_to_non_nullable
as List<TimeWindow>,abhijit: null == abhijit ? _self.abhijit : abhijit // ignore: cast_nullable_to_non_nullable
as TimeWindow,
  ));
}
/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TamilDateCopyWith<$Res> get tamilDate {
  
  return $TamilDateCopyWith<$Res>(_self.tamilDate, (value) {
    return _then(_self.copyWith(tamilDate: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get tithi {
  
  return $PanchangaElementCopyWith<$Res>(_self.tithi, (value) {
    return _then(_self.copyWith(tithi: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get nakshatra {
  
  return $PanchangaElementCopyWith<$Res>(_self.nakshatra, (value) {
    return _then(_self.copyWith(nakshatra: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get yogam {
  
  return $PanchangaElementCopyWith<$Res>(_self.yogam, (value) {
    return _then(_self.copyWith(yogam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get karanam {
  
  return $PanchangaElementCopyWith<$Res>(_self.karanam, (value) {
    return _then(_self.copyWith(karanam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get rahuKalam {
  
  return $TimeWindowCopyWith<$Res>(_self.rahuKalam, (value) {
    return _then(_self.copyWith(rahuKalam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get yamagandam {
  
  return $TimeWindowCopyWith<$Res>(_self.yamagandam, (value) {
    return _then(_self.copyWith(yamagandam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get kuligai {
  
  return $TimeWindowCopyWith<$Res>(_self.kuligai, (value) {
    return _then(_self.copyWith(kuligai: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get abhijit {
  
  return $TimeWindowCopyWith<$Res>(_self.abhijit, (value) {
    return _then(_self.copyWith(abhijit: value));
  });
}
}


/// Adds pattern-matching-related methods to [Panchangam].
extension PanchangamPatterns on Panchangam {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Panchangam value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Panchangam() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Panchangam value)  $default,){
final _that = this;
switch (_that) {
case _Panchangam():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Panchangam value)?  $default,){
final _that = this;
switch (_that) {
case _Panchangam() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime localDate,  int weekday,  TamilDate tamilDate,  PanchangaElement tithi,  PanchangaElement nakshatra,  PanchangaElement yogam,  PanchangaElement karanam,  DateTime sunrise,  DateTime sunset,  TimeWindow rahuKalam,  TimeWindow yamagandam,  TimeWindow kuligai,  List<TimeWindow> nallaNeram,  TimeWindow abhijit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Panchangam() when $default != null:
return $default(_that.localDate,_that.weekday,_that.tamilDate,_that.tithi,_that.nakshatra,_that.yogam,_that.karanam,_that.sunrise,_that.sunset,_that.rahuKalam,_that.yamagandam,_that.kuligai,_that.nallaNeram,_that.abhijit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime localDate,  int weekday,  TamilDate tamilDate,  PanchangaElement tithi,  PanchangaElement nakshatra,  PanchangaElement yogam,  PanchangaElement karanam,  DateTime sunrise,  DateTime sunset,  TimeWindow rahuKalam,  TimeWindow yamagandam,  TimeWindow kuligai,  List<TimeWindow> nallaNeram,  TimeWindow abhijit)  $default,) {final _that = this;
switch (_that) {
case _Panchangam():
return $default(_that.localDate,_that.weekday,_that.tamilDate,_that.tithi,_that.nakshatra,_that.yogam,_that.karanam,_that.sunrise,_that.sunset,_that.rahuKalam,_that.yamagandam,_that.kuligai,_that.nallaNeram,_that.abhijit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime localDate,  int weekday,  TamilDate tamilDate,  PanchangaElement tithi,  PanchangaElement nakshatra,  PanchangaElement yogam,  PanchangaElement karanam,  DateTime sunrise,  DateTime sunset,  TimeWindow rahuKalam,  TimeWindow yamagandam,  TimeWindow kuligai,  List<TimeWindow> nallaNeram,  TimeWindow abhijit)?  $default,) {final _that = this;
switch (_that) {
case _Panchangam() when $default != null:
return $default(_that.localDate,_that.weekday,_that.tamilDate,_that.tithi,_that.nakshatra,_that.yogam,_that.karanam,_that.sunrise,_that.sunset,_that.rahuKalam,_that.yamagandam,_that.kuligai,_that.nallaNeram,_that.abhijit);case _:
  return null;

}
}

}

/// @nodoc


class _Panchangam implements Panchangam {
  const _Panchangam({required this.localDate, required this.weekday, required this.tamilDate, required this.tithi, required this.nakshatra, required this.yogam, required this.karanam, required this.sunrise, required this.sunset, required this.rahuKalam, required this.yamagandam, required this.kuligai, required  List<TimeWindow> nallaNeram, required this.abhijit}): _nallaNeram = nallaNeram;
  

/// Local civil date (year, month, day at the place).
@override final  DateTime localDate;
/// 1 = Monday … 7 = Sunday (ISO, same as [DateTime.weekday]).
@override final  int weekday;
@override final  TamilDate tamilDate;
@override final  PanchangaElement tithi;
@override final  PanchangaElement nakshatra;
@override final  PanchangaElement yogam;
@override final  PanchangaElement karanam;
@override final  DateTime sunrise;
@override final  DateTime sunset;
@override final  TimeWindow rahuKalam;
@override final  TimeWindow yamagandam;
@override final  TimeWindow kuligai;
 final  List<TimeWindow> _nallaNeram;
@override List<TimeWindow> get nallaNeram {
  if (_nallaNeram is EqualUnmodifiableListView) return _nallaNeram;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nallaNeram);
}

@override final  TimeWindow abhijit;

/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PanchangamCopyWith<_Panchangam> get copyWith => __$PanchangamCopyWithImpl<_Panchangam>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Panchangam&&(identical(other.localDate, localDate) || other.localDate == localDate)&&(identical(other.weekday, weekday) || other.weekday == weekday)&&(identical(other.tamilDate, tamilDate) || other.tamilDate == tamilDate)&&(identical(other.tithi, tithi) || other.tithi == tithi)&&(identical(other.nakshatra, nakshatra) || other.nakshatra == nakshatra)&&(identical(other.yogam, yogam) || other.yogam == yogam)&&(identical(other.karanam, karanam) || other.karanam == karanam)&&(identical(other.sunrise, sunrise) || other.sunrise == sunrise)&&(identical(other.sunset, sunset) || other.sunset == sunset)&&(identical(other.rahuKalam, rahuKalam) || other.rahuKalam == rahuKalam)&&(identical(other.yamagandam, yamagandam) || other.yamagandam == yamagandam)&&(identical(other.kuligai, kuligai) || other.kuligai == kuligai)&&const DeepCollectionEquality().equals(other.nallaNeram, _nallaNeram)&&(identical(other.abhijit, abhijit) || other.abhijit == abhijit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,localDate,weekday,tamilDate,tithi,nakshatra,yogam,karanam,sunrise,sunset,rahuKalam,yamagandam,kuligai,const DeepCollectionEquality().hash(_nallaNeram),abhijit);
}

@override
String toString() {
    return 'Panchangam(localDate: $localDate, weekday: $weekday, tamilDate: $tamilDate, tithi: $tithi, nakshatra: $nakshatra, yogam: $yogam, karanam: $karanam, sunrise: $sunrise, sunset: $sunset, rahuKalam: $rahuKalam, yamagandam: $yamagandam, kuligai: $kuligai, nallaNeram: $nallaNeram, abhijit: $abhijit)';
}


}

/// @nodoc
abstract mixin class _$PanchangamCopyWith<$Res> implements $PanchangamCopyWith<$Res> {
  factory _$PanchangamCopyWith(_Panchangam value, $Res Function(_Panchangam) _then) = __$PanchangamCopyWithImpl;
@override @useResult
$Res call({
 DateTime localDate, int weekday, TamilDate tamilDate, PanchangaElement tithi, PanchangaElement nakshatra, PanchangaElement yogam, PanchangaElement karanam, DateTime sunrise, DateTime sunset, TimeWindow rahuKalam, TimeWindow yamagandam, TimeWindow kuligai, List<TimeWindow> nallaNeram, TimeWindow abhijit
});


@override $TamilDateCopyWith<$Res> get tamilDate;@override $PanchangaElementCopyWith<$Res> get tithi;@override $PanchangaElementCopyWith<$Res> get nakshatra;@override $PanchangaElementCopyWith<$Res> get yogam;@override $PanchangaElementCopyWith<$Res> get karanam;@override $TimeWindowCopyWith<$Res> get rahuKalam;@override $TimeWindowCopyWith<$Res> get yamagandam;@override $TimeWindowCopyWith<$Res> get kuligai;@override $TimeWindowCopyWith<$Res> get abhijit;

}
/// @nodoc
class __$PanchangamCopyWithImpl<$Res>
    implements _$PanchangamCopyWith<$Res> {
  __$PanchangamCopyWithImpl(this._self, this._then);

  final _Panchangam _self;
  final $Res Function(_Panchangam) _then;

/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localDate = null,Object? weekday = null,Object? tamilDate = null,Object? tithi = null,Object? nakshatra = null,Object? yogam = null,Object? karanam = null,Object? sunrise = null,Object? sunset = null,Object? rahuKalam = null,Object? yamagandam = null,Object? kuligai = null,Object? nallaNeram = null,Object? abhijit = null,}) {
  return _then(_Panchangam(
localDate: null == localDate ? _self.localDate : localDate // ignore: cast_nullable_to_non_nullable
as DateTime,weekday: null == weekday ? _self.weekday : weekday // ignore: cast_nullable_to_non_nullable
as int,tamilDate: null == tamilDate ? _self.tamilDate : tamilDate // ignore: cast_nullable_to_non_nullable
as TamilDate,tithi: null == tithi ? _self.tithi : tithi // ignore: cast_nullable_to_non_nullable
as PanchangaElement,nakshatra: null == nakshatra ? _self.nakshatra : nakshatra // ignore: cast_nullable_to_non_nullable
as PanchangaElement,yogam: null == yogam ? _self.yogam : yogam // ignore: cast_nullable_to_non_nullable
as PanchangaElement,karanam: null == karanam ? _self.karanam : karanam // ignore: cast_nullable_to_non_nullable
as PanchangaElement,sunrise: null == sunrise ? _self.sunrise : sunrise // ignore: cast_nullable_to_non_nullable
as DateTime,sunset: null == sunset ? _self.sunset : sunset // ignore: cast_nullable_to_non_nullable
as DateTime,rahuKalam: null == rahuKalam ? _self.rahuKalam : rahuKalam // ignore: cast_nullable_to_non_nullable
as TimeWindow,yamagandam: null == yamagandam ? _self.yamagandam : yamagandam // ignore: cast_nullable_to_non_nullable
as TimeWindow,kuligai: null == kuligai ? _self.kuligai : kuligai // ignore: cast_nullable_to_non_nullable
as TimeWindow,nallaNeram: null == nallaNeram ? _self._nallaNeram : nallaNeram // ignore: cast_nullable_to_non_nullable
as List<TimeWindow>,abhijit: null == abhijit ? _self.abhijit : abhijit // ignore: cast_nullable_to_non_nullable
as TimeWindow,
  ));
}

/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TamilDateCopyWith<$Res> get tamilDate {
  
  return $TamilDateCopyWith<$Res>(_self.tamilDate, (value) {
    return _then(_self.copyWith(tamilDate: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get tithi {
  
  return $PanchangaElementCopyWith<$Res>(_self.tithi, (value) {
    return _then(_self.copyWith(tithi: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get nakshatra {
  
  return $PanchangaElementCopyWith<$Res>(_self.nakshatra, (value) {
    return _then(_self.copyWith(nakshatra: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get yogam {
  
  return $PanchangaElementCopyWith<$Res>(_self.yogam, (value) {
    return _then(_self.copyWith(yogam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PanchangaElementCopyWith<$Res> get karanam {
  
  return $PanchangaElementCopyWith<$Res>(_self.karanam, (value) {
    return _then(_self.copyWith(karanam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get rahuKalam {
  
  return $TimeWindowCopyWith<$Res>(_self.rahuKalam, (value) {
    return _then(_self.copyWith(rahuKalam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get yamagandam {
  
  return $TimeWindowCopyWith<$Res>(_self.yamagandam, (value) {
    return _then(_self.copyWith(yamagandam: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get kuligai {
  
  return $TimeWindowCopyWith<$Res>(_self.kuligai, (value) {
    return _then(_self.copyWith(kuligai: value));
  });
}/// Create a copy of Panchangam
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get abhijit {
  
  return $TimeWindowCopyWith<$Res>(_self.abhijit, (value) {
    return _then(_self.copyWith(abhijit: value));
  });
}
}

// dart format on
