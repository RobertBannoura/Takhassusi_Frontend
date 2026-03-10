import 'package:flutter/material.dart';
import '../models/major.dart';
import '../models/major_cutoff.dart';
import '../models/university.dart';
import '../services/language_service.dart';
import '../services/storage_service.dart';
import '../widgets/context_aware_chat.dart';
import '../data/mock/mock_data.dart';

class MajorDetailsScreen extends StatefulWidget {
  final String majorId;

  const MajorDetailsScreen({
    super.key,
    required this.majorId,
  });

  @override
  State<MajorDetailsScreen> createState() => _MajorDetailsScreenState();
}

class _MajorDetailsScreenState extends State<MajorDetailsScreen> {
  late StorageService _storageService;
  final LanguageService _languageService = LanguageService();

  @override
  void initState() {
    super.initState();
    _storageService = StorageService();
  }

  void _toggleFavorite(String majorId) {
    setState(() {
      if (_storageService.isFavoriteMajor(majorId)) {
        _storageService.removeFavoriteMajor(majorId);
      } else {
        _storageService.addFavoriteMajor(majorId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = _languageService.isArabic;
    final major = MockData.getMajorById(widget.majorId) ??
        Major(
          id: widget.majorId,
          universityId: '',
          facultyNameEn: 'Unknown Faculty',
          facultyNameAr: 'كلية غير معروفة',
          majorNameEn: 'Unknown Major',
          majorNameAr: 'تخصص غير معروف',
          degreeType: 'Unknown',
          durationYears: null,
          languageOfStudy: 'Unknown',
          totalHourCredits: null,
          studyPlanLink: '',
          majorDescriptionEn: 'No description available.',
          majorDescriptionAr: 'لا يوجد وصف متاح.',
          careerOpportunitiesEn: '',
          careerOpportunitiesAr: '',
          createdAt: '',
          cutoffs: const [],
        );

    final University? university = MockData.getUniversityById(major.universityId);
    final isFavorite = _storageService.isFavoriteMajor(major.id);
    final MajorCutoff? firstCutoff =
        major.cutoffs.isNotEmpty ? major.cutoffs.first : null;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'TK',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(isArabic ? 'تفاصيل التخصص' : 'Major Details'),
            ),
          ],
        ),
        elevation: 0,
        actions: [
          IconButton(
            icon: Text(
              isArabic ? 'EN' : 'ع',
              style: TextStyle(
                color: Colors.purple.shade700,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            onPressed: () {
              setState(() {
                _languageService.toggleLanguage();
              });
            },
          ),
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: () => _toggleFavorite(major.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? major.majorNameAr : major.majorNameEn,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const SizedBox(height: 10),
                  Text(
                    isArabic ? major.facultyNameAr : major.facultyNameEn,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Key info cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _InfoCard(
                    icon: Icons.schedule,
                    label: isArabic ? 'المدة' : 'Duration',
                    value: major.durationYears != null
                        ? (isArabic ? '${major.durationYears} سنة' : '${major.durationYears} years')
                        : '-',
                    color: Colors.blue,
                  ),
                  const SizedBox(width: 12),
                  _InfoCard(
                    icon: Icons.timer,
                    label: isArabic ? 'الساعات' : 'Credits',
                    value: major.totalHourCredits != null
                        ? '${major.totalHourCredits}'
                        : '-',
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 12),
                  _InfoCard(
                    icon: Icons.attach_money,
                    label: isArabic ? 'تكلفة العادي/ساعة' : 'Reg. Cost/hr',
                    value: firstCutoff?.regularCreditHourPrice != null
                        ? '${firstCutoff!.regularCreditHourPrice!.toStringAsFixed(2)} ${firstCutoff.currency}'
                        : '-',
                    color: Colors.green,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Basic major info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _TagChip(
                    icon: Icons.school,
                    text: _localizedDegreeType(major.degreeType, isArabic),
                    color: Colors.indigo,
                  ),
                  _TagChip(
                    icon: Icons.language,
                    text: _localizedStudyLanguage(major.languageOfStudy, isArabic),
                    color: Colors.teal,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'عن هذا التخصص' : 'About This Major',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isArabic ? major.majorDescriptionAr : major.majorDescriptionEn,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Study plan link
            if (major.studyPlanLink.trim().isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.purple[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.purple[100]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.link, color: Colors.purple[700]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          major.studyPlanLink,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.purple[900],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],

            // University section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'الجامعة' : 'University',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue[200]!),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.school,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isArabic
                                    ? (university?.universityNameAr ?? 'جامعة غير معروفة')
                                    : (university?.universityNameEn ?? 'Unknown University'),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                university != null
                                    ? (isArabic
                                        ? '${university.cityAr} • ${_localizedUniversityType(university.universityType, true)}'
                                        : '${university.cityEn} • ${_localizedUniversityType(university.universityType, false)}')
                                    : '-',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Cutoffs section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'القبول والرسوم' : 'Admission & Tuition',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (major.cutoffs.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(isArabic ? 'لا تتوفر معلومات حدود القبول.' : 'No cutoff information available.'),
                    )
                  else
                    ...major.cutoffs.map(
                      (cutoff) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.green[100]!),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isArabic ? cutoff.tawjihiStreamAr : cutoff.tawjihiStreamEn,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _InfoLine(
                                label: isArabic ? 'حد القبول العادي' : 'Regular cutoff',
                                value: cutoff.cutoffAverage?.toString() ?? '-',
                              ),
                              _InfoLine(
                                label: isArabic ? 'سعر الساعة (عادي)' : 'Regular credit hour price',
                                value: cutoff.regularCreditHourPrice != null
                                    ? '${cutoff.regularCreditHourPrice} ${cutoff.currency}'
                                    : '-',
                              ),
                              _InfoLine(
                                label: isArabic ? 'حد القبول الموازي' : 'Parallel cutoff',
                                value: cutoff.parallelAdmissionCutoff?.toString() ?? '-',
                              ),
                              _InfoLine(
                                label: isArabic ? 'سعر الساعة (موازي)' : 'Parallel credit hour price',
                                value: cutoff.parallelCreditHourPrice != null
                                    ? '${cutoff.parallelCreditHourPrice} ${cutoff.currency}'
                                    : '-',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Career opportunities
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'الفرص المهنية' : 'Career Opportunities',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if ((isArabic ? major.careerOpportunitiesAr : major.careerOpportunitiesEn).trim().isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange[100]!),
                      ),
                      child: Text(
                        isArabic ? major.careerOpportunitiesAr : major.careerOpportunitiesEn,
                        style: const TextStyle(fontSize: 14, height: 1.6),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // CTA
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Application feature coming soon.'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  icon: const Icon(Icons.send),
                  label: Text(isArabic ? 'قدّم الآن' : 'Apply Now'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.blue,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Ask AI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AskAISection(
                title: isArabic ? 'أسئلة؟' : 'Questions?',
                description: isArabic ? 'هل لديك أسئلة حول هذا التخصص؟' : 'Have questions about this major?',
                contextName: isArabic ? major.majorNameAr : major.majorNameEn,
                contextType: 'major',
                onAskTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(isArabic ? 'جاري فتح المساعد الذكي...' : 'Opening AI Assistant...'),
                      backgroundColor: Colors.purple.shade700,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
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

String _localizedUniversityType(String value, bool isArabic) {
  switch (value.toLowerCase()) {
    case 'public':
      return isArabic ? 'حكومية' : 'Public';
    case 'private':
      return isArabic ? 'خاصة' : 'Private';
    default:
      return value;
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final String label;
  final String value;

  const _InfoLine({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 13,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _TagChip({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18, color: color),
      label: Text(text),
      backgroundColor: color.withValues(alpha: 0.08),
      side: BorderSide(color: color.withValues(alpha: 0.2)),
    );
  }
}