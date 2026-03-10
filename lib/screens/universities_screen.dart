import 'package:flutter/material.dart';

import '../data/mock/mock_data.dart';
import '../models/university.dart';
import '../screens/university_detail_screen.dart';
import '../services/language_service.dart';
import '../services/storage_service.dart';
import '../widgets/university_card.dart';

class UniversitiesScreen extends StatefulWidget {
  const UniversitiesScreen({super.key});

  @override
  State<UniversitiesScreen> createState() => _UniversitiesScreenState();
}

class _UniversitiesScreenState extends State<UniversitiesScreen> {
  final StorageService _storageService = StorageService();
  final LanguageService _languageService = LanguageService();
  final TextEditingController _searchController = TextEditingController();

  late final List<University> _allUniversities;
  late List<University> _filteredUniversities;
  String _sortBy = 'name';
  String? _selectedCity;
  String? _selectedType;

  @override
  void initState() {
    super.initState();
    _allUniversities = MockData.getUniversities();
    _filteredUniversities = List<University>.from(_allUniversities);
    _searchController.addListener(_filterUniversities);
  }

  void _filterUniversities() {
    final query = _searchController.text.trim().toLowerCase();

    setState(() {
      _filteredUniversities = _allUniversities.where((uni) {
        final matchesSearch = query.isEmpty ||
            uni.universityNameEn.toLowerCase().contains(query) ||
            uni.universityNameAr.toLowerCase().contains(query) ||
            uni.cityEn.toLowerCase().contains(query) ||
            uni.cityAr.toLowerCase().contains(query);

        final matchesCity =
            _selectedCity == null || _selectedCity!.isEmpty || uni.cityEn == _selectedCity;
        final matchesType =
            _selectedType == null || _selectedType!.isEmpty || uni.universityType == _selectedType;

        return matchesSearch && matchesCity && matchesType;
      }).toList();
      _sortUniversities();
    });
  }

  void _sortUniversities() {
    _filteredUniversities.sort((a, b) {
      switch (_sortBy) {
        case 'city':
          return a.cityEn.compareTo(b.cityEn);
        case 'founded':
          return (b.foundedYear ?? 0).compareTo(a.foundedYear ?? 0);
        case 'name':
        default:
          return a.universityNameEn.compareTo(b.universityNameEn);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = _languageService.isArabic;
    return Column(
      children: [
        // Fixed filters at top
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: isArabic
                      ? 'ابحث عن جامعة بالاسم أو المدينة...'
                      : 'Search universities by name or city...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.filter_list, color: Colors.blue.shade700),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButton<String?>(
                      value: _selectedCity,
                      isExpanded: true,
                      hint: Text(isArabic ? 'اختر مدينة' : 'Select City'),
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(isArabic ? 'جميع المدن' : 'All Cities'),
                        ),
                        ...MockData.getCities().map((city) {
                          return DropdownMenuItem(
                            value: city,
                            child: Text(city),
                          );
                        }),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedCity = value;
                          _filterUniversities();
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.business, color: Colors.blue.shade700),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButton<String?>(
                      value: _selectedType,
                      isExpanded: true,
                      hint: Text(isArabic ? 'اختر نوع الجامعة' : 'Select Type'),
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(isArabic ? 'جميع الأنواع' : 'All Types'),
                        ),
                        ...MockData.getUniversityTypes().map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(_localizedType(type, isArabic)),
                          );
                        }),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedType = value;
                          _filterUniversities();
                        });
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.sort, color: Colors.blue.shade700),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButton<String>(
                      value: _sortBy,
                      isExpanded: true,
                      items: [
                        DropdownMenuItem(
                            value: 'name',
                            child: Text(isArabic ? 'ترتيب حسب الاسم' : 'Sort by Name')),
                        DropdownMenuItem(
                            value: 'city',
                            child: Text(isArabic ? 'ترتيب حسب المدينة' : 'Sort by City')),
                        DropdownMenuItem(
                            value: 'founded',
                            child: Text(isArabic ? 'ترتيب حسب سنة التأسيس' : 'Sort by Founded Year')),
                      ],
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          _sortBy = value;
                          _sortUniversities();
                        });
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Scrollable content
        Expanded(
          child: _filteredUniversities.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.apartment_outlined, size: 64, color: Colors.grey.shade300),
                      const SizedBox(height: 16),
                      Text(
                        isArabic ? 'لم يتم العثور على جامعات' : 'No universities found',
                        style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  itemCount: _filteredUniversities.length,
                  itemBuilder: (context, index) {
                    final university = _filteredUniversities[index];
                    final isFavorite = _storageService.isFavoriteUniversity(university.id);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: UniversityCard(
                        university: university,
                        isFavorite: isFavorite,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => UniversityDetailScreen(universityId: university.id),
                            ),
                          );
                        },
                        onFavoritePressed: () {
                          setState(() {
                            if (isFavorite) {
                              _storageService.removeFavoriteUniversity(university.id);
                            } else {
                              _storageService.addFavoriteUniversity(university.id);
                            }
                          });
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

String _localizedType(String type, bool isArabic) {
  switch (type.toLowerCase()) {
    case 'public':
      return isArabic ? 'حكومية' : 'Public';
    case 'private':
      return isArabic ? 'خاصة' : 'Private';
    case 'government':
      return isArabic ? 'حكومية' : 'Government';
    case 'community':
      return isArabic ? 'مجتمع' : 'Community';
    case 'technical':
      return isArabic ? 'تقنية' : 'Technical';
    default:
      return type;
  }
}
