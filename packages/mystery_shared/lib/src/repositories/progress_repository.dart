import '../entities/player_progress.dart';

abstract interface class ProgressRepository {
  Future<PlayerProgress?> getProgress(String playerId, String caseId);
  Future<void> saveProgress(PlayerProgress progress);
  Future<List<PlayerProgress>> getAllProgress(String playerId);
}
