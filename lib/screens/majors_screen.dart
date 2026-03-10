import 'package:flutter/material.dart';

import '../data/mock/mock_data.dart';
import '../models/major.dart';
import '../models/university.dart';
import '../services/language_service.dart';
import '../services/storage_service.dart';
import '../widgets/major_card.dart';
import 'major_details_screen.dart';

class MajorsScreen extends StatefulWidget {
  final String? universityId;

  const MajorsScreen({
    super.key,
    this.universityId,
  });

  @override
  State<MajorsScreen> createState() => _MajorsScreenState();
}

class _MajorsScreenState extends State<MajorsScreen> {
  final StorageService _storageService = StorageService();
  final LanguageService _languageService = LanguageService();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _averageController = TextEditingController();

  late final List<Major> _allMajors;
  late final Map<String, University> _universitiesById;
  late List<Major> _filteredMajors;

  final String _sortBy = 'match';

  // Multi-select filters
  final Set<String> _selectedUniversities = <String>{};
  final Set<String> _selectedCities = <String>{};
  final Set<String> _selectedLanguages = <String>{};
  final Set<String> _selectedProgramTypes = <String>{};
  final Set<String> _selectedTawjihiStreams = <String>{};
  final Set<String> _selectedCategories = <String>{};

  static const Map<String, String> _fixedCategoryArByEn = {
    'Engineering': 'الهندسة',
    'Medical & Health': 'الطب والعلوم الصحية',
    'Information Technology': 'تكنولوجيا المعلومات',
    'Business & Economics': 'الأعمال والاقتصاد',
    'Arts & Humanities': 'الآداب والعلوم الإنسانية',
    'Education': 'التربية',
    'Science': 'العلوم',
    'Law & Political Science': 'القانون والعلوم السياسية',
    'Media & Communication': 'الإعلام والاتصال',
    'Sports & Physical Education': 'الرياضة والتربية الرياضية',
  };

  static const List<(String, String)> _categoryOptions = [
    ('Engineering', 'الهندسة'),
    ('Medical & Health', 'الطب والعلوم الصحية'),
    ('Information Technology', 'تكنولوجيا المعلومات'),
    ('Business & Economics', 'الأعمال والاقتصاد'),
    ('Arts & Humanities', 'الآداب والعلوم الإنسانية'),
    ('Education', 'التربية'),
    ('Science', 'العلوم'),
    ('Law & Political Science', 'القانون والعلوم السياسية'),
    ('Media & Communication', 'الإعلام والاتصال'),
    ('Sports & Physical Education', 'الرياضة والتربية الرياضية'),
  ];

  static const List<(String, String)> _tawjihiStreamOptions = [
    ('Literary', 'الأدبي'),
    ('Scientific', 'العلمي'),
    ('Information Technology', 'تكنلوجيا المعلومات'),
    ('Entrepreneurship and Business', 'الريادة والأعمال'),
    ('Agricultural', 'الزراعي'),
    ('Industrial', 'الصناعي'),
    ('Hotel & Home Economics', 'الفندقي والأقتصاد المنزلي'),
     ('Sharia', 'الشرعي'),
    ];

  // Single-select filters
  String _filterDegree = 'all';
  String _admissionMode = 'all';

  @override
  void initState() {
    super.initState();
    _allMajors = MockData.getMajors();
    _universitiesById = {
      for (final university in MockData.getUniversities()) university.id: university,
    };
    _filteredMajors = List<Major>.from(_allMajors);
    _searchController.addListener(_applyFilters);
    _averageController.addListener(_applyFilters);

    if (widget.universityId != null) {
      _selectedUniversities.add(widget.universityId!);
    }

    _applyFilters();
  }

  void _applyFilters() {
    _normalizeMultiSelectFilters();

    final query = _searchController.text.trim().toLowerCase();
    final userAverage = _parseAverage(_averageController.text);

    setState(() {
      _filteredMajors = _allMajors.where((major) {
        final university = _universitiesById[major.universityId];
        final categorySet = major.categoriesEn.map((e) => e.toLowerCase()).toSet();

        final matchesSearch = query.isEmpty ||
            major.majorNameEn.toLowerCase().contains(query) ||
            major.majorNameAr.toLowerCase().contains(query) ||
            major.facultyNameEn.toLowerCase().contains(query) ||
            major.facultyNameAr.toLowerCase().contains(query) ||
            major.categoriesEn.any((c) => c.toLowerCase().contains(query)) ||
            (university?.universityNameEn.toLowerCase().contains(query) ?? false) ||
            (university?.universityNameAr.toLowerCase().contains(query) ?? false);

        // University filter (multi-select)
        final matchesUniversity = _selectedUniversities.isEmpty ||
            _selectedUniversities.contains(major.universityId);

        // City filter (multi-select)
        final matchesCity =
            _selectedCities.isEmpty || (university != null && _selectedCities.contains(university.cityEn));

        // Language filter (multi-select)
        final matchesLanguage =
            _selectedLanguages.isEmpty || _selectedLanguages.contains(major.languageOfStudy);

        // Program type filter (multi-select)
        final matchesProgramType =
            _selectedProgramTypes.isEmpty || _selectedProgramTypes.contains(major.programOptionType);

        // Degree filter (single-select)
        final matchesDegree = _filterDegree == 'all' || major.degreeType == _filterDegree;

        // Categories filter (multi-select)
        final selectedLower = _selectedCategories.map((e) => e.toLowerCase()).toSet();
        final matchedCategoriesCount = selectedLower
            .where((selectedCategory) => categorySet.contains(selectedCategory))
            .length;
        final matchesCategories = _selectedCategories.isEmpty || matchedCategoriesCount > 0;

        // Tawjihi stream filter (multi-select)
        final matchesTawjihiStream = _selectedTawjihiStreams.isEmpty ||
            major.cutoffs.any((cutoff) => _selectedTawjihiStreams.contains(cutoff.tawjihiStreamEn));

        // Admission filter (single-select)
        final regularEligible = major.cutoffs.any(
          (cutoff) =>
              cutoff.cutoffAverage != null && userAverage != null && userAverage >= cutoff.cutoffAverage!,
        );

        final parallelEligible = major.cutoffs.any(
          (cutoff) =>
              cutoff.parallelAdmissionCutoff != null &&
              userAverage != null &&
              userAverage >= cutoff.parallelAdmissionCutoff!,
        );

        final hasRegular = major.cutoffs.any((cutoff) => cutoff.cutoffAverage != null);
        final hasParallel = major.cutoffs.any((cutoff) => cutoff.parallelAdmissionCutoff != null);

        final matchesAdmissionMode = userAverage == null
            ? switch (_admissionMode) {
                'regular' => hasRegular,
                'parallel' => hasParallel,
                _ => true,
              }
            : switch (_admissionMode) {
                'regular' => regularEligible,
                'parallel' => parallelEligible,
                _ => regularEligible || parallelEligible,
              };

        return matchesSearch &&
            matchesUniversity &&
            matchesCity &&
            matchesLanguage &&
            matchesProgramType &&
            matchesDegree &&
            matchesCategories &&
            matchesTawjihiStream &&
            matchesAdmissionMode;
      }).toList();

      _sortMajors(userAverage: userAverage, query: query);
    });
  }

  void _sortMajors({double? userAverage, String query = ''}) {
    _filteredMajors.sort((a, b) {
      switch (_sortBy) {
        case 'match':
          final scoreB = _calculateMatchScore(
            b,
            userAverage: userAverage,
            query: query,
          );
          final scoreA = _calculateMatchScore(
            a,
            userAverage: userAverage,
            query: query,
          );

          if (scoreB != scoreA) {
            return scoreB.compareTo(scoreA);
          }

          return a.majorNameEn.compareTo(b.majorNameEn);
        case 'university':
          final uniA = _universitiesById[a.universityId]?.universityNameEn ?? '';
          final uniB = _universitiesById[b.universityId]?.universityNameEn ?? '';
          return uniA.compareTo(uniB);
        case 'faculty':
          return a.facultyNameEn.compareTo(b.facultyNameEn);
        case 'name':
        default:
          return a.majorNameEn.compareTo(b.majorNameEn);
      }
    });
  }

  int _calculateMatchScore(
    Major major, {
    required double? userAverage,
    required String query,
  }) {
    var score = 0;
    final university = _universitiesById[major.universityId];

    if (query.isNotEmpty) {
      if (major.majorNameEn.toLowerCase().contains(query) ||
          major.majorNameAr.toLowerCase().contains(query)) {
        score += 3;
      }

      if (major.facultyNameEn.toLowerCase().contains(query) ||
          major.facultyNameAr.toLowerCase().contains(query)) {
        score += 2;
      }

      if ((university?.universityNameEn.toLowerCase().contains(query) ?? false) ||
          (university?.universityNameAr.toLowerCase().contains(query) ?? false)) {
        score += 2;
      }
    }

    final selectedLower = _selectedCategories.map((e) => e.toLowerCase()).toSet();
    final majorCategorySet = major.categoriesEn.map((e) => e.toLowerCase()).toSet();
    final matchedCategories = selectedLower
        .where((category) => majorCategorySet.contains(category))
        .length;
    score += matchedCategories * 5;

    if (userAverage != null) {
      final canRegular = major.cutoffs.any(
        (cutoff) =>
            cutoff.cutoffAverage != null && userAverage >= cutoff.cutoffAverage!,
      );
      final canParallel = major.cutoffs.any(
        (cutoff) =>
            cutoff.parallelAdmissionCutoff != null &&
            userAverage >= cutoff.parallelAdmissionCutoff!,
      );

      if (canRegular) score += 4;
      if (canParallel) score += 2;

      if (_admissionMode == 'regular' && canRegular) score += 3;
      if (_admissionMode == 'parallel' && canParallel) score += 3;
    }

    return score;
  }

  int _matchedCategoriesForMajor(Major major) {
    if (_selectedCategories.isEmpty) return 0;
    final selectedLower = _selectedCategories.map((e) => e.toLowerCase()).toSet();
    final majorCategorySet = major.categoriesEn.map((e) => e.toLowerCase()).toSet();
    return selectedLower
        .where((category) => majorCategorySet.contains(category))
        .length;
  }

  double? _parseAverage(String input) {
    final normalized = input.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;
    return double.tryParse(normalized);
  }

  // Helper methods to get unique filter values
  List<String> _getUniqueCities() {
    final cities = _universitiesById.values.map((u) => u.cityEn).toSet().toList();
    cities.sort();
    return cities;
  }

  List<String> _getUniqueLanguages() {
    return _allMajors.map((m) => m.languageOfStudy).toSet().toList()..sort();
  }

  List<String> _getUniqueProgramTypes() {
    return _allMajors.map((m) => m.programOptionType).toSet().toList()..sort();
  }

  bool _isAllSelected(Set<String> selected, List<String> allOptions) {
    if (selected.isEmpty) return true;
    return allOptions.isNotEmpty && selected.length == allOptions.length;
  }

  void _normalizeIfAllSelected(Set<String> selected, List<String> allOptions) {
    if (selected.isNotEmpty && allOptions.isNotEmpty && selected.length == allOptions.length) {
      selected.clear();
    }
  }

  void _normalizeMultiSelectFilters() {
    _normalizeIfAllSelected(_selectedUniversities, _universitiesById.keys.toList());
    _normalizeIfAllSelected(_selectedCities, _getUniqueCities());
    _normalizeIfAllSelected(_selectedLanguages, _getUniqueLanguages());
    _normalizeIfAllSelected(_selectedProgramTypes, _getUniqueProgramTypes());
    _normalizeIfAllSelected(_selectedCategories, _categoryOptions.map((c) => c.$1).toList());
    _normalizeIfAllSelected(_selectedTawjihiStreams, _tawjihiStreamOptions.map((s) => s.$1).toList());
  }

  /// Returns "Label: V1, V2 +N" or "Label: V1, V2" for a summary chip.
  String _summaryChipLabel(String label, List<String> values) {
    final sorted = [...values]..sort();
    if (sorted.length <= 2) return '$label: ${sorted.join(', ')}';
    return '$label: ${sorted.take(2).join(', ')} +${sorted.length - 2}';
  }

  /// Returns an active-styled button style when [isActive] is true.
  ButtonStyle _filterButtonStyle(bool isActive, Color color) {
    if (!isActive) {
      return OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 10));
    }
    return OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 10),
      side: BorderSide(color: color, width: 1.5),
      backgroundColor: color.withValues(alpha: 0.08),
      foregroundColor: color,
    );
  }

  bool _hasActiveFilters() {
    return _selectedUniversities.isNotEmpty ||
        _selectedCities.isNotEmpty ||
        _selectedLanguages.isNotEmpty ||
        _selectedProgramTypes.isNotEmpty ||
        _selectedCategories.isNotEmpty ||
        _selectedTawjihiStreams.isNotEmpty ||
        _filterDegree != 'all' ||
        _admissionMode != 'all';
  }

  @override
  void dispose() {
    _searchController.dispose();
    _averageController.dispose();
    super.dispose();
  }

  Widget _buildStickyHeader(bool isArabic) {
    final enteredAvg = _averageController.text.trim();
    final hasAvg = enteredAvg.isNotEmpty;
    final hasChips = _hasActiveFilters() || hasAvg;

    if (!hasChips) return const SizedBox.shrink();

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.20,
      ),
      child: Container(
        width: double.infinity,
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 6, 8, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isArabic ? 'الفلاتر النشطة' : 'Active Filters',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => setState(() {
                      _selectedUniversities.clear();
                      _selectedCities.clear();
                      _selectedLanguages.clear();
                      _selectedProgramTypes.clear();
                      _selectedCategories.clear();
                      _selectedTawjihiStreams.clear();
                      _filterDegree = 'all';
                      _admissionMode = 'all';
                      _averageController.clear();
                      _applyFilters();
                    }),
                    icon: const Icon(Icons.clear_all, size: 16),
                    label: Text(isArabic ? 'مسح الكل' : 'Clear All'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.red.shade600,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    if (hasAvg)
                      Chip(
                        label: Text(
                          isArabic ? 'المعدل: $enteredAvg' : 'Avg: $enteredAvg',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.blue.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _averageController.clear();
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.percent_rounded, size: 16, color: Colors.blue.shade700),
                        backgroundColor: Colors.blue.shade50,
                        side: BorderSide(color: Colors.blue.shade200),
                        deleteIconColor: Colors.blue.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_selectedUniversities.isNotEmpty)
                      Chip(
                        label: Text(
                          _summaryChipLabel(
                            isArabic ? 'الجامعات' : 'Universities',
                            _selectedUniversities
                                .map((uniId) => isArabic
                                    ? (_universitiesById[uniId]?.universityNameAr ?? '')
                                    : (_universitiesById[uniId]?.universityNameEn ?? ''))
                                .where((n) => n.isNotEmpty)
                                .toList(),
                          ),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.indigo.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _selectedUniversities.clear();
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.apartment, size: 16, color: Colors.indigo.shade600),
                        backgroundColor: Colors.indigo.shade50,
                        side: BorderSide(color: Colors.indigo.shade200),
                        deleteIconColor: Colors.indigo.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_selectedCities.isNotEmpty)
                      Chip(
                        label: Text(
                          _summaryChipLabel(
                            isArabic ? 'المدن' : 'Cities',
                            _selectedCities.toList(),
                          ),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.orange.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _selectedCities.clear();
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.location_on, size: 16, color: Colors.orange.shade600),
                        backgroundColor: Colors.orange.shade50,
                        side: BorderSide(color: Colors.orange.shade200),
                        deleteIconColor: Colors.orange.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_selectedLanguages.isNotEmpty)
                      Chip(
                        label: Text(
                          _summaryChipLabel(
                            isArabic ? 'اللغات' : 'Languages',
                            _selectedLanguages.map((lang) => _localizeLanguage(lang, isArabic)).toList(),
                          ),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.teal.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _selectedLanguages.clear();
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.language, size: 16, color: Colors.teal.shade600),
                        backgroundColor: Colors.teal.shade50,
                        side: BorderSide(color: Colors.teal.shade200),
                        deleteIconColor: Colors.teal.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_selectedProgramTypes.isNotEmpty)
                      Chip(
                        label: Text(
                          _summaryChipLabel(
                            isArabic ? 'الأنواع' : 'Types',
                            _selectedProgramTypes
                                .map((pt) => _localizeProgramType(pt, isArabic))
                                .toList(),
                          ),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.deepPurple.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _selectedProgramTypes.clear();
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.assignment, size: 16, color: Colors.deepPurple.shade600),
                        backgroundColor: Colors.deepPurple.shade50,
                        side: BorderSide(color: Colors.deepPurple.shade200),
                        deleteIconColor: Colors.deepPurple.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_selectedCategories.isNotEmpty)
                      Chip(
                        label: Text(
                          _summaryChipLabel(
                            isArabic ? 'التخصصات' : 'Categories',
                            _selectedCategories
                                .map((c) => isArabic ? (_fixedCategoryArByEn[c] ?? c) : c)
                                .toList(),
                          ),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.purple.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _selectedCategories.clear();
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.category, size: 16, color: Colors.purple.shade600),
                        backgroundColor: Colors.purple.shade50,
                        side: BorderSide(color: Colors.purple.shade200),
                        deleteIconColor: Colors.purple.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_filterDegree != 'all')
                      Chip(
                        label: Text(
                          _localizedDegree(_filterDegree, isArabic),
                          style: TextStyle(fontSize: 12, color: Colors.green.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _filterDegree = 'all';
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.school, size: 16, color: Colors.green.shade600),
                        backgroundColor: Colors.green.shade50,
                        side: BorderSide(color: Colors.green.shade200),
                        deleteIconColor: Colors.green.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_selectedTawjihiStreams.isNotEmpty)
                      Chip(
                        label: Text(
                          _summaryChipLabel(
                            isArabic ? 'تيارات التوجيهي' : 'Streams',
                            _selectedTawjihiStreams
                                .map((s) => _localizeTawjihiStream(s, isArabic))
                                .toList(),
                          ),
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.amber.shade900),
                        ),
                        onDeleted: () => setState(() {
                          _selectedTawjihiStreams.clear();
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.stream, size: 16, color: Colors.amber.shade700),
                        backgroundColor: Colors.amber.shade50,
                        side: BorderSide(color: Colors.amber.shade300),
                        deleteIconColor: Colors.amber.shade600,
                        visualDensity: VisualDensity.compact,
                      ),
                    if (_admissionMode != 'all')
                      Chip(
                        label: Text(
                          _getAdmissionLabel(isArabic),
                          style: TextStyle(fontSize: 12, color: Colors.red.shade800),
                        ),
                        onDeleted: () => setState(() {
                          _admissionMode = 'all';
                          _applyFilters();
                        }),
                        avatar: Icon(Icons.how_to_reg, size: 16, color: Colors.red.shade600),
                        backgroundColor: Colors.red.shade50,
                        side: BorderSide(color: Colors.red.shade200),
                        deleteIconColor: Colors.red.shade400,
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = _languageService.isArabic;

    return Column(
      children: [
        // STICKY: active filter chips + entered grade (only when something is selected/entered)
        _buildStickyHeader(isArabic),

        // SCROLLABLE: search, average input, filter buttons, and majors list
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search input
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: isArabic
                          ? 'ابحث عن تخصصات أو كليات أو جامعات...'
                          : 'Search majors, faculties, universities...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Average input
                  TextField(
                    controller: _averageController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      hintText: isArabic
                          ? 'أدخل معدل التوجيهي (مثال: 85 أو 92.5)'
                          : 'Enter Tawjihi average (e.g. 85 or 92.5)',
                      prefixIcon: const Icon(Icons.percent_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Filter buttons (scroll away with everything else)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showUniversityFilter,
                          icon: const Icon(Icons.apartment, size: 16),
                          label: Text(isArabic ? 'الجامعة' : 'University', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_selectedUniversities.isNotEmpty, Colors.indigo),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showCityFilter,
                          icon: const Icon(Icons.location_on, size: 16),
                          label: Text(isArabic ? 'المدينة' : 'City', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_selectedCities.isNotEmpty, Colors.orange),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showLanguageFilter,
                          icon: const Icon(Icons.language, size: 16),
                          label: Text(isArabic ? 'اللغة' : 'Language', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_selectedLanguages.isNotEmpty, Colors.teal),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showProgramTypeFilter,
                          icon: const Icon(Icons.assignment, size: 16),
                          label: Text(isArabic ? 'النوع' : 'Type', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_selectedProgramTypes.isNotEmpty, Colors.deepPurple),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showCategoryFilter,
                          icon: const Icon(Icons.category, size: 16),
                          label: Text(isArabic ? 'التخصصات' : 'Categories', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_selectedCategories.isNotEmpty, Colors.purple),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showDegreeFilter,
                          icon: const Icon(Icons.school, size: 16),
                          label: Text(isArabic ? 'الدرجة' : 'Degree', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_filterDegree != 'all', Colors.green),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showTawjihiStreamFilter,
                          icon: const Icon(Icons.stream, size: 16),
                          label: Text(isArabic ? 'التوجيهي' : 'Stream', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_selectedTawjihiStreams.isNotEmpty, Colors.amber),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _showAdmissionFilter,
                          icon: const Icon(Icons.how_to_reg, size: 16),
                          label: Text(isArabic ? 'القبول' : 'Admission', overflow: TextOverflow.ellipsis),
                          style: _filterButtonStyle(_admissionMode != 'all', Colors.red),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Results count
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isArabic
                            ? '${_filteredMajors.length} نتيجة'
                            : '${_filteredMajors.length} result${_filteredMajors.length == 1 ? '' : 's'}',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (_selectedCategories.isNotEmpty)
                        Text(
                          isArabic ? 'أفضل التطابقات تظهر أولاً' : 'Top matches shown first',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Majors list
                  if (_filteredMajors.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Column(
                        children: [
                          Icon(Icons.school_outlined, size: 64, color: Colors.grey.shade300),
                          const SizedBox(height: 16),
                          Text(
                            isArabic ? 'لم يتم العثور على تخصصات' : 'No majors found',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _filteredMajors.length,
                      itemBuilder: (context, index) {
                        final major = _filteredMajors[index];
                        final university = _universitiesById[major.universityId];
                        final isFavorite = _storageService.isFavoriteMajor(major.id);
                        final matchedCategories = _matchedCategoriesForMajor(major);

                        return MajorCard(
                          major: major,
                          universityName: university?.universityNameEn ?? 'Unknown University',
                          universityNameAr: university?.universityNameAr ?? 'جامعة غير معروفة',
                          matchedCategoriesCount: matchedCategories,
                          selectedCategoriesCount: _selectedCategories.length,
                          isFavorite: isFavorite,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MajorDetailsScreen(majorId: major.id),
                              ),
                            );
                          },
                          onFavoritePressed: () {
                            setState(() {
                              if (isFavorite) {
                                _storageService.removeFavoriteMajor(major.id);
                              } else {
                                _storageService.addFavoriteMajor(major.id);
                              }
                            });
                          },
                        );
                      },
                    ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Modal filter methods
  void _showUniversityFilter() {
    final isArabic = _languageService.isArabic;

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'اختر الجامعة' : 'Select Universities',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CheckboxListTile(
                            title: Text(isArabic ? 'كل الجامعات' : 'All Universities'),
                            value: _isAllSelected(_selectedUniversities, _universitiesById.keys.toList()),
                            onChanged: (value) {
                              setState(() {
                                if (value ?? false) {
                                  _selectedUniversities.clear();
                                } else {
                                  _selectedUniversities.addAll(
                                    _universitiesById.keys,
                                  );
                                }
                              });
                            },
                          ),
                          ..._universitiesById.entries.map((entry) {
                            final uniId = entry.key;
                            final uni = entry.value;
                            final uniName = isArabic ? uni.universityNameAr : uni.universityNameEn;
                            return CheckboxListTile(
                              title: Text(uniName),
                              value: _selectedUniversities.contains(uniId),
                              onChanged: (value) {
                                setState(() {
                                  if (value ?? false) {
                                    _selectedUniversities.add(uniId);
                                  } else {
                                    _selectedUniversities.remove(uniId);
                                  }
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        this.setState(() {
                          _normalizeMultiSelectFilters();
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                      child: Text(isArabic ? 'تم' : 'Done'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showCityFilter() {
    final isArabic = _languageService.isArabic;
    final cities = _getUniqueCities();

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'اختر المدينة' : 'Select Cities',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CheckboxListTile(
                            title: Text(isArabic ? 'كل المدن' : 'All Cities'),
                            value: _isAllSelected(_selectedCities, cities),
                            onChanged: (value) {
                              setState(() {
                                if (value ?? false) {
                                  _selectedCities.clear();
                                } else {
                                  _selectedCities.addAll(cities);
                                }
                              });
                            },
                          ),
                          ...cities.map((city) {
                            return CheckboxListTile(
                              title: Text(city),
                              value: _selectedCities.contains(city),
                              onChanged: (value) {
                                setState(() {
                                  if (value ?? false) {
                                    _selectedCities.add(city);
                                  } else {
                                    _selectedCities.remove(city);
                                  }
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        this.setState(() {
                          _normalizeMultiSelectFilters();
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                      child: Text(isArabic ? 'تم' : 'Done'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showLanguageFilter() {
    final isArabic = _languageService.isArabic;
    final languages = _getUniqueLanguages();

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'اختر اللغة' : 'Select Languages',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CheckboxListTile(
                            title: Text(isArabic ? 'كل اللغات' : 'All Languages'),
                            value: _isAllSelected(_selectedLanguages, languages),
                            onChanged: (value) {
                              setState(() {
                                if (value ?? false) {
                                  _selectedLanguages.clear();
                                } else {
                                  _selectedLanguages.addAll(languages);
                                }
                              });
                            },
                          ),
                          ...languages.map((lang) {
                            return CheckboxListTile(
                              title: Text(_localizeLanguage(lang, isArabic)),
                              value: _selectedLanguages.contains(lang),
                              onChanged: (value) {
                                setState(() {
                                  if (value ?? false) {
                                    _selectedLanguages.add(lang);
                                  } else {
                                    _selectedLanguages.remove(lang);
                                  }
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        this.setState(() {
                          _normalizeMultiSelectFilters();
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                      child: Text(isArabic ? 'تم' : 'Done'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showProgramTypeFilter() {
    final isArabic = _languageService.isArabic;
    final programTypes = _getUniqueProgramTypes();

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'اختر نوع البرنامج' : 'Select Program Types',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CheckboxListTile(
                            title: Text(isArabic ? 'كل الأنواع' : 'All Types'),
                            value: _isAllSelected(_selectedProgramTypes, programTypes),
                            onChanged: (value) {
                              setState(() {
                                if (value ?? false) {
                                  _selectedProgramTypes.clear();
                                } else {
                                  _selectedProgramTypes.addAll(programTypes);
                                }
                              });
                            },
                          ),
                          ...programTypes.map((progType) {
                            return CheckboxListTile(
                              title: Text(_localizeProgramType(progType, isArabic)),
                              value: _selectedProgramTypes.contains(progType),
                              onChanged: (value) {
                                setState(() {
                                  if (value ?? false) {
                                    _selectedProgramTypes.add(progType);
                                  } else {
                                    _selectedProgramTypes.remove(progType);
                                  }
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        this.setState(() {
                          _normalizeMultiSelectFilters();
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                      child: Text(isArabic ? 'تم' : 'Done'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showCategoryFilter() {
    final isArabic = _languageService.isArabic;

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'اختر التخصصات' : 'Select Categories',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CheckboxListTile(
                            title: Text(isArabic ? 'كل التخصصات' : 'All Categories'),
                            value: _isAllSelected(
                              _selectedCategories,
                              _categoryOptions.map((c) => c.$1).toList(),
                            ),
                            onChanged: (value) {
                              setState(() {
                                if (value ?? false) {
                                  _selectedCategories.clear();
                                } else {
                                  _selectedCategories.addAll(_categoryOptions.map((c) => c.$1));
                                }
                              });
                            },
                          ),
                          ..._categoryOptions.map((category) {
                            return CheckboxListTile(
                              title: Text(isArabic ? category.$2 : category.$1),
                              value: _selectedCategories.contains(category.$1),
                              onChanged: (value) {
                                setState(() {
                                  if (value ?? false) {
                                    _selectedCategories.add(category.$1);
                                  } else {
                                    _selectedCategories.remove(category.$1);
                                  }
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        this.setState(() {
                          _normalizeMultiSelectFilters();
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                      child: Text(isArabic ? 'تم' : 'Done'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showDegreeFilter() {
    final isArabic = _languageService.isArabic;
    const degrees = [
      ('diploma', 'دبلوم', 'Diploma'),
      ('bachelor', 'بكالوريوس', 'Bachelor'),
      ('higher_diploma', 'دبلوم عالي', 'Higher Diploma'),
      ('master', 'ماجستير', 'Master'),
      ('phd', 'دكتوراه', 'PhD'),
      ('other', 'أخرى', 'Other'),
    ];

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isArabic ? 'اختر الدرجة' : 'Select Degree',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    RadioListTile<String>(
                      title: Text(isArabic ? 'كل الدرجات' : 'All Degrees'),
                      value: 'all',
                      groupValue: _filterDegree,
                      onChanged: (value) {
                        setState(() {
                          _filterDegree = 'all';
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                    ),
                    ...degrees.map((degree) {
                      return RadioListTile<String>(
                        title: Text(isArabic ? degree.$2 : degree.$3),
                        value: degree.$1,
                        groupValue: _filterDegree,
                        onChanged: (value) {
                          setState(() {
                            _filterDegree = value ?? 'all';
                            _applyFilters();
                          });
                          Navigator.pop(context);
                        },
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showTawjihiStreamFilter() {
    final isArabic = _languageService.isArabic;

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'اختر تيار التوجيهي' : 'Select Tawjihi Stream',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CheckboxListTile(
                            title: Text(isArabic ? 'كل التيارات' : 'All Streams'),
                            value: _isAllSelected(
                              _selectedTawjihiStreams,
                              _tawjihiStreamOptions.map((s) => s.$1).toList(),
                            ),
                            onChanged: (value) {
                              setState(() {
                                if (value ?? false) {
                                  _selectedTawjihiStreams.clear();
                                } else {
                                  _selectedTawjihiStreams.addAll(_tawjihiStreamOptions.map((s) => s.$1));
                                }
                              });
                            },
                          ),
                          ..._tawjihiStreamOptions.map((stream) {
                            return CheckboxListTile(
                              title: Text(isArabic ? stream.$2 : stream.$1),
                              value: _selectedTawjihiStreams.contains(stream.$1),
                              onChanged: (value) {
                                setState(() {
                                  if (value ?? false) {
                                    _selectedTawjihiStreams.add(stream.$1);
                                  } else {
                                    _selectedTawjihiStreams.remove(stream.$1);
                                  }
                                });
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        this.setState(() {
                          _normalizeMultiSelectFilters();
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                      child: Text(isArabic ? 'تم' : 'Done'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showAdmissionFilter() {
    final isArabic = _languageService.isArabic;

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isArabic ? 'نمط القبول' : 'Admission Mode',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    RadioListTile<String>(
                      title: Text(isArabic ? 'كل أنماط القبول' : 'All Admissions'),
                      value: 'all',
                      groupValue: _admissionMode,
                      onChanged: (value) {
                        setState(() {
                          _admissionMode = 'all';
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                    ),
                    RadioListTile<String>(
                      title: Text(isArabic ? 'القبول العادي' : 'Regular Admission'),
                      value: 'regular',
                      groupValue: _admissionMode,
                      onChanged: (value) {
                        setState(() {
                          _admissionMode = 'regular';
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                    ),
                    RadioListTile<String>(
                      title: Text(isArabic ? 'القبول الموازي (مدفوع)' : 'Paid Admission (Parallel)'),
                      value: 'parallel',
                      groupValue: _admissionMode,
                      onChanged: (value) {
                        setState(() {
                          _admissionMode = 'parallel';
                          _applyFilters();
                        });
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Localization helper methods
  String _localizeLanguage(String value, bool isArabic) {
    switch (value.toLowerCase()) {
      case 'arabic':
        return isArabic ? 'عربي' : 'Arabic';
      case 'english':
        return isArabic ? 'إنجليزي' : 'English';
      case 'both':
        return isArabic ? 'كلاهما' : 'Both';
      default:
        return isArabic ? 'أخرى' : 'Other';
    }
  }

  String _localizeProgramType(String value, bool isArabic) {
    switch (value.toLowerCase()) {
      case 'major':
        return isArabic ? 'تخصص رئيسي' : 'Major';
      case 'minor':
        return isArabic ? 'تخصص ثانوي' : 'Minor';
      case 'integrated_minor':
        return isArabic ? 'تخصص ثانوي متكامل' : 'Integrated Minor';
      default:
        return value;
    }
  }

  String _localizeTawjihiStream(String value, bool isArabic) {
    switch (value.toLowerCase()) {
      case 'scientific':
        return isArabic ? 'العلمي' : 'Scientific';
      case 'literary':
        return isArabic ? 'الأدبي' : 'Literary';
      case 'sharia':
        return isArabic ? 'الشرعي' : 'Sharia';
      case 'entrepreneurship and business':
      case 'entrepreneurship':
        return isArabic ? 'ريادة الأعمال والأعمال' : 'Entrepreneurship and Business';
      case 'agricultural':
        return isArabic ? 'الزراعي' : 'Agricultural';
      case 'industrial':
        return isArabic ? 'الصناعي' : 'Industrial';
      case 'hotel':
        return isArabic ? 'الفندقي والأقتصاد المنزلي' : 'Hotel & Home Economics';
      case 'information technology':
        return isArabic ? 'تكنلوجيا المعلومات' : 'Information Technology';
      default:
        return value;
    }
  }

  String _localizedDegree(String value, bool isArabic) {
    switch (value.toLowerCase()) {
      case 'bachelor':
        return isArabic ? 'بكالوريوس' : 'Bachelor';
      case 'master':
        return isArabic ? 'ماجستير' : 'Master';
      case 'phd':
        return isArabic ? 'دكتوراه' : 'PhD';
      case 'diploma':
        return isArabic ? 'دبلوم' : 'Diploma';
      case 'higher_diploma':
        return isArabic ? 'دبلوم عالي' : 'Higher Diploma';
      case 'other':
        return isArabic ? 'أخرى' : 'Other';
      default:
        return value;
    }
  }

  String _getAdmissionLabel(bool isArabic) {
    switch (_admissionMode) {
      case 'regular':
        return isArabic ? 'القبول العادي' : 'Regular';
      case 'parallel':
        return isArabic ? 'الموازي' : 'Parallel';
      default:
        return isArabic ? 'كل الأنماط' : 'All';
    }
  }
}
