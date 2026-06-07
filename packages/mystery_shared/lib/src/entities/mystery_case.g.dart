// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mystery_case.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MysteryCaseImpl _$$MysteryCaseImplFromJson(Map<String, dynamic> json) =>
    _$MysteryCaseImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      synopsis: json['synopsis'] as String,
      difficulty: $enumDecode(_$CaseDifficultyEnumMap, json['difficulty']),
      estimatedMinutes: (json['estimatedMinutes'] as num).toInt(),
      coverAsset: json['coverAsset'] as String,
      sceneAsset: json['sceneAsset'] as String,
      status: $enumDecodeNullable(_$CaseStatusEnumMap, json['status']) ??
          CaseStatus.locked,
      reviewStatus:
          $enumDecodeNullable(_$ReviewStatusEnumMap, json['reviewStatus']) ??
              ReviewStatus.pendingReview,
      isFree: json['isFree'] as bool? ?? false,
      prerequisiteCaseId: json['prerequisiteCaseId'] as String?,
      reviewNote: json['reviewNote'] as String?,
    );

Map<String, dynamic> _$$MysteryCaseImplToJson(_$MysteryCaseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'synopsis': instance.synopsis,
      'difficulty': _$CaseDifficultyEnumMap[instance.difficulty]!,
      'estimatedMinutes': instance.estimatedMinutes,
      'coverAsset': instance.coverAsset,
      'sceneAsset': instance.sceneAsset,
      'status': _$CaseStatusEnumMap[instance.status]!,
      'reviewStatus': _$ReviewStatusEnumMap[instance.reviewStatus]!,
      'isFree': instance.isFree,
      'prerequisiteCaseId': instance.prerequisiteCaseId,
      'reviewNote': instance.reviewNote,
    };

const _$CaseDifficultyEnumMap = {
  CaseDifficulty.easy: 'easy',
  CaseDifficulty.medium: 'medium',
  CaseDifficulty.hard: 'hard',
};

const _$CaseStatusEnumMap = {
  CaseStatus.locked: 'locked',
  CaseStatus.available: 'available',
  CaseStatus.inProgress: 'inProgress',
  CaseStatus.completed: 'completed',
};

const _$ReviewStatusEnumMap = {
  ReviewStatus.pendingReview: 'pendingReview',
  ReviewStatus.approved: 'approved',
  ReviewStatus.rejected: 'rejected',
};
