import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../cases/case_providers.dart';
import 'game_notifier.dart';
import 'game_state.dart';

final gameNotifierProvider =
    StateNotifierProvider.autoDispose<GameNotifier, AsyncValue<GameState>>(
  (ref) => GameNotifier(),
);

// Carrega clues e suspects de um caso
final caseCluesProvider =
    FutureProvider.autoDispose.family<List<Clue>, String>((ref, caseId) {
  return ref.watch(caseRepositoryProvider).getClues(caseId);
});

final caseSuspectsProvider =
    FutureProvider.autoDispose.family<List<Suspect>, String>((ref, caseId) {
  return ref.watch(caseRepositoryProvider).getSuspects(caseId);
});

// Progresso inicial do jogador para um caso
final initialProgressProvider =
    Provider.autoDispose.family<PlayerProgress, String>((ref, caseId) {
  final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anon';
  return PlayerProgress(
    playerId: uid,
    caseId: caseId,
    progress: CaseProgress.inProgress,
    startedAt: DateTime.now(),
  );
});
