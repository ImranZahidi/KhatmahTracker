
import 'package:flutter/material.dart';

import '../models/khatmah_entry.dart';
import '../theme/app_colors.dart';

class JuzCard extends StatelessWidget {
  const JuzCard({
    super.key,
    required this.entry,
  });

  final KhatmahEntry entry;

  // Format the completion date
  String formatDate(String dateString) {
    final date = DateTime.tryParse(dateString);

    if (date == null) {
      return 'Date not available';
    }

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: AppColors.border,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // JUZ NUMBER AND COMPLETION STATUS
            Row(
              children: [

                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(
                      alpha: 0.15,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: Center(
                    child: Text(
                      entry.juz.toString().padLeft(2, '0'),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // JUZ TITLE AND DATE
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        'Juz ${entry.juz}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        'Completed on ${formatDate(entry.completedOn)}',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),

                // E8 STATUS BADGE
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.completed.withValues(
                      alpha: 0.12,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: const Text(
                    'Completed',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.completed,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // SURAH RANGE
            Text(
              'SURAH RANGE',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: AppColors.muted,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              entry.surah,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 12),

            // READING MODE AND NOTES
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [

                _buildInfoChip(
                  icon: Icons.menu_book_rounded,
                  label: entry.mode,
                ),

                if (entry.note.trim().isNotEmpty)
                  _buildInfoChip(
                    icon: Icons.edit_note_rounded,
                    label: entry.note,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Reusable information chip
  Widget _buildInfoChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(
          alpha: 0.12,
        ),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          Icon(
            icon,
            size: 14,
            color: AppColors.primary,
          ),

          const SizedBox(width: 5),

          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
