import '../entities/clue.dart';
import '../entities/player_progress.dart';

class UnlockClueUseCase {
  UnlockClueResult call({
    required PlayerProgress progress,
    required Clue clue,
  }) {
    if (progress.unlockedClueIds.contains(clue.id)) {
      return const UnlockClueResult.alreadyUnlocked();
    }

    final updated = progress.copyWith(
      unlockedClueIds: [...progress.unlockedClueIds, clue.id],
    );

    return UnlockClueResult.success(updated);
  }
}

sealed class UnlockClueResult {
  const UnlockClueResult();
  const factory UnlockClueResult.success(PlayerProgress progress) =
      UnlockClueSuccess;
  const factory UnlockClueResult.alreadyUnlocked() = UnlockClueAlreadyUnlocked;
}

final class UnlockClueSuccess extends UnlockClueResult {
  final PlayerProgress progress;
  const UnlockClueSuccess(this.progress);
}

final class UnlockClueAlreadyUnlocked extends UnlockClueResult {
  const UnlockClueAlreadyUnlocked();
}
