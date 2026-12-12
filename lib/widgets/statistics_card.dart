
import 'package:flutter/material.dart';

import '../models/khatmah_entry.dart';
import '../theme/app_colors.dart';

class StatisticsCard extends StatelessWidget {
  const StatisticsCard({
    super.key,
    required this.entries,
  });

  final List<KhatmahEntry> entries;

  @override
  Widget build(BuildContext context) {

    // Only count valid Juz records
    final juzEntries = entries.where(
      (entry) =>
          entry.isJuzRecord &&
          entry.juz >= 1 &&
          entry.juz <= 30,
    ).toList();

    // Count unique completed Juz
    final completed = juzEntries
        .map((entry) => entry.juz)
        .toSet();

    // Count unique Tilawah records
    final tilawah = juzEntries
        .where(
          (entry) =>
              entry.mode.toLowerCase() == 'tilawah',
        )
        .map((entry) => entry.juz)
        .toSet()
        .length;

    // Count unique Hifz records
    final hifz = juzEntries
        .where(
          (entry) =>
              entry.mode.toLowerCase() == 'hifz',
        )
        .map((entry) => entry.juz)
        .toSet()
        .length;

    final completedCount = completed.length;

    final remaining = 30 - completedCount;

    return Card(
      color: AppColors.surface,
      elevation: 0,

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

            Text(
              'Reading Statistics',

              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [

                Expanded(
                  child: _buildStat(
                    'Completed Juz',
                    completedCount.toString(),
                    Icons.check_circle_outline,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _buildStat(
                    'Remaining Juz',
                    remaining.toString(),
                    Icons.bookmark_outline,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [

                Expanded(
                  child: _buildStat(
                    'Tilawah',
                    tilawah.toString(),
                    Icons.menu_book_rounded,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _buildStat(
                    'Hifz',
                    hifz.toString(),
                    Icons.auto_stories_rounded,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Reusable statistic item
  Widget _buildStat(
    String label,
    String value,
    IconData icon,
  ) {

    return Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Icon(
            icon,
            color: AppColors.primary,
            size: 22,
          ),

          const SizedBox(height: 10),

          Text(
            value,

            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            label,

            style: TextStyle(
              fontSize: 11,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
