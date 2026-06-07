import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mystery_shared/mystery_shared.dart';

part 'game_state.freezed.dart';

enum GamePhase { loading, exploration, accusation, result }

@freezed
class GameState with _$GameState {
  const factory GameState({
    required MysteryCase case_,
    required List<Clue> clues,
    required List<Suspect> suspects,
    required PlayerProgress progress,
    @Default(GamePhase.exploration) GamePhase phase,
    Clue? selectedClue,
    Suspect? selectedSuspect,
  }) = _GameState;

  const GameState._();

  List<Clue> get unlockedClues =>
      clues.where((c) => progress.unlockedClueIds.contains(c.id)).toList();

  bool isClueUnlocked(String clueId) => progress.unlockedClueIds.contains(clueId);
}
