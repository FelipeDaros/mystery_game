// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accusation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AccusationImpl _$$AccusationImplFromJson(Map<String, dynamic> json) =>
    _$AccusationImpl(
      caseId: json['caseId'] as String,
      playerId: json['playerId'] as String,
      culpritSuspectId: json['culpritSuspectId'] as String,
      motive: json['motive'] as String,
      method: json['method'] as String,
      submittedAt: DateTime.parse(json['submittedAt'] as String),
      isCorrect: json['isCorrect'] as bool? ?? false,
      attemptNumber: (json['attemptNumber'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$AccusationImplToJson(_$AccusationImpl instance) =>
    <String, dynamic>{
      'caseId': instance.caseId,
      'playerId': instance.playerId,
      'culpritSuspectId': instance.culpritSuspectId,
      'motive': instance.motive,
      'method': instance.method,
      'submittedAt': instance.submittedAt.toIso8601String(),
      'isCorrect': instance.isCorrect,
      'attemptNumber': instance.attemptNumber,
    };
