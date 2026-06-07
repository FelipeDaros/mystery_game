import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../core/theme/app_theme.dart';
import 'case_providers.dart';

class CasesScreen extends ConsumerWidget {
  const CasesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final casesAsync = ref.watch(casesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Casos')),
      body: casesAsync.when(
        data: (cases) => cases.isEmpty
            ? _EmptyState()
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: cases.length,
                itemBuilder: (context, i) => _CaseCard(case_: cases[i]),
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 48, color: AppColors.error),
              const SizedBox(height: 16),
              Text('Erro ao carregar casos', style: AppTextStyles.body),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => ref.invalidate(casesProvider),
                child: const Text('Tentar novamente'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CaseCard extends StatelessWidget {
  const _CaseCard({required this.case_});

  final MysteryCase case_;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(case_.title, style: AppTextStyles.subtitle),
                ),
                if (case_.isFree)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'GRÁTIS',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(case_.synopsis, style: AppTextStyles.body.copyWith(color: AppColors.onSurface)),
            const SizedBox(height: 12),
            Row(
              children: [
                _Tag(label: _difficultyLabel(case_.difficulty), icon: Icons.bar_chart),
                const SizedBox(width: 12),
                _Tag(label: '~${case_.estimatedMinutes} min', icon: Icons.schedule),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.push('/game/${case_.id}'),
                child: const Text('Investigar'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _difficultyLabel(CaseDifficulty d) => switch (d) {
        CaseDifficulty.easy => 'Fácil',
        CaseDifficulty.medium => 'Médio',
        CaseDifficulty.hard => 'Difícil',
      };
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: AppColors.onSurface),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.caption.copyWith(color: AppColors.onSurface)),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Nenhum caso disponível.', style: AppTextStyles.body),
    );
  }
}
