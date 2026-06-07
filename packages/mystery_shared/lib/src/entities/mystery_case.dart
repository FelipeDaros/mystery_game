import 'package:freezed_annotation/freezed_annotation.dart';

part 'mystery_case.freezed.dart';
part 'mystery_case.g.dart';

enum CaseDifficulty { easy, medium, hard }

enum CaseStatus { locked, available, inProgress, completed }

enum ReviewStatus { pendingReview, approved, rejected }

@freezed
class MysteryCase with _$MysteryCase {
  const factory MysteryCase({
    required String id,
    required String title,
    required String synopsis,
    required CaseDifficulty difficulty,
    required int estimatedMinutes,
    required String coverAsset,
    required String sceneAsset,
    @Default(CaseStatus.locked) CaseStatus status,
    @Default(ReviewStatus.pendingReview) ReviewStatus reviewStatus,
    @Default(false) bool isFree,
    String? prerequisiteCaseId,
    String? reviewNote,
  }) = _MysteryCase;

  factory MysteryCase.fromJson(Map<String, dynamic> json) =>
      _$MysteryCaseFromJson(json);
}
