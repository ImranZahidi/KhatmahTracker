import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

// Custom widget: progress towards 30 juz'.
// Used on the list screen and (later) the About screen.
class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key, required this.count});

  final int count; // how many different juz' are done

  @override
  Widget build(BuildContext context) {
    // never more than 1.0, even if count goes past 30
    final double progress = count >= 30 ? 1.0 : count / 30;
    final int percent = (progress * 100).round();

    return Card(
      color: AppColors.surface,
      elevation: 0,
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    "$count of 30 juz'",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                ),
                Text(
                  '$percent%',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              color: AppColors.primary,
              backgroundColor: AppColors.border,
            ),
          ],
        ),
      ),
    );
  }
}
