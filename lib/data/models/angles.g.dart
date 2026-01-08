// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'angles.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Angles _$AnglesFromJson(Map<String, dynamic> json) => _Angles(
  shoulder: (json['shoulder'] as num).toDouble(),
  elbow: (json['elbow'] as num).toDouble(),
  wrist: (json['wrist'] as num).toDouble(),
);

Map<String, dynamic> _$AnglesToJson(_Angles instance) => <String, dynamic>{
  'shoulder': instance.shoulder,
  'elbow': instance.elbow,
  'wrist': instance.wrist,
};
