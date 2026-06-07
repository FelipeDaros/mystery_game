import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';

class ResultScreenArgs {
  const ResultScreenArgs({
    required this.isCorrect,
    required this.attemptsUsed,
    required this.attemptsLeft,
    required this.caseTitle,
    required this.unlockedCluesCount,
    required this.totalCluesCount,
  });

  final bool isCorrect;
  final int attemptsUsed;
  final int attemptsLeft;
  final String caseTitle;
  final int unlockedCluesCount;
  final int totalCluesCount;

  int get score {
    if (!isCorrect) return 0;
    const base = 1000;
    final attemptBonus = switch (attemptsUsed) {
      1 => 500,
      2 => 200,
      _ => 0,
    };
    final clueRatio = totalCluesCount > 0
        ? (unlockedCluesCount / totalCluesCount).clamp(0.0, 1.0)
        : 1.0;
    final cluePenalty = ((1.0 - clueRatio) * 300).toInt();
    return (base + attemptBonus - cluePenalty).clamp(0, 1500);
  }
}

class ResultScreen extends StatefulWidget {
  const ResultScreen({super.key, required this.args});

  final ResultScreenArgs args;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeIn;
  late final Animation<double> _scaleIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scaleIn = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args = widget.args;

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: args.isCorrect
                  ? [AppColors.primaryDark, AppColors.background]
                  : [const Color(0xFF2A0D14), AppColors.background],
            ),
          ),
          child: SafeArea(
            child: FadeTransition(
              opacity: _fadeIn,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    const Spacer(flex: 2),
                    _Badge(isCorrect: args.isCorrect, scaleAnimation: _scaleIn),
                    const SizedBox(height: 32),
                    Text(
                      args.isCorrect ? 'CASO RESOLVIDO' : 'CASO ENCERRADO',
                      style: AppTextStyles.title.copyWith(
                        color: args.isCorrect
                            ? AppColors.success
                            : AppColors.error,
                        letterSpacing: 2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      args.caseTitle,
                      style: AppTextStyles.subtitle.copyWith(
                        color: AppColors.secondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      args.isCorrect
                          ? 'Você identificou o culpado e encerrou o mistério.'
                          : 'Suas tentativas se esgotaram.\nO crime permanece sem solução.',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.onSurface,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const Spacer(flex: 1),
                    _StatsRow(args: args),
                    if (args.isCorrect) ...[
                      const SizedBox(height: 24),
                      _ScoreBadge(score: args.score),
                    ],
                    const Spacer(flex: 2),
                    _Actions(isCorrect: args.isCorrect),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.isCorrect, required this.scaleAnimation});

  final bool isCorrect;
  final Animation<double> scaleAnimation;

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: scaleAnimation,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isCorrect
              ? AppColors.success.withAlpha(30)
              : AppColors.error.withAlpha(30),
          border: Border.all(
            color: isCorrect ? AppColors.success : AppColors.error,
            width: 2,
          ),
        ),
        child: Icon(
          isCorrect ? Icons.gavel_rounded : Icons.block_rounded,
          size: 56,
          color: isCorrect ? AppColors.success : AppColors.error,
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.args});

  final ResultScreenArgs args;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outline),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _Stat(
            label: 'Tentativas',
            value: '${args.attemptsUsed}/3',
            icon: Icons.track_changes_outlined,
          ),
          Container(width: 1, height: 40, color: AppColors.outline),
          _Stat(
            label: 'Pistas',
            value: '${args.unlockedCluesCount}/${args.totalCluesCount}',
            icon: Icons.search_rounded,
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.icon});

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.secondary, size: 22),
        const SizedBox(height: 8),
        Text(value,
            style: AppTextStyles.subtitle.copyWith(color: AppColors.onBackground)),
        const SizedBox(height: 2),
        Text(label, style: AppTextStyles.caption.copyWith(color: AppColors.onSurface)),
      ],
    );
  }
}

class _ScoreBadge extends StatelessWidget {
  const _ScoreBadge({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 32),
      decoration: BoxDecoration(
        color: AppColors.secondary.withAlpha(25),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: AppColors.secondary.withAlpha(100)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: AppColors.secondary, size: 22),
          const SizedBox(width: 10),
          Text(
            '$score pts',
            style: AppTextStyles.subtitle.copyWith(
              color: AppColors.secondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.isCorrect});

  final bool isCorrect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => context.go('/cases'),
            child: const Text('Voltar aos casos'),
          ),
        ),
        if (isCorrect) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.secondary,
                side: const BorderSide(color: AppColors.secondary),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                // TODO: compartilhar resultado (Fase 3)
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Compartilhamento em breve!')),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.share_outlined, size: 18),
                  const SizedBox(width: 8),
                  Text('Compartilhar resultado', style: AppTextStyles.button),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
