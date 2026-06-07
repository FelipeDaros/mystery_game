import 'package:freezed_annotation/freezed_annotation.dart';

part 'player_progress.freezed.dart';
part 'player_progress.g.dart';

enum CaseProgress { notStarted, inProgress, solved, failed }

@freezed
class PlayerProgress with _$PlayerProgress {
  const factory PlayerProgress({
    required String playerId,
    required String caseId,
    @Default(CaseProgress.notStarted) CaseProgress progress,
    @Default([]) List<String> unlockedClueIds,
    @Default([]) List<String> interrogatedSuspectIds,
    @Default(0) int accusationAttempts,
    @Default(0) int hintsUsed,
    @Default(0) int score,
    DateTime? startedAt,
    DateTime? completedAt,
  }) = _PlayerProgress;

  factory PlayerProgress.fromJson(Map<String, dynamic> json) =>
      _$PlayerProgressFromJson(json);
}
