import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../core/theme/app_theme.dart';
import 'admin_providers.dart';

class AdminCaseDetailScreen extends ConsumerWidget {
  const AdminCaseDetailScreen({super.key, required this.caseId});

  final String caseId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pendingAsync = ref.watch(pendingCasesProvider);

    return pendingAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text('Erro: $e', style: TextStyle(color: AppColors.error)),
        ),
      ),
      data: (cases) {
        final mystery = cases.where((c) => c.id == caseId).firstOrNull;
        if (mystery == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Não encontrado')),
            body: const Center(child: Text('História não encontrada ou já revisada.')),
          );
        }
        return _DetailView(mystery: mystery);
      },
    );
  }
}

class _DetailView extends ConsumerWidget {
  const _DetailView({required this.mystery});

  final MysteryCase mystery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cluesAsync = ref.watch(adminCluesProvider(mystery.id));
    final suspectsAsync = ref.watch(adminSuspectsProvider(mystery.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(mystery.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionCard(
            title: 'Visão Geral',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoRow(icon: Icons.description_outlined, label: mystery.synopsis),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _Chip(
                      label: _difficultyLabel(mystery.difficulty),
                      color: _difficultyColor(mystery.difficulty),
                    ),
                    const SizedBox(width: 8),
                    _Chip(
                      label: '${mystery.estimatedMinutes} min',
                      color: AppColors.primaryLight,
                    ),
                    const SizedBox(width: 8),
                    _Chip(
                      label: mystery.isFree ? 'Gratuito' : 'Premium',
                      color: mystery.isFree
                          ? AppColors.success
                          : AppColors.secondary,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Suspeitos',
            child: suspectsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Erro: $e',
                  style: TextStyle(color: AppColors.error)),
              data: (suspects) => suspects.isEmpty
                  ? Text('Nenhum suspeito cadastrado.',
                      style: AppTextStyles.body
                          .copyWith(color: AppColors.onSurface))
                  : Column(
                      children: suspects
                          .map((s) => _SuspectTile(suspect: s))
                          .toList(),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          _SectionCard(
            title: 'Pistas',
            child: cluesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Erro: $e',
                  style: TextStyle(color: AppColors.error)),
              data: (clues) => clues.isEmpty
                  ? Text('Nenhuma pista cadastrada.',
                      style: AppTextStyles.body
                          .copyWith(color: AppColors.onSurface))
                  : Column(
                      children: clues.map((c) => _ClueTile(clue: c)).toList(),
                    ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
      bottomNavigationBar: _ReviewBar(mystery: mystery),
    );
  }

  String _difficultyLabel(CaseDifficulty d) => switch (d) {
        CaseDifficulty.easy => 'Fácil',
        CaseDifficulty.medium => 'Médio',
        CaseDifficulty.hard => 'Difícil',
      };

  Color _difficultyColor(CaseDifficulty d) => switch (d) {
        CaseDifficulty.easy => AppColors.success,
        CaseDifficulty.medium => AppColors.warning,
        CaseDifficulty.hard => AppColors.error,
      };
}

class _ReviewBar extends ConsumerStatefulWidget {
  const _ReviewBar({required this.mystery});

  final MysteryCase mystery;

  @override
  ConsumerState<_ReviewBar> createState() => _ReviewBarState();
}

class _ReviewBarState extends ConsumerState<_ReviewBar> {
  bool _loading = false;

  Future<void> _approve() async {
    setState(() => _loading = true);
    try {
      await ref
          .read(adminRepositoryProvider)
          .approveCase(widget.mystery.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('História aprovada com sucesso!'),
            backgroundColor: AppColors.success,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao aprovar: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _showRejectDialog() async {
    final controller = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Rejeitar história', style: AppTextStyles.subtitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Explique o motivo da rejeição para o autor:',
                style: AppTextStyles.body.copyWith(color: AppColors.onSurface)),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              maxLines: 4,
              autofocus: true,
              style: AppTextStyles.body,
              decoration: InputDecoration(
                hintText: 'Ex: A solução está mal definida, faltam pistas...',
                hintStyle:
                    AppTextStyles.caption.copyWith(color: AppColors.onSurface),
                filled: true,
                fillColor: AppColors.surfaceVariant,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.outline),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: AppColors.onPrimary,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Rejeitar'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final note = controller.text.trim();
    if (!mounted) return;

    setState(() => _loading = true);
    try {
      await ref
          .read(adminRepositoryProvider)
          .rejectCase(widget.mystery.id, note);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('História rejeitada.'),
            backgroundColor: AppColors.warning,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao rejeitar: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _loading ? null : _showRejectDialog,
                icon: const Icon(Icons.close, color: AppColors.error),
                label: const Text('Rejeitar',
                    style: TextStyle(color: AppColors.error)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _loading ? null : _approve,
                icon: _loading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check),
                label: const Text('Aprovar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: AppColors.primaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.subtitle),
            const Divider(height: 20),
            child,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppColors.onSurface),
        const SizedBox(width: 8),
        Expanded(
          child: Text(label,
              style: AppTextStyles.body.copyWith(color: AppColors.onSurface)),
        ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(label,
          style: AppTextStyles.caption
              .copyWith(color: color, fontWeight: FontWeight.w600)),
    );
  }
}

class _SuspectTile extends StatelessWidget {
  const _SuspectTile({required this.suspect});

  final Suspect suspect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.person, size: 18, color: AppColors.secondary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${suspect.name} — ${suspect.role}',
                  style: AppTextStyles.body
                      .copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  suspect.initialStatement,
                  style: AppTextStyles.caption
                      .copyWith(color: AppColors.onSurface),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _MotiveChip(
                        label: 'Motivo',
                        active: suspect.hasMotive),
                    const SizedBox(width: 6),
                    _MotiveChip(
                        label: 'Oportunidade',
                        active: suspect.hasOpportunity),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MotiveChip extends StatelessWidget {
  const _MotiveChip({required this.label, required this.active});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.warning : AppColors.outline;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label,
          style: AppTextStyles.caption.copyWith(color: color)),
    );
  }
}

class _ClueTile extends StatelessWidget {
  const _ClueTile({required this.clue});

  final Clue clue;

  @override
  Widget build(BuildContext context) {
    final typeLabel = switch (clue.type) {
      ClueType.physical => 'Física',
      ClueType.testimonial => 'Testemunhal',
      ClueType.documentary => 'Documental',
    };
    final typeColor = switch (clue.type) {
      ClueType.physical => AppColors.warning,
      ClueType.testimonial => AppColors.secondary,
      ClueType.documentary => AppColors.primaryLight,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.search, size: 18, color: AppColors.secondary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(clue.title,
                          style: AppTextStyles.body
                              .copyWith(fontWeight: FontWeight.w600)),
                    ),
                    _Chip(label: typeLabel, color: typeColor),
                  ],
                ),
                Text(
                  clue.description,
                  style: AppTextStyles.caption
                      .copyWith(color: AppColors.onSurface),
                ),
                const SizedBox(height: 4),
                Row(
                  children: List.generate(
                    3,
                    (i) => Icon(
                      i < clue.weight ? Icons.star : Icons.star_border,
                      size: 14,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
