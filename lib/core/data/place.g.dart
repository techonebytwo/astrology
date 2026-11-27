// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Place _$PlaceFromJson(Map<String, dynamic> json) => _Place(
  name: json['name'] as String,
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  timeZone: json['timeZone'] as String,
  nameTa: json['nameTa'] as String?,
  admin1: json['admin1'] as String?,
  country: json['country'] as String?,
  population: (json['population'] as num?)?.toInt() ?? 0,
  id: (json['id'] as num?)?.toInt(),
);

Map<String, dynamic> _$PlaceToJson(_Place instance) => <String, dynamic>{
  'name': instance.name,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'timeZone': instance.timeZone,
  'nameTa': instance.nameTa,
  'admin1': instance.admin1,
  'country': instance.country,
  'population': instance.population,
  'id': instance.id,
};
