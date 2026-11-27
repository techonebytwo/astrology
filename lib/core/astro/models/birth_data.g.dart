// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'birth_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BirthData _$BirthDataFromJson(Map<String, dynamic> json) => _BirthData(
  name: json['name'] as String,
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  year: (json['year'] as num).toInt(),
  month: (json['month'] as num).toInt(),
  day: (json['day'] as num).toInt(),
  hour: (json['hour'] as num).toInt(),
  minute: (json['minute'] as num).toInt(),
  placeName: json['placeName'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  timeZone: json['timeZone'] as String,
  second: (json['second'] as num?)?.toInt() ?? 0,
  timeUnknown: json['timeUnknown'] as bool? ?? false,
);

Map<String, dynamic> _$BirthDataToJson(_BirthData instance) =>
    <String, dynamic>{
      'name': instance.name,
      'gender': _$GenderEnumMap[instance.gender]!,
      'year': instance.year,
      'month': instance.month,
      'day': instance.day,
      'hour': instance.hour,
      'minute': instance.minute,
      'placeName': instance.placeName,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'timeZone': instance.timeZone,
      'second': instance.second,
      'timeUnknown': instance.timeUnknown,
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.other: 'other',
};

_AstroSettings _$AstroSettingsFromJson(
  Map<String, dynamic> json,
) => _AstroSettings(
  ayanamsa:
      $enumDecodeNullable(_$AyanamsaEnumMap, json['ayanamsa']) ??
      Ayanamsa.lahiri,
  nodeType:
      $enumDecodeNullable(_$NodeTypeEnumMap, json['nodeType']) ?? NodeType.mean,
  dasaYearLength:
      $enumDecodeNullable(_$DasaYearLengthEnumMap, json['dasaYearLength']) ??
      DasaYearLength.julian,
);

Map<String, dynamic> _$AstroSettingsToJson(_AstroSettings instance) =>
    <String, dynamic>{
      'ayanamsa': _$AyanamsaEnumMap[instance.ayanamsa]!,
      'nodeType': _$NodeTypeEnumMap[instance.nodeType]!,
      'dasaYearLength': _$DasaYearLengthEnumMap[instance.dasaYearLength]!,
    };

const _$AyanamsaEnumMap = {
  Ayanamsa.lahiri: 'lahiri',
  Ayanamsa.raman: 'raman',
  Ayanamsa.kp: 'kp',
};

const _$NodeTypeEnumMap = {
  NodeType.mean: 'mean',
  NodeType.trueNode: 'trueNode',
};

const _$DasaYearLengthEnumMap = {
  DasaYearLength.julian: 'julian',
  DasaYearLength.savana: 'savana',
};
