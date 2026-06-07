// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'suspect.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SuspectImpl _$$SuspectImplFromJson(Map<String, dynamic> json) =>
    _$SuspectImpl(
      id: json['id'] as String,
      caseId: json['caseId'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      avatarAsset: json['avatarAsset'] as String,
      initialStatement: json['initialStatement'] as String,
      hasOpportunity: json['hasOpportunity'] as bool,
      hasMotive: json['hasMotive'] as bool,
      dialogueKeys: (json['dialogueKeys'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$SuspectImplToJson(_$SuspectImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'caseId': instance.caseId,
      'name': instance.name,
      'role': instance.role,
      'avatarAsset': instance.avatarAsset,
      'initialStatement': instance.initialStatement,
      'hasOpportunity': instance.hasOpportunity,
      'hasMotive': instance.hasMotive,
      'dialogueKeys': instance.dialogueKeys,
    };
