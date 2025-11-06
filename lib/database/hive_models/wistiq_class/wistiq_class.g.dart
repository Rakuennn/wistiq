// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wistiq_class.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WistiqClassHiveModel _$WistiqClassHiveModelFromJson(
  Map<String, dynamic> json,
) => _WistiqClassHiveModel(
  ownerId: (json['ownerId'] as num).toInt(),
  tags: (json['tags'] as num).toInt(),
  className: json['className'] as String,
  visibility: json['visibility'] as bool,
);

Map<String, dynamic> _$WistiqClassHiveModelToJson(
  _WistiqClassHiveModel instance,
) => <String, dynamic>{
  'ownerId': instance.ownerId,
  'tags': instance.tags,
  'className': instance.className,
  'visibility': instance.visibility,
};
