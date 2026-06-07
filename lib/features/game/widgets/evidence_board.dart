import 'package:flutter/material.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../../core/theme/app_theme.dart';
import 'clue_detail_sheet.dart';

class EvidenceBoardSheet extends StatelessWidget {
  const EvidenceBoardSheet({super.key, required this.unlockedClues});

  final List<Clue> unlockedClues;

  static Future<void> show(BuildContext context, List<Clue> clues) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => EvidenceBoardSheet(unlockedClues: clues),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      maxChildSize: 0.92,
      minChildSize: 0.4,
      expand: false,
      builder: (context, controller) => Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.outline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                const Icon(Icons.search, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text('Evidências', style: AppTextStyles.subtitle),
                const Spacer(),
                Text(
                  '${unlockedClues.length} pista${unlockedClues.length != 1 ? 's' : ''}',
                  style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
                ),
              ],
            ),
          ),
          Expanded(
            child: unlockedClues.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 48, color: AppColors.outline),
                        const SizedBox(height: 12),
                        Text(
                          'Nenhuma pista encontrada ainda.\nExplore a cena!',
                          style: AppTextStyles.body.copyWith(color: AppColors.onSurface),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    controller: controller,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: unlockedClues.length,
                    separatorBuilder: (_, _) => const Divider(color: AppColors.outline),
                    itemBuilder: (context, i) {
                      final clue = unlockedClues[i];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(_typeIcon(clue.type), color: AppColors.secondary),
                        title: Text(clue.title, style: AppTextStyles.body),
                        subtitle: Text(
                          _typeLabel(clue.type),
                          style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(
                            3,
                            (j) => Icon(
                              Icons.star,
                              size: 12,
                              color: j < clue.weight ? AppColors.secondary : AppColors.outline,
                            ),
                          ),
                        ),
                        onTap: () => ClueDetailSheet.show(context, clue, isNew: false),
                      );
                    },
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
