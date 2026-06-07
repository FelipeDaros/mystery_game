import 'package:flutter/material.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../../core/theme/app_theme.dart';

class GameHud extends StatelessWidget {
  const GameHud({
    super.key,
    required this.case_,
    required this.unlockedCount,
    required this.totalClues,
    required this.onEvidenceBoard,
    required this.onSuspects,
    required this.onAccuse,
    required this.onClose,
  });

  final MysteryCase case_;
  final int unlockedCount;
  final int totalClues;
  final VoidCallback onEvidenceBoard;
  final VoidCallback onSuspects;
  final VoidCallback onAccuse;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: onClose,
                  icon: const Icon(Icons.close),
                  color: AppColors.onBackground,
                  style: IconButton.styleFrom(backgroundColor: AppColors.surface),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    case_.title,
                    style: AppTextStyles.button.copyWith(color: AppColors.secondary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _HudChip(
                  icon: Icons.search,
                  label: '$unlockedCount/$totalClues',
                  onTap: onEvidenceBoard,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _HudChip(
                  icon: Icons.people,
                  label: 'Suspeitos',
                  onTap: onSuspects,
                ),
                const SizedBox(width: 8),
                _HudChip(
                  icon: Icons.gavel,
                  label: 'Acusar',
                  onTap: onAccuse,
                  highlight: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HudChip extends StatelessWidget {
  const _HudChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.highlight = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: highlight
              ? AppColors.secondary.withValues(alpha: 0.2)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: highlight
              ? Border.all(color: AppColors.secondary.withValues(alpha: 0.5))
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: AppColors.secondary),
            const SizedBox(width: 6),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(color: AppColors.secondary),
            ),
          ],
        ),
      ),
    );
  }
}
