import 'package:flutter/material.dart';
import 'package:mystery_shared/mystery_shared.dart';

import '../../../core/theme/app_theme.dart';

class SuspectsSheet extends StatelessWidget {
  const SuspectsSheet({
    super.key,
    required this.suspects,
    required this.interrogatedIds,
    required this.onInterrogate,
  });

  final List<Suspect> suspects;
  final List<String> interrogatedIds;
  final void Function(Suspect) onInterrogate;

  static Future<void> show(
    BuildContext context, {
    required List<Suspect> suspects,
    required List<String> interrogatedIds,
    required void Function(Suspect) onInterrogate,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SuspectsSheet(
        suspects: suspects,
        interrogatedIds: interrogatedIds,
        onInterrogate: onInterrogate,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      maxChildSize: 0.85,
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
                const Icon(Icons.people, color: AppColors.secondary),
                const SizedBox(width: 8),
                Text('Suspeitos', style: AppTextStyles.subtitle),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              controller: controller,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: suspects.length,
              separatorBuilder: (_, _) => const Divider(color: AppColors.outline),
              itemBuilder: (context, i) {
                final suspect = suspects[i];
                final interrogated = interrogatedIds.contains(suspect.id);
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: AppColors.surfaceVariant,
                    child: Text(
                      suspect.name[0],
                      style: AppTextStyles.button.copyWith(color: AppColors.secondary),
                    ),
                  ),
                  title: Text(suspect.name, style: AppTextStyles.body),
                  subtitle: Text(
                    suspect.role,
                    style: AppTextStyles.caption.copyWith(color: AppColors.onSurface),
                  ),
                  trailing: interrogated
                      ? Icon(Icons.check_circle, color: AppColors.success, size: 20)
                      : Icon(Icons.chat_bubble_outline, color: AppColors.secondary, size: 20),
                  onTap: () {
                    Navigator.of(context).pop();
                    onInterrogate(suspect);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
