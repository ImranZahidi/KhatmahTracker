
import 'package:flutter/material.dart';

import '../models/khatmah_entry.dart';
import '../theme/app_colors.dart';

class JuzDetailsScreen extends StatelessWidget {
  const JuzDetailsScreen({
    super.key,
    required this.entry,
    required this.onEdit,
    required this.onDelete,
  });

  final KhatmahEntry entry;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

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
    return Scaffold(
      backgroundColor: AppColors.background,

      // APP BAR
      appBar: AppBar(
        title: Text('Juz ${entry.juz} Details'),
        backgroundColor: AppColors.background,
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),

          children: [

            // 1. JUZ HEADER
            Container(
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                children: [

                  Container(
                    width: 70,
                    height: 70,

                    decoration: BoxDecoration(
                      color: AppColors.onPrimary.withValues(
                        alpha: 0.15,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Center(
                      child: Text(
                        entry.juz.toString().padLeft(2, '0'),

                        style: TextStyle(
                          color: AppColors.onPrimary,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    'Juz ${entry.juz}',

                    style: TextStyle(
                      color: AppColors.onPrimary,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Quran Reading Record',

                    style: TextStyle(
                      color: AppColors.onPrimary.withValues(alpha: 0.7),
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // COMPLETED BADGE
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 9,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: const Text(
                      'Completed',

                      style: TextStyle(
                        color: AppColors.completed,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // 2. READING INFORMATION
            Text(
              'Reading Information',

              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 14),

            // SURAH RANGE
            _buildInformationCard(
              icon: Icons.menu_book_rounded,
              title: 'Surah Range',
              value: entry.surah,
            ),

            const SizedBox(height: 12),

            // COMPLETION DATE
            _buildInformationCard(
              icon: Icons.calendar_month_rounded,
              title: 'Completion Date',
              value: formatDate(entry.completedOn),
            ),

            const SizedBox(height: 12),

            // READING MODE
            _buildInformationCard(
              icon: Icons.auto_stories_rounded,
              title: 'Reading Mode',
              value: entry.mode,
            ),

            const SizedBox(height: 28),

            // 3. READING NOTES
            Text(
              'Reading Notes',

              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 14),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Icon(
                    Icons.edit_note_rounded,
                    color: AppColors.secondary,
                    size: 25,
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      entry.note.trim().isEmpty
                          ? 'No reading notes available.'
                          : entry.note,

                      style: TextStyle(
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.text,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            
            // 4. EDIT AND DELETE BUTTONS
            Row(
              children: [
                // EDIT BUTTON
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onEdit,
                    icon: const Icon(
                      Icons.edit_rounded,
                    ),
                    label: const Text('Edit'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      side: BorderSide(
                        color: AppColors.primary,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // DELETE BUTTON
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onDelete,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                    ),
                    label: const Text('Delete'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // BACK BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(
                  Icons.arrow_back_rounded,
                ),
                label: const Text('Back to Juz List'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // REUSABLE INFORMATION CARD
  Widget _buildInformationCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),

      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.border,
        ),
      ),

      child: Row(
        children: [

          Container(
            width: 45,
            height: 45,

            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(
                alpha: 0.15,
              ),
              borderRadius: BorderRadius.circular(13),
            ),

            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  title,

                  style: TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  value,

                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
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
