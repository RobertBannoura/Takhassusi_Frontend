import 'package:flutter/material.dart';
import '../models/major.dart';
import '../data/mock/mock_data.dart';
import '../services/language_service.dart';

class MajorCard extends StatelessWidget {
  final Major major;
  final VoidCallback onTap;
  final String? universityName;
  final String? universityNameAr;
  final bool isFavorite;
  final VoidCallback? onFavoritePressed;
  final int? matchedCategoriesCount;
  final int? selectedCategoriesCount;

  const MajorCard({
    super.key,
    required this.major,
    required this.onTap,
    this.universityName,
    this.universityNameAr,
    this.isFavorite = false,
    this.onFavoritePressed,
    this.matchedCategoriesCount,
    this.selectedCategoriesCount,
  });

  @override
  Widget build(BuildContext context) {
    final languageService = LanguageService();
    final isArabic = languageService.isArabic;
    final firstCutoff = major.cutoffs.isNotEmpty ? major.cutoffs.first : null;
    final hasTopMatch =
        matchedCategoriesCount != null && selectedCategoriesCount != null &&
        selectedCategoriesCount! > 0 &&
        matchedCategoriesCount! == selectedCategoriesCount;

    // Get university for logo
    final university = MockData.getUniversityById(major.universityId);

    return Card(
      elevation: 6,
      shadowColor: Colors.blue.withValues(alpha: 0.25),
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white,
                Colors.blue.shade50,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // University Logo + Major Name Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // University Logo
                  if (university != null)
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade100, Colors.cyan.shade100],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.blue.shade200,
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          university.logoPath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.blue.shade400,
                                  Colors.cyan.shade400
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.school,
                                size: 35,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade100, Colors.cyan.shade100],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.blue.shade200,
                          width: 2,
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.school,
                          size: 35,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isArabic ? major.majorNameAr : major.majorNameEn,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 17,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.apartment_rounded,
                                size: 15,
                                color: Colors.blueGrey.shade600),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                isArabic
                                    ? (universityNameAr ??
                                        major.facultyNameAr)
                                    : (universityName ?? major.facultyNameEn),
                                style: TextStyle(
                                  color: Colors.blueGrey.shade700,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (onFavoritePressed != null)
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.blueGrey,
                          size: 24,
                        ),
                        onPressed: onFavoritePressed,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              // Badges
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: Colors.blue.shade300),
                    ),
                    child: Text(
                      _localizedDegreeType(major.degreeType, isArabic),
                      style: TextStyle(
                        color: Colors.blue.shade900,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: Colors.teal.shade200),
                    ),
                    child: Text(
                      _localizedStudyLanguage(major.languageOfStudy, isArabic),
                      style: TextStyle(
                        color: Colors.teal.shade800,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (hasTopMatch)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade100,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: Colors.amber.shade300),
                      ),
                      child: Text(
                        isArabic ? 'أفضل تطابق' : 'Top match',
                        style: TextStyle(
                          color: Colors.brown.shade800,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                ],
              ),
              if ((isArabic
                  ? major.categoriesAr
                  : major.categoriesEn)
                  .isNotEmpty) ...[
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 7,
                  children: (isArabic
                      ? major.categoriesAr
                      : major.categoriesEn)
                      .take(4)
                      .map((category) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade50,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: Colors.purple.shade200),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: Colors.purple.shade800,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
              const SizedBox(height: 16),
              // Description
              Text(
                isArabic
                    ? major.majorDescriptionAr
                    : major.majorDescriptionEn,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.grey.shade800,
                  height: 1.45,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              // Bottom info cards
              Row(
                children: [
                  Expanded(
                    child: _MiniInfo(
                      icon: Icons.schedule,
                      label: isArabic ? 'المدة' : 'Duration',
                      text: major.durationYears != null
                          ? '${major.durationYears} ${isArabic ? 'سنة' : 'years'}'
                          : '-',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MiniInfo(
                      icon: Icons.menu_book,
                      label: isArabic ? 'الساعات' : 'Credits',
                      text: major.totalHourCredits != null
                          ? '${major.totalHourCredits}'
                          : '-',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _MiniInfo(
                      icon: Icons.payments_outlined,
                      label: isArabic ? 'لكل ساعة' : 'Per Hr',
                      text: firstCutoff?.regularCreditHourPrice != null
                          ? '${firstCutoff!.regularCreditHourPrice} ${firstCutoff.currency}'
                          : '-',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _localizedDegreeType(String value, bool isArabic) {
  switch (value.toLowerCase()) {
    case 'bachelor':
      return isArabic ? 'بكالوريوس' : 'Bachelor';
    case 'master':
      return isArabic ? 'ماجستير' : 'Master';
    case 'phd':
      return isArabic ? 'دكتوراه' : 'PhD';
    case 'diploma':
      return isArabic ? 'دبلوم' : 'Diploma';
    default:
      return value;
  }
}

String _localizedStudyLanguage(String value, bool isArabic) {
  switch (value.toLowerCase()) {
    case 'english':
      return isArabic ? 'إنجليزي' : 'English';
    case 'arabic':
      return isArabic ? 'عربي' : 'Arabic';
    case 'both':
      return isArabic ? 'كلاهما' : 'Both';
    default:
      return value;
  }
}

class _MiniInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String text;

  const _MiniInfo({
    required this.icon,
    required this.label,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: Colors.blueGrey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: Colors.blue.shade700),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.blueGrey.shade700,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 13,
              color: Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }
}