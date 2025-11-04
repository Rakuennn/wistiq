// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wistiq_class.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WistiqClass _$WistiqClassFromJson(Map<String, dynamic> json) => _WistiqClass(
  id: (json['id'] as num?)?.toInt(),
  ownerId: (json['ownerId'] as num).toInt(),
  tags: (json['tags'] as num).toInt(),
  className: json['className'] as String,
  visibility: json['visibility'] as bool,
);

Map<String, dynamic> _$WistiqClassToJson(_WistiqClass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'ownerId': instance.ownerId,
      'tags': instance.tags,
      'className': instance.className,
      'visibility': instance.visibility,
    };
