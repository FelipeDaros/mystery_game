// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clue.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClueImpl _$$ClueImplFromJson(Map<String, dynamic> json) => _$ClueImpl(
      id: json['id'] as String,
      caseId: json['caseId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: $enumDecode(_$ClueTypeEnumMap, json['type']),
      weight: (json['weight'] as num).toInt(),
      imageAsset: json['imageAsset'] as String?,
      locationId: json['locationId'] as String?,
    );

Map<String, dynamic> _$$ClueImplToJson(_$ClueImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caseId': instance.caseId,
      'title': instance.title,
      'description': instance.description,
      'type': _$ClueTypeEnumMap[instance.type]!,
      'weight': instance.weight,
      'imageAsset': instance.imageAsset,
      'locationId': instance.locationId,
    };

const _$ClueTypeEnumMap = {
  ClueType.physical: 'physical',
  ClueType.testimonial: 'testimonial',
  ClueType.documentary: 'documentary',
};
