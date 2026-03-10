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

class HomeScreen extends StatefulWidget {
  final Function(int)? onNavigationChange;

  const HomeScreen({super.key, this.onNavigationChange});

  @override 
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storageService = StorageService();
  final LanguageService _languageService = LanguageService();

  late final List<University> universities;
  late final List<Major> majors;

  @override
  void initState() {
    super.initState();
    universities = MockData.getUniversities();
    majors = MockData.getMajors();
  }

  void _navigateToTab(int tabIndex) {
    widget.onNavigationChange?.call(tabIndex);
  }

  void _navigateToMajorDetails(String majorId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MajorDetailsScreen(majorId: majorId),
      ),
    );
  }

  void _navigateToUniversityDetails(String universityId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UniversityDetailScreen(universityId: universityId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final featuredUniversities = universities.take(3).toList();
    final featuredMajors = majors.take(4).toList();

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Hero/Welcome Section
          _HeroSection(
            languageService: _languageService,
            onExploreMajors: () => _navigateToTab(1),
            onExploreUniversities: () => _navigateToTab(2),
          ),

          // Featured Trending Universities Section
          _FeaturedSection(
            title: _languageService.translate('trending_universities'),
            viewAllText: _languageService.translate('view_all_universities'),
            onViewAll: () => _navigateToTab(2),
            child: SizedBox(
              height: 280 + 20, // Card height + margin
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: featuredUniversities.length,
                itemBuilder: (context, index) {
                  final university = featuredUniversities[index];
                  final isFavorite = _storageService.isFavoriteUniversity(university.id);

                  return Container(
                    width: 350,
                    margin: const EdgeInsets.only(right: 12),
                    child: UniversityCard(
                      university: university,
                      isFavorite: isFavorite,
                      onTap: () => _navigateToUniversityDetails(university.id),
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
          ),

          // Featured Popular Majors Section
          _FeaturedSection(
            title: _languageService.translate('popular_majors'),
            viewAllText: _languageService.translate('view_all_majors'),
            onViewAll: () => _navigateToTab(1),
            child: SizedBox(
              height: 330 + 30,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: featuredMajors.length,
                itemBuilder: (context, index) {
                  final major = featuredMajors[index];
                  final isFavorite = _storageService.isFavoriteMajor(major.id);

                  final university = universities.firstWhere(
                    (u) => u.id == major.universityId,
                    orElse: () => universities.first,
                  );

                  return Container(
                    width: 350,
                    margin: const EdgeInsets.only(right: 12),
                    child: MajorCard(
                      major: major,
                      universityName: university.universityNameEn,
                      universityNameAr: university.universityNameAr,
                      isFavorite: isFavorite,
                      onTap: () => _navigateToMajorDetails(major.id),
                      onFavoritePressed: () {
                        setState(() {
                          if (isFavorite) {
                            _storageService.removeFavoriteMajor(major.id);
                          } else {
                            _storageService.addFavoriteMajor(major.id);
                          }
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          ),

          // Student Guidance Card
          _StudentGuidanceCard(
            languageService: _languageService,
            onExplore: () => _navigateToTab(1),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

/// Hero/Welcome Section at the top of the home screen
class _HeroSection extends StatelessWidget {
  final LanguageService languageService;
  final VoidCallback onExploreMajors;
  final VoidCallback onExploreUniversities;

  const _HeroSection({
    required this.languageService,
    required this.onExploreMajors,
    required this.onExploreUniversities,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade700,
            Colors.blue.shade500,
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App Logo/Branding
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'TK',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    languageService.isArabic ? 'تخصصي' : 'Takhassusi',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    languageService.isArabic ? 'Takhassusi' : 'تخصصي',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Welcome Title & Motto
          Text(
            languageService.translate('start_your_future'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),

          // Subtitle
          Text(
            languageService.translate('home_subtitle'),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 28),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onExploreMajors,
                  icon: const Icon(Icons.school),
                  label: Text(languageService.translate('explore_majors')),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onExploreUniversities,
                  icon: const Icon(Icons.apartment),
                  label: Text(languageService.translate('explore_universities')),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Featured Section Widget (Reusable for Universities and Majors)
class _FeaturedSection extends StatelessWidget {
  final String title;
  final String viewAllText;
  final VoidCallback onViewAll;
  final Widget child;

  const _FeaturedSection({
    required this.title,
    required this.viewAllText,
    required this.onViewAll,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                GestureDetector(
                  onTap: onViewAll,
                  child: Text(
                    viewAllText,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// Student Guidance Card for students unsure where to start
class _StudentGuidanceCard extends StatelessWidget {
  final LanguageService languageService;
  final VoidCallback onExplore;

  const _StudentGuidanceCard({
    required this.languageService,
    required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.blue.shade200,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.lightbulb,
                  color: Colors.blue.shade700,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageService.translate('not_sure_where_to_start'),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      languageService.translate('guidance_subtitle'),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onExplore,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(languageService.translate('explore_now')),
            ),
          ),
        ],
      ),
    );
  }
}
