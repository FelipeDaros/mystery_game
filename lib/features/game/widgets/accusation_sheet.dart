import 'package:flutter/material.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../../core/theme/app_theme.dart';

class AccusationResult {
  const AccusationResult({
    required this.culpritId,
    required this.motive,
    required this.method,
  });
  final String culpritId;
  final String motive;
  final String method;
}

class AccusationSheet extends StatefulWidget {
  const AccusationSheet({super.key, required this.suspects, required this.attemptsLeft});

  final List<Suspect> suspects;
  final int attemptsLeft;

  static Future<AccusationResult?> show(
    BuildContext context, {
    required List<Suspect> suspects,
    required int attemptsLeft,
  }) {
    return showModalBottomSheet<AccusationResult>(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => AccusationSheet(suspects: suspects, attemptsLeft: attemptsLeft),
    );
  }

  @override
  State<AccusationSheet> createState() => _AccusationSheetState();
}

class _AccusationSheetState extends State<AccusationSheet> {
  Suspect? _culprit;
  String? _motive;
  String? _method;

  static const _motives = ['divida', 'fraude', 'heranca', 'vinganca', 'ciume', 'segredo'];
  static const _methods = ['veneno', 'arma_fogo', 'arma_branca', 'asfixia', 'outro'];

  static const _motiveLabels = {
    'divida': 'Dívida',
    'fraude': 'Fraude',
    'heranca': 'Herança',
    'vinganca': 'Vingança',
    'ciume': 'Ciúme',
    'segredo': 'Segredo',
  };

  static const _methodLabels = {
    'veneno': 'Veneno',
    'arma_fogo': 'Arma de fogo',
    'arma_branca': 'Arma branca',
    'asfixia': 'Asfixia',
    'outro': 'Outro',
  };

  bool get _canAccuse => _culprit != null && _motive != null && _method != null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.gavel, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text('Fazer acusação', style: AppTextStyles.subtitle),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${widget.attemptsLeft} tentativa${widget.attemptsLeft != 1 ? 's' : ''} restante${widget.attemptsLeft != 1 ? 's' : ''}',
                    style: AppTextStyles.caption.copyWith(color: AppColors.error),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Errar tem penalidade de 5 min de cooldown.',
              style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
            ),
            const SizedBox(height: 24),

            // Culpado
            Text('Culpado', style: AppTextStyles.button.copyWith(color: AppColors.secondary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.suspects.map((s) {
                final selected = _culprit?.id == s.id;
                return ChoiceChip(
                  label: Text(s.name),
                  selected: selected,
                  onSelected: (_) => setState(() => _culprit = s),
                  selectedColor: AppColors.secondary.withValues(alpha: 0.3),
                  labelStyle: AppTextStyles.caption.copyWith(
                    color: selected ? AppColors.secondary : AppColors.onSurface,
                  ),
                  backgroundColor: AppColors.surfaceVariant,
                  side: BorderSide(
                    color: selected ? AppColors.secondary : AppColors.outline,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Motivo
            Text('Motivo', style: AppTextStyles.button.copyWith(color: AppColors.secondary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _motives.map((m) {
                final selected = _motive == m;
                return ChoiceChip(
                  label: Text(_motiveLabels[m]!),
                  selected: selected,
                  onSelected: (_) => setState(() => _motive = m),
                  selectedColor: AppColors.secondary.withValues(alpha: 0.3),
                  labelStyle: AppTextStyles.caption.copyWith(
                    color: selected ? AppColors.secondary : AppColors.onSurface,
                  ),
                  backgroundColor: AppColors.surfaceVariant,
                  side: BorderSide(
                    color: selected ? AppColors.secondary : AppColors.outline,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Método
            Text('Método', style: AppTextStyles.button.copyWith(color: AppColors.secondary)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _methods.map((m) {
                final selected = _method == m;
                return ChoiceChip(
                  label: Text(_methodLabels[m]!),
                  selected: selected,
                  onSelected: (_) => setState(() => _method = m),
                  selectedColor: AppColors.secondary.withValues(alpha: 0.3),
                  labelStyle: AppTextStyles.caption.copyWith(
                    color: selected ? AppColors.secondary : AppColors.onSurface,
                  ),
                  backgroundColor: AppColors.surfaceVariant,
                  side: BorderSide(
                    color: selected ? AppColors.secondary : AppColors.outline,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _canAccuse
                    ? () => Navigator.of(context).pop(AccusationResult(
                          culpritId: _culprit!.id,
                          motive: _motive!,
                          method: _method!,
                        ))
                    : null,
                child: const Text('Acusar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
