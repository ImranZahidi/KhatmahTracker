
import 'package:flutter/material.dart';

import '../models/khatmah_entry.dart';
import '../theme/app_colors.dart';

class AddEditScreen extends StatefulWidget {
  const AddEditScreen({
    super.key,
    this.existingEntry,
    this.existingEntries = const [],
  });

  // Record being edited (null when adding)
  final KhatmahEntry? existingEntry;

  // Existing records used for duplicate validation
  final List<KhatmahEntry> existingEntries;

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _juzController;
  late final TextEditingController _surahController;
  late final TextEditingController _notesController;

  DateTime? _completionDate;

  String? _selectedMode;

  bool get _isEditing => widget.existingEntry != null;

  static const List<String> _readingModes = [
    'Tilawah',
    'Hifz',
  ];

  @override
  void initState() {
    super.initState();

    final existing = widget.existingEntry;

    // Load existing values when editing
    _juzController = TextEditingController(
      text: existing?.juz.toString() ?? '',
    );

    _surahController = TextEditingController(
      text: existing?.surah ?? '',
    );

    _notesController = TextEditingController(
      text: existing?.note ?? '',
    );

    _completionDate = existing == null
        ? null
        : DateTime.tryParse(existing.completedOn);

    final existingMode = existing?.mode;

    _selectedMode = _readingModes.contains(existingMode)
        ? existingMode
        : 'Tilawah';
  }

  @override
  void dispose() {
    _juzController.dispose();
    _surahController.dispose();
    _notesController.dispose();

    super.dispose();
  }

  // DATE PICKER
  Future<void> _pickDate() async {

    final now = DateTime.now();

    final today = DateTime(
      now.year,
      now.month,
      now.day,
    );

    final currentDate = _completionDate;

    final initialDate = currentDate != null &&
            !currentDate.isAfter(today)
        ? currentDate
        : today;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: today,
    );

    if (!mounted) return;

    if (picked != null) {
      setState(() {
        _completionDate = picked;
      });
    }
  }

  // FORMAT DATE FOR DISPLAY
  String _formatDate(DateTime? date) {

    if (date == null) {
      return 'Select completion date';
    }

    final day = date.day.toString().padLeft(2, '0');

    final month = date.month.toString().padLeft(2, '0');

    return '$day / $month / ${date.year}';
  }

  // FORMAT DATE FOR STORAGE
  String _toStorageDate(DateTime date) {

    final year = date.year.toString().padLeft(4, '0');

    final month = date.month.toString().padLeft(2, '0');

    final day = date.day.toString().padLeft(2, '0');

    return '$year-$month-$day';
  }

  // SHOW VALIDATION MESSAGE
  void _showError(String message) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // SAVE RECORD
  void _handleSave() {

    // Check all form validators
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Completion date is compulsory
    if (_completionDate == null) {
      _showError('Please select a completion date.');
      return;
    }

    final juzNumber = int.tryParse(
      _juzController.text.trim(),
    );

    if (juzNumber == null) {
      _showError('Please enter a valid Juz number.');
      return;
    }

    // Create the Juz record
    final entry = KhatmahEntry(
      id: _isEditing
          ? widget.existingEntry!.id
          : DateTime.now().microsecondsSinceEpoch.toString(),

      type: KhatmahEntryType.juz,

      juz: juzNumber,

      surah: _surahController.text.trim(),

      completedOn: _toStorageDate(_completionDate!),

      mode: _selectedMode!,

      note: _notesController.text.trim(),
    );

    // Return the record to ListScreen
    Navigator.pop(context, entry);
  }

  // CARD DESIGN
  BoxDecoration _cardDecoration() {

    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(
        color: AppColors.border,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          _isEditing
              ? 'Edit Juz Record'
              : 'Add Juz Record',
        ),
      ),

      body: SafeArea(
        child: Form(
          key: _formKey,

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [

              // 1. JUZ NUMBER
              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      'Juz Number',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextFormField(
                      controller: _juzController,

                      keyboardType: TextInputType.number,

                      decoration: const InputDecoration(
                        hintText: 'Enter Juz number (1–30)',
                        prefixIcon: Icon(
                          Icons.bookmark_outline_rounded,
                        ),
                      ),

                      validator: (value) {

                        // Validation Rule 1:
                        // Juz must be a valid number
                        final juz = int.tryParse(
                          value?.trim() ?? '',
                        );

                        if (juz == null) {
                          return 'Please enter a valid Juz number.';
                        }

                        if (juz < 1 || juz > 30) {
                          return 'Juz number must be between 1 and 30.';
                        }

                        // Validation Rule 2:
                        // No duplicate Juz records
                        final duplicate = widget.existingEntries.any(
                          (entry) =>
                              entry.isJuzRecord &&
                              entry.juz == juz &&
                              entry.id != widget.existingEntry?.id,
                        );

                        if (duplicate) {
                          return 'Juz $juz has already been recorded.';
                        }

                        return null;
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 2. SURAH RANGE
              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      'Surah Range',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextFormField(
                      controller: _surahController,

                      maxLines: 2,

                      decoration: const InputDecoration(
                        hintText:
                            'e.g. Al-Fatihah → Al-Baqarah 1–141',
                        prefixIcon: Icon(
                          Icons.menu_book_rounded,
                        ),
                        alignLabelWithHint: true,
                      ),

                      validator: (value) {

                        if (value == null ||
                            value.trim().isEmpty) {
                          return 'Please enter the Surah range.';
                        }

                        return null;
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 3. COMPLETION DATE
              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      'Completion Date',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 10),

                    InkWell(
                      onTap: _pickDate,

                      borderRadius: BorderRadius.circular(12),

                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.border,
                          ),
                        ),

                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,

                          children: [

                            Text(
                              _formatDate(_completionDate),

                              style: TextStyle(
                                fontSize: 14,
                                color: _completionDate == null
                                    ? AppColors.muted
                                    : AppColors.text,
                              ),
                            ),

                            Icon(
                              Icons.calendar_month_rounded,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 4. READING MODE
              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      'Reading Mode',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      initialValue: _selectedMode,

                      decoration: const InputDecoration(
                        hintText: 'Select reading mode',
                        prefixIcon: Icon(
                          Icons.auto_stories_rounded,
                        ),
                      ),

                      items: _readingModes.map((mode) {

                        return DropdownMenuItem<String>(
                          value: mode,
                          child: Text(mode),
                        );

                      }).toList(),

                      onChanged: (value) {
                        setState(() {
                          _selectedMode = value;
                        });
                      },

                      validator: (value) {
                        if (value == null) {
                          return 'Please select a reading mode.';
                        }

                        return null;
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 5. NOTES
              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Text(
                      'Notes (Optional)',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextFormField(
                      controller: _notesController,

                      maxLines: 3,

                      decoration: const InputDecoration(
                        hintText: 'Add reading notes...',
                        prefixIcon: Icon(
                          Icons.edit_note_rounded,
                        ),
                        alignLabelWithHint: true,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 6. SAVE BUTTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton.icon(

                  onPressed: _handleSave,

                  icon: const Icon(
                    Icons.save_rounded,
                  ),

                  label: Text(
                    _isEditing
                        ? 'Save Changes'
                        : 'Save Record',
                  ),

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
      ),
    );
  }
}
