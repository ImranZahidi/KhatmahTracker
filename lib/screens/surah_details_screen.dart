
import 'package:flutter/material.dart';

import '../models/khatmah_entry.dart';
import '../theme/app_colors.dart';

class SurahDetailsScreen extends StatelessWidget {
  final KhatmahEntry surah;

  // These callbacks will be connected to the Edit
  // and Delete functionality later.
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const SurahDetailsScreen({
    super.key,
    required this.surah,
    this.onEdit,
    this.onDelete,
  });

  // Determine status colour
  Color get statusColor {
    switch (surah.status) {
      case 'Completed':
        return AppColors.completed;
      case 'In Progress':
        return AppColors.inProgress;
      default:
        return AppColors.notStarted;
    }
  }

  // Format completion date
  String formatDate(DateTime? date) {
    if (date == null) {
      return 'Not completed yet';
    }

    const months = [
      'January', 'February', 'March',
      'April', 'May', 'June',
      'July', 'August', 'September',
      'October', 'November', 'December'
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  // Show temporary messages
  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Confirm before deleting
  Future<void> confirmDelete(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Reading Record?'),
          content: Text(
            'Are you sure you want to delete '
            '${surah.surahName} from your reading records?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
    if (!context.mounted) return;

    if (result == true) {
      if (onDelete != null) {
        onDelete!();
      } else {
        showMessage(
          context,
          'Delete function will be connected later.',
        );
      }
    }
  }

  // Edit button action
  void handleEdit(BuildContext context) {
    if (onEdit != null) {
      onEdit!();
    } else {
      showMessage(
        context,
        'Edit screen will be connected later.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: const Text('Surah Details'),
        backgroundColor: AppColors.background,
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [

            // SURAH HEADER CARD
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),

              child: Column(
                children: [

                  // Surah number
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Center(
                      child: Text(
                        surah.surahNumber
                            .toString()
                            .padLeft(3, '0'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Surah name
                  Text(
                    surah.surahName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Quran Reading Record',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Status badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 9,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: Text(
                      surah.status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // READING INFORMATION
            Text(
              'Reading Information',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 14),

            // Completion date
            _buildInformationCard(
              icon: Icons.calendar_month_rounded,
              title: 'Completion Date',
              value: formatDate(surah.completionDate),
            ),

            const SizedBox(height: 12),

            // Reading status
            _buildInformationCard(
              icon: Icons.menu_book_rounded,
              title: 'Reading Status',
              value: surah.status,
              valueColor: statusColor,
            ),

            const SizedBox(height: 28),

            // NOTES SECTION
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
                      surah.notes.trim().isEmpty
                          ? 'No reading notes available.'
                          : surah.notes,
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

            // COMPLETED JUZ
            Text(
              'Completed Juz',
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

              child: surah.completedJuzNumbers.isEmpty
                  ? Text(
                      'No Juz marked as completed.',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 13,
                      ),
                    )
                  : Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: surah.completedJuzNumbers
                          .map(
                            (juz) => Chip(
                              label: Text('Juz $juz'),
                              backgroundColor:
                                  AppColors.secondary.withValues(alpha: 0.15),
                              labelStyle: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                              side: BorderSide.none,
                            ),
                          )
                          .toList(),
                    ),
            ),

            const SizedBox(height: 32),

            // EDIT AND DELETE BUTTONS
            Row(
              children: [

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => confirmDelete(context),

                    icon: const Icon(
                      Icons.delete_outline_rounded,
                    ),

                    label: const Text('Delete'),

                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(
                        color: Colors.red,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => handleEdit(context),

                    icon: const Icon(
                      Icons.edit_rounded,
                    ),

                    label: const Text('Edit'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Reusable information card
  Widget _buildInformationCard({
    required IconData icon,
    required String title,
    required String value,
    Color? valueColor,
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
              color: AppColors.secondary.withValues(alpha: 0.15),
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
                    color: valueColor ?? AppColors.text,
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
