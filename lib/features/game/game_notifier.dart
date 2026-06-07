import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mystery_shared/mystery_shared.dart';

import 'game_state.dart';

class GameNotifier extends StateNotifier<AsyncValue<GameState>> {
  GameNotifier() : super(const AsyncValue.loading());

  final _unlockClue = UnlockClueUseCase();

  void load({
    required MysteryCase case_,
    required List<Clue> clues,
    required List<Suspect> suspects,
    required PlayerProgress progress,
  }) {
    state = AsyncValue.data(GameState(
      case_: case_,
      clues: clues,
      suspects: suspects,
      progress: progress,
    ));
  }

  void selectClue(Clue clue) => _update((s) => s.copyWith(selectedClue: clue));

  void clearSelectedClue() => _update((s) => s.copyWith(selectedClue: null));

  void selectSuspect(Suspect suspect) =>
      _update((s) => s.copyWith(selectedSuspect: suspect));

  void clearSelectedSuspect() => _update((s) => s.copyWith(selectedSuspect: null));

  void unlockClue(String clueId) {
    final current = state.valueOrNull;
    if (current == null) return;

    final clue = current.clues.firstWhere((c) => c.id == clueId);
    final result = _unlockClue(progress: current.progress, clue: clue);

    if (result case UnlockClueSuccess(:final progress)) {
      _update((s) => s.copyWith(progress: progress, selectedClue: clue));
    }
  }

  void interrogateSuspect(String suspectId) {
    final current = state.valueOrNull;
    if (current == null) return;

    final updated = current.progress.copyWith(
      interrogatedSuspectIds: [
        ...current.progress.interrogatedSuspectIds,
        if (!current.progress.interrogatedSuspectIds.contains(suspectId)) suspectId,
      ],
    );
    _update((s) => s.copyWith(progress: updated));
  }

  void _update(GameState Function(GameState) fn) {
    state = state.whenData(fn);
  }
}
