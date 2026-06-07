import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../core/theme/app_theme.dart';
import 'admin_providers.dart';

class AdminScreen extends ConsumerWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pendingAsync = ref.watch(pendingCasesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Revisão de Histórias'),
        actions: [
          pendingAsync.whenData((cases) => cases.isNotEmpty
              ? Badge(
                  label: Text('${cases.length}'),
                  child: const Icon(Icons.pending_actions),
                )
              : const Icon(Icons.check_circle_outline,
                  color: AppColors.success)).value ??
              const SizedBox.shrink(),
          const SizedBox(width: 16),
        ],
      ),
      body: pendingAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text('Erro ao carregar histórias: $e',
              style: TextStyle(color: AppColors.error)),
        ),
        data: (cases) {
          if (cases.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_outline,
                      color: AppColors.success, size: 64),
                  const SizedBox(height: 16),
                  Text('Nenhuma história pendente',
                      style: AppTextStyles.subtitle),
                  const SizedBox(height: 8),
                  Text('Todas as histórias foram revisadas.',
                      style: AppTextStyles.body
                          .copyWith(color: AppColors.onSurface)),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: cases.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) =>
                _CaseTile(mysteryCase: cases[index]),
          );
        },
      ),
    );
  }
}

class _CaseTile extends StatelessWidget {
  const _CaseTile({required this.mysteryCase});

  final MysteryCase mysteryCase;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.push('/admin/${mysteryCase.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _DifficultyBadge(difficulty: mysteryCase.difficulty),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(mysteryCase.title, style: AppTextStyles.subtitle),
                    const SizedBox(height: 4),
                    Text(
                      mysteryCase.synopsis,
                      style:
                          AppTextStyles.caption.copyWith(color: AppColors.onSurface),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.timer_outlined,
                            size: 14, color: AppColors.onSurface),
                        const SizedBox(width: 4),
                        Text('${mysteryCase.estimatedMinutes} min',
                            style: AppTextStyles.caption
                                .copyWith(color: AppColors.onSurface)),
                        const SizedBox(width: 12),
                        const Icon(Icons.person_outline,
                            size: 14, color: AppColors.onSurface),
                        const SizedBox(width: 4),
                        Text(
                          mysteryCase.isFree ? 'Gratuito' : 'Premium',
                          style: AppTextStyles.caption.copyWith(
                            color: mysteryCase.isFree
                                ? AppColors.success
                                : AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.onSurface),
            ],
          ),
        ),
      ),
    );
  }
}

class _DifficultyBadge extends StatelessWidget {
  const _DifficultyBadge({required this.difficulty});

  final CaseDifficulty difficulty;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (difficulty) {
      CaseDifficulty.easy => ('Fácil', AppColors.success),
      CaseDifficulty.medium => ('Médio', AppColors.warning),
      CaseDifficulty.hard => ('Difícil', AppColors.error),
    };

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Center(
        child: Text(
          label,
          style: AppTextStyles.caption
              .copyWith(color: color, fontWeight: FontWeight.w700),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
