import 'package:flutter/material.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../../core/theme/app_theme.dart';

class InterrogationSheet extends StatelessWidget {
  const InterrogationSheet({
    super.key,
    required this.suspect,
    required this.isFirstTime,
  });

  final Suspect suspect;
  final bool isFirstTime;

  static Future<void> show(
    BuildContext context, {
    required Suspect suspect,
    required bool isFirstTime,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => InterrogationSheet(suspect: suspect, isFirstTime: isFirstTime),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.surfaceVariant,
                child: Text(
                  suspect.name[0],
                  style: AppTextStyles.title.copyWith(color: AppColors.secondary),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(suspect.name, style: AppTextStyles.subtitle),
                    Text(
                      suspect.role,
                      style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
                    ),
                  ],
                ),
              ),
              if (isFirstTime)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'NOVO',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.warning,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '"${suspect.initialStatement}"',
                  style: AppTextStyles.body.copyWith(
                    fontStyle: FontStyle.italic,
                    color: AppColors.onBackground,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                suspect.hasOpportunity ? Icons.warning_amber : Icons.check_circle,
                size: 16,
                color: suspect.hasOpportunity ? AppColors.warning : AppColors.success,
              ),
              const SizedBox(width: 6),
              Text(
                suspect.hasOpportunity ? 'Tinha oportunidade' : 'Sem oportunidade',
                style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
              ),
              const SizedBox(width: 16),
              Icon(
                suspect.hasMotive ? Icons.warning_amber : Icons.check_circle,
                size: 16,
                color: suspect.hasMotive ? AppColors.warning : AppColors.success,
              ),
              const SizedBox(width: 6),
              Text(
                suspect.hasMotive ? 'Tem motivo' : 'Sem motivo claro',
                style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Encerrar interrogatório'),
            ),
          ),
        ],
      ),
    );
  }
}
