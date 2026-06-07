import '../entities/accusation.dart';
import '../entities/player_progress.dart';

const _maxAttempts = 3;

class SubmitAccusationUseCase {
  SubmitAccusationResult call({
    required PlayerProgress progress,
    required Accusation accusation,
    required bool isCorrect,
  }) {
    if (progress.accusationAttempts >= _maxAttempts) {
      return const SubmitAccusationResult.maxAttemptsReached();
    }

    final attempts = progress.accusationAttempts + 1;

    if (isCorrect) {
      final updated = progress.copyWith(
        accusationAttempts: attempts,
        progress: CaseProgress.solved,
        completedAt: accusation.submittedAt,
        score: _calculateScore(progress, accusation.submittedAt),
      );
      return SubmitAccusationResult.correct(updated);
    }

    final failed = attempts >= _maxAttempts;
    final updated = progress.copyWith(
      accusationAttempts: attempts,
      progress: failed ? CaseProgress.failed : CaseProgress.inProgress,
      completedAt: failed ? accusation.submittedAt : null,
    );

    return failed
        ? SubmitAccusationResult.failed(updated)
        : SubmitAccusationResult.wrong(updated, attemptsLeft: _maxAttempts - attempts);
  }

  int _calculateScore(PlayerProgress progress, DateTime completedAt) {
    const base = 1000;
    final wrongPenalty = progress.accusationAttempts * 200;
    final hintPenalty = progress.hintsUsed * 150;
    final clueBonus = progress.unlockedClueIds.length * 50;

    final elapsed = completedAt.difference(progress.startedAt!).inSeconds;
    final timeBonus = (elapsed < 600) ? 500 : (elapsed < 1200) ? 250 : 0;

    return (base - wrongPenalty - hintPenalty + clueBonus + timeBonus).clamp(0, 2000).toInt();
  }
}

sealed class SubmitAccusationResult {
  const SubmitAccusationResult();
  const factory SubmitAccusationResult.correct(PlayerProgress progress) = AccusationCorrect;
  const factory SubmitAccusationResult.wrong(PlayerProgress progress, {required int attemptsLeft}) = AccusationWrong;
  const factory SubmitAccusationResult.failed(PlayerProgress progress) = AccusationFailed;
  const factory SubmitAccusationResult.maxAttemptsReached() = AccusationMaxAttemptsReached;
}

final class AccusationCorrect extends SubmitAccusationResult {
  final PlayerProgress progress;
  const AccusationCorrect(this.progress);
}

final class AccusationWrong extends SubmitAccusationResult {
  final PlayerProgress progress;
  final int attemptsLeft;
  const AccusationWrong(this.progress, {required this.attemptsLeft});
}

final class AccusationFailed extends SubmitAccusationResult {
  final PlayerProgress progress;
  const AccusationFailed(this.progress);
}

final class AccusationMaxAttemptsReached extends SubmitAccusationResult {
  const AccusationMaxAttemptsReached();
}
