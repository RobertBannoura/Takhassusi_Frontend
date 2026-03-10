import 'package:flutter/material.dart';

import '../data/mock/mock_data.dart';
import '../models/major.dart';
import '../models/university.dart';
import '../services/language_service.dart';
import '../services/storage_service.dart';
import '../widgets/major_card.dart';
import '../widgets/university_card.dart';
import 'major_details_screen.dart';
import 'university_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final StorageService _storageService = StorageService();
  final LanguageService _languageService = LanguageService();
  late List<Major> _favoriteMajors;
  late List<University> _favoriteUniversities;
  late final Map<String, University> _universitiesById;

  @override
  void initState() {
    super.initState();
    _favoriteMajors = [];
    _favoriteUniversities = [];
    _universitiesById = {
      for (final university in MockData.getUniversities()) university.id: university,
    };
    _loadFavorites();
  }

  void _loadFavorites() {
    final favMajors = _storageService.getFavoriteMajors();
    final favUnis = _storageService.getFavoriteUniversities();

    final allMajors = MockData.getMajors();
    final allUnis = MockData.getUniversities();

    setState(() {
      _favoriteMajors = allMajors.where((major) => favMajors.contains(major.id)).toList();
      _favoriteUniversities = allUnis.where((uni) => favUnis.contains(uni.id)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = _languageService.isArabic;
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            indicatorColor: Colors.blue.shade700,
            labelColor: Colors.blue.shade700,
            unselectedLabelColor: Colors.grey.shade600,
            tabs: [
              Tab(
                icon: const Icon(Icons.school),
                text: isArabic ? 'التخصصات (${_favoriteMajors.length})' : 'Majors (${_favoriteMajors.length})',
              ),
              Tab(
                icon: const Icon(Icons.apartment),
                text: isArabic ? 'الجامعات (${_favoriteUniversities.length})' : 'Universities (${_favoriteUniversities.length})',
              ),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildFavoriteMajorsList(),
                _buildFavoriteUniversitiesList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteMajorsList() {
    final isArabic = _languageService.isArabic;
    if (_favoriteMajors.isEmpty) {
      return Center(child: Text(isArabic ? 'لا توجد تخصصات مفضلة بعد' : 'No favorite majors yet'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _favoriteMajors.length,
      itemBuilder: (context, index) {
        final major = _favoriteMajors[index];
        final university = _universitiesById[major.universityId];
        final isFavorite = _storageService.isFavoriteMajor(major.id);

        return MajorCard(
          major: major,
          universityName: university?.universityNameEn ?? 'Unknown University',
          universityNameAr: university?.universityNameAr ?? 'جامعة غير معروفة',
          isFavorite: isFavorite,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MajorDetailsScreen(majorId: major.id),
              ),
            ).then((_) => _loadFavorites());
          },
          onFavoritePressed: () {
            _storageService.removeFavoriteMajor(major.id);
            _loadFavorites();
          },
        );
      },
    );
  }

  Widget _buildFavoriteUniversitiesList() {
    final isArabic = _languageService.isArabic;
    if (_favoriteUniversities.isEmpty) {
      return Center(child: Text(isArabic ? 'لا توجد جامعات مفضلة بعد' : 'No favorite universities yet'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _favoriteUniversities.length,
      itemBuilder: (context, index) {
        final university = _favoriteUniversities[index];
        final isFavorite = _storageService.isFavoriteUniversity(university.id);

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: UniversityCard(
            university: university,
            isFavorite: isFavorite,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => UniversityDetailScreen(universityId: university.id),
                ),
              ).then((_) => _loadFavorites());
            },
            onFavoritePressed: () {
              _storageService.removeFavoriteUniversity(university.id);
              _loadFavorites();
            },
          ),
        );
      },
    );
  }
}
