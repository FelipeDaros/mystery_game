import 'package:flutter/material.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../../core/theme/app_theme.dart';

class ClueDetailSheet extends StatelessWidget {
  const ClueDetailSheet({super.key, required this.clue, required this.isNew});

  final Clue clue;
  final bool isNew;

  static Future<void> show(BuildContext context, Clue clue, {required bool isNew}) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => ClueDetailSheet(clue: clue, isNew: isNew),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(_typeIcon(clue.type), color: AppColors.secondary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(clue.title, style: AppTextStyles.subtitle),
              ),
              if (isNew)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'NOVA',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.success,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _typeLabel(clue.type),
            style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 16),
          Text(clue.description, style: AppTextStyles.body),
          const SizedBox(height: 8),
          Row(
            children: List.generate(
              3,
              (i) => Icon(
                Icons.star,
                size: 16,
                color: i < clue.weight ? AppColors.secondary : AppColors.outline,
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Continuar investigando'),
            ),
          ),
        ],
      ),
    );
  }

  IconData _typeIcon(ClueType type) => switch (type) {
        ClueType.physical => Icons.fingerprint,
        ClueType.testimonial => Icons.record_voice_over,
        ClueType.documentary => Icons.description,
      };

  String _typeLabel(ClueType type) => switch (type) {
        ClueType.physical => 'Prova física',
        ClueType.testimonial => 'Testemunho',
        ClueType.documentary => 'Documento',
      };
}
