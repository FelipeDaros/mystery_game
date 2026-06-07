import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../core/theme/app_theme.dart';
import '../cases/case_providers.dart';
import 'accusation_service.dart';
import 'flame/mystery_game.dart';
import 'game_providers.dart';
import 'result_screen.dart';
import 'widgets/accusation_sheet.dart';
import 'widgets/clue_detail_sheet.dart';
import 'widgets/evidence_board.dart';
import 'widgets/game_hud.dart';
import 'widgets/interrogation_sheet.dart';
import 'widgets/suspects_sheet.dart';

class GameScreen extends ConsumerStatefulWidget {
  const GameScreen({super.key, required this.caseId});

  final String caseId;

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  MysteryGame? _game;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadGame());
  }

  Future<void> _loadGame() async {
    final case_ = await ref.read(caseByIdProvider(widget.caseId).future);
    final clues = await ref.read(caseCluesProvider(widget.caseId).future);
    final suspects = await ref.read(caseSuspectsProvider(widget.caseId).future);
    final progress = ref.read(initialProgressProvider(widget.caseId));

    if (!mounted) return;

    ref.read(gameNotifierProvider.notifier).load(
          case_: case_!,
          clues: clues,
          suspects: suspects,
          progress: progress,
        );

    setState(() {
      _game = MysteryGame(
        caseId: widget.caseId,
        clues: clues,
        unlockedClueIds: progress.unlockedClueIds,
        onClueTapped: _onClueTapped,
      );
    });
  }

  void _onClueTapped(String clueId) {
    final gameState = ref.read(gameNotifierProvider).valueOrNull;
    if (gameState == null) return;

    final isNew = !gameState.isClueUnlocked(clueId);
    ref.read(gameNotifierProvider.notifier).unlockClue(clueId);

    final clue = gameState.clues.firstWhere((c) => c.id == clueId);
    if (mounted) ClueDetailSheet.show(context, clue, isNew: isNew);
  }

  void _openSuspects() {
    final gameState = ref.read(gameNotifierProvider).valueOrNull;
    if (gameState == null) return;

    SuspectsSheet.show(
      context,
      suspects: gameState.suspects,
      interrogatedIds: gameState.progress.interrogatedSuspectIds,
      onInterrogate: _onInterrogate,
    );
  }

  void _onInterrogate(Suspect suspect) {
    final gameState = ref.read(gameNotifierProvider).valueOrNull;
    if (gameState == null) return;

    final isFirst = !gameState.progress.interrogatedSuspectIds.contains(suspect.id);
    ref.read(gameNotifierProvider.notifier).interrogateSuspect(suspect.id);

    InterrogationSheet.show(context, suspect: suspect, isFirstTime: isFirst);
  }

  Future<void> _openAccusation() async {
    final gameState = ref.read(gameNotifierProvider).valueOrNull;
    if (gameState == null) return;

    final attemptsLeft = 3 - gameState.progress.accusationAttempts;
    final result = await AccusationSheet.show(
      context,
      suspects: gameState.suspects,
      attemptsLeft: attemptsLeft,
    );

    if (result == null || !mounted) return;

    _showValidating(result);
  }

  Future<void> _showValidating(AccusationResult accusation) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surface,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppColors.secondary),
            const SizedBox(height: 16),
            Text('Validando acusação...', style: AppTextStyles.body),
          ],
        ),
      ),
    );

    try {
      final service = AccusationService();
      final result = await service.validate(
        caseId: widget.caseId,
        culpritSuspectId: accusation.culpritId,
        motive: accusation.motive,
        method: accusation.method,
      );

      if (!mounted) return;
      Navigator.of(context).pop(); // fecha loading

      final caseOver = result.isCorrect || result.attemptsLeft == 0;
      if (caseOver) {
        _navigateToResult(result);
      } else {
        _showWrongAccusationFeedback(result.attemptsLeft);
      }
    } catch (e) {
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao validar: $e'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _navigateToResult(AccusationServiceResult result) {
    final gameState = ref.read(gameNotifierProvider).valueOrNull;
    context.push(
      '/result',
      extra: ResultScreenArgs(
        isCorrect: result.isCorrect,
        attemptsUsed: result.attemptsUsed,
        attemptsLeft: result.attemptsLeft,
        caseTitle: gameState?.case_.title ?? '',
        unlockedCluesCount: gameState?.unlockedClues.length ?? 0,
        totalCluesCount: gameState?.clues.length ?? 0,
      ),
    );
  }

  void _showWrongAccusationFeedback(int attemptsLeft) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        content: Row(
          children: [
            const Icon(Icons.close_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Text(
              'Acusação errada. $attemptsLeft tentativa${attemptsLeft != 1 ? 's' : ''} restante${attemptsLeft != 1 ? 's' : ''}.',
              style: AppTextStyles.body.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gameAsync = ref.watch(gameNotifierProvider);

    return Scaffold(
      body: gameAsync.when(
        loading: () => const _LoadingView(),
        error: (_, _) => _ErrorView(onRetry: _loadGame),
        data: (gameState) => _game == null
            ? const _LoadingView()
            : Stack(
                children: [
                  GameWidget(game: _game!),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: GameHud(
                      case_: gameState.case_,
                      unlockedCount: gameState.unlockedClues.length,
                      totalClues: gameState.clues.length,
                      onEvidenceBoard: () => EvidenceBoardSheet.show(
                        context,
                        gameState.unlockedClues,
                      ),
                      onSuspects: _openSuspects,
                      onAccuse: _openAccusation,
                      onClose: () => Navigator.of(context).pop(),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _LoadingView extends StatelessWidget {
  const _LoadingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Preparando a cena...', style: AppTextStyles.body),
            const SizedBox(height: 24),
            const CircularProgressIndicator(color: AppColors.secondary),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 16),
            Text('Erro ao carregar o caso', style: AppTextStyles.body),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: onRetry, child: const Text('Tentar novamente')),
          ],
        ),
      ),
    );
  }
}
