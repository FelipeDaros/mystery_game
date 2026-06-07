// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlayerProgressImpl _$$PlayerProgressImplFromJson(Map<String, dynamic> json) =>
    _$PlayerProgressImpl(
      playerId: json['playerId'] as String,
      caseId: json['caseId'] as String,
      progress: $enumDecodeNullable(_$CaseProgressEnumMap, json['progress']) ??
          CaseProgress.notStarted,
      unlockedClueIds: (json['unlockedClueIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      interrogatedSuspectIds: (json['interrogatedSuspectIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      accusationAttempts: (json['accusationAttempts'] as num?)?.toInt() ?? 0,
      hintsUsed: (json['hintsUsed'] as num?)?.toInt() ?? 0,
      score: (json['score'] as num?)?.toInt() ?? 0,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$$PlayerProgressImplToJson(
        _$PlayerProgressImpl instance) =>
    <String, dynamic>{
      'playerId': instance.playerId,
      'caseId': instance.caseId,
      'progress': _$CaseProgressEnumMap[instance.progress]!,
      'unlockedClueIds': instance.unlockedClueIds,
      'interrogatedSuspectIds': instance.interrogatedSuspectIds,
      'accusationAttempts': instance.accusationAttempts,
      'hintsUsed': instance.hintsUsed,
      'score': instance.score,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
    };

const _$CaseProgressEnumMap = {
  CaseProgress.notStarted: 'notStarted',
  CaseProgress.inProgress: 'inProgress',
  CaseProgress.solved: 'solved',
  CaseProgress.failed: 'failed',
};
