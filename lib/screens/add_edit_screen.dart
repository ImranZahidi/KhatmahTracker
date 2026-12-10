import 'package:flutter/material.dart';
import '../models/khatmah_entry.dart';
import '../theme/app_colors.dart';

class AddEditScreen extends StatefulWidget {
  final KhatmahEntry? existingEntry;

  const AddEditScreen({
    super.key,
    this.existingEntry,
  });

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();
  late final FixedExtentScrollController _juzScrollController;

  static const List<String> _allSurahs = [
    'Al-Fatihah', 'Al-Baqarah', 'Ali Imran', 'An-Nisa', 'Al-Maidah', 'Al-Anam',
    'Al-Araf', 'Al-Anfal', 'At-Tawbah', 'Yunus', 'Hud', 'Yusuf', 'Ar-Rad',
    'Ibrahim', 'Al-Hijr', 'An-Nahl', 'Al-Isra', 'Al-Kahf', 'Maryam', 'Ta-Ha',
    'Al-Anbiya', 'Al-Hajj', 'Al-Muminun', 'An-Nur', 'Al-Furqan', 'Ash-Shuara',
    'An-Naml', 'Al-Qasas', 'Al-Ankabut', 'Ar-Rum', 'Luqman', 'As-Sajdah',
    'Al-Ahzab', 'Saba', 'Fatir', 'Ya-Sin', 'As-Saffat', 'Sad', 'Az-Zumar',
    'Ghafir', 'Fussilat', 'Ash-Shura', 'Az-Zukhruf', 'Ad-Dukhan', 'Al-Jathiyah',
    'Al-Ahqaf', 'Muhammad', 'Al-Fath', 'Al-Hujurat', 'Qaf', 'Adh-Dhariyat',
    'At-Tur', 'An-Najm', 'Al-Qamar', 'Ar-Rahman', 'Al-Waqiah', 'Al-Hadid',
    'Al-Mujadila', 'Al-Hashr', 'Al-Mumtahanah', 'As-Saff', 'Al-Jumuah',
    'Al-Munafiqun', 'At-Taghabun', 'At-Talaq', 'At-Tahrim', 'Al-Mulk',
    'Al-Qalam', 'Al-Haqqah', 'Al-Maarij', 'Nuh', 'Al-Jinn', 'Al-Muzzammil',
    'Al-Muddaththir', 'Al-Qiyamah', 'Al-Insan', 'Al-Mursalat', 'An-Naba',
    'An-Naziat', 'Abasa', 'At-Takwir', 'Al-Infitar', 'Al-Mutaffifin',
    'Al-Inshiqaq', 'Al-Buruj', 'At-Tariq', 'Al-Ala', 'Al-Ghashiyah', 'Al-Fajr',
    'Al-Balad', 'Ash-Shams', 'Al-Layl', 'Ad-Duhaa', 'Ash-Sharh', 'At-Tin',
    'Al-Alaq', 'Al-Qadr', 'Al-Bayyinah', 'Az-Zalzalah', 'Al-Adiyat',
    'Al-Qariah', 'At-Takathur', 'Al-Asr', 'Al-Humazah', 'Al-Fil', 'Quraysh',
    'Al-Maun', 'Al-Kawthar', 'Al-Kafirun', 'An-Nasr', 'Al-Masad', 'Al-Ikhlas',
    'Al-Falaq', 'An-Nas',
  ];

  static const List<String> _statuses = [
    'Not Started',
    'In Progress',
    'Completed',
  ];

  int? _selectedSurahNumber;
  String _selectedStatus = 'Not Started';
  DateTime? _completionDate;
  int _selectedJuz = 0;

  bool get _isEditing => widget.existingEntry != null;

  @override
  void initState() {
    super.initState();
    final entry = widget.existingEntry;
    if (entry != null) {
      _selectedSurahNumber = entry.surahNumber;
      _selectedStatus = entry.status;
      _completionDate = entry.completionDate;
      _notesController.text = entry.notes;
      _selectedJuz = entry.completedJuzNumbers.isNotEmpty
          ? entry.completedJuzNumbers.first
          : 0;
    }
    _juzScrollController = FixedExtentScrollController(initialItem: _selectedJuz);
  }

  @override
  void dispose() {
    _notesController.dispose();
    _juzScrollController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _completionDate ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      setState(() => _completionDate = picked);
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'DD / MM / YYYY';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day / $month / ${date.year}';
  }

  void _showValidationError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleSave() {
    if (!_formKey.currentState!.validate()) return;

    // Rule 1: Mandatory Surah selection
    if (_selectedSurahNumber == null) {
      _showValidationError('Please select a Surah before saving.');
      return;
    }

    // Rule 2: Completion date required when Completed & no future dates
    if (_selectedStatus == 'Completed' && _completionDate == null) {
      _showValidationError('Please select a completion date for a Completed Surah.');
      return;
    }
    if (_completionDate != null) {
      final today = DateTime.now();
      final endOfToday = DateTime(today.year, today.month, today.day, 23, 59, 59);
      if (_completionDate!.isAfter(endOfToday)) {
        _showValidationError('Completion date cannot be in the future.');
        return;
      }
    }

    // Rule 3: Cannot mark a Juz' completed while status is Not Started
    if (_selectedStatus == 'Not Started' && _selectedJuz > 0) {
      _showValidationError(
        'Change status to In Progress or Completed before selecting a Juz\'.',
      );
      return;
    }

    final entry = KhatmahEntry(
      id: _isEditing
          ? widget.existingEntry!.id
          : DateTime.now().millisecondsSinceEpoch.toString(),
      surahName: _allSurahs[_selectedSurahNumber! - 1],
      surahNumber: _selectedSurahNumber!,
      status: _selectedStatus,
      completionDate: _completionDate,
      notes: _notesController.text.trim(),
      completedJuzNumbers: _selectedJuz > 0 ? [_selectedJuz] : [],
    );

    Navigator.pop(context, entry);
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppColors.border),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Inherits AppTheme.lightTheme AppBar & Scaffold styling to match ListScreen & SurahDetailsScreen
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Record' : 'Add / Edit Record'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // 1. SURAH NAME CARD
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: _cardDecoration(),
                child: Row(
                  children: [
                    const Text(
                      'Surah Name:',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        value: _selectedSurahNumber,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          hintText: 'Select Surah',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.zero,
                        ),
                        items: List.generate(_allSurahs.length, (index) {
                          final number = index + 1;
                          return DropdownMenuItem<int>(
                            value: number,
                            child: Text(
                              '$number. ${_allSurahs[index]}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }),
                        onChanged: (value) {
                          setState(() => _selectedSurahNumber = value);
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Reading Status',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: _statuses.map((status) {
                        return FilterChip(
                          label: Text(status),
                          selected: _selectedStatus == status,
                          onSelected: (_) {
                            setState(() => _selectedStatus = status);
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 3. COMPLETED JUZU' SCROLL PICKER
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: _cardDecoration(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Completed Juzu':",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.text,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Scroll to select (0 - 30)',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      width: 96,
                      height: 76,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            height: 30,
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          ListWheelScrollView.useDelegate(
                            controller: _juzScrollController,
                            itemExtent: 30,
                            perspective: 0.004,
                            diameterRatio: 1.4,
                            physics: const FixedExtentScrollPhysics(),
                            onSelectedItemChanged: (index) {
                              setState(() => _selectedJuz = index);
                            },
                            childDelegate: ListWheelChildBuilderDelegate(
                              childCount: 31,
                              builder: (context, index) {
                                final isSelected = _selectedJuz == index;
                                return Center(
                                  child: Text(
                                    index == 0
                                        ? '-'
                                        : index.toString().padLeft(2, '0'),
                                    style: TextStyle(
                                      fontSize: isSelected ? 18 : 14,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.muted,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // 4. COMPLETION DATE CARD
              Container(
                padding: const EdgeInsets.all(16),
                decoration: _cardDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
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
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            const Icon(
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

              // 5. NOTES INPUT (Inherits InputDecorationTheme from AppTheme)
              const Text(
                'Notes',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Add reading notes...',
                ),
              ),

              const SizedBox(height: 24),

              // 6. SAVE BUTTON (Matches SurahDetailsScreen Edit button style)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleSave,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Save Record',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}