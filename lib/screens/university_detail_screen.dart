import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/mock/mock_data.dart';
import 'majors_screen.dart';
import '../services/language_service.dart';
import '../services/storage_service.dart';
import '../widgets/context_aware_chat.dart';

class UniversityDetailScreen extends StatefulWidget {
  final String universityId;

  const UniversityDetailScreen({
    super.key,
    required this.universityId,
  });

  @override
  State<UniversityDetailScreen> createState() => _UniversityDetailScreenState();
}

class _UniversityDetailScreenState extends State<UniversityDetailScreen> {
  final _storageService = StorageService();
  final _languageService = LanguageService();

  Future<void> _openInGoogleMaps({
    required double latitude,
    required double longitude,
    required bool isArabic,
  }) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );

    try {
      final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isArabic
                  ? 'تعذر فتح خرائط Google حالياً.'
                  : 'Could not open Google Maps right now.',
            ),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isArabic
                ? 'حدث خطأ أثناء فتح الموقع على الخريطة.'
                : 'An error occurred while opening the location on map.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = _languageService.isArabic;
    final university = MockData.getUniversityById(widget.universityId);

    if (university == null) {
      return Scaffold(
        appBar: AppBar(title: Text(isArabic ? 'الجامعة غير موجودة' : 'University Not Found')),
        body: Center(child: Text(isArabic ? 'الجامعة غير موجودة' : 'University not found')),
      );
    }

    final universityMajors = MockData.getMajorsByUniversity(university.id);
    final languageSet = universityMajors
        .map((m) => _localizedStudyLanguage(m.languageOfStudy, isArabic))
        .toSet()
        .toList();

    final regularPrices = universityMajors
        .expand((m) => m.cutoffs)
        .map((c) => c.regularCreditHourPrice)
        .whereType<double>()
        .toList();
    final parallelPrices = universityMajors
        .expand((m) => m.cutoffs)
        .map((c) => c.parallelCreditHourPrice)
        .whereType<double>()
        .toList();
    final minRegular = regularPrices.isEmpty
        ? null
        : regularPrices.reduce((a, b) => a < b ? a : b);
    final minParallel = parallelPrices.isEmpty
        ? null
        : parallelPrices.reduce((a, b) => a < b ? a : b);

    final isFavorited = _storageService.isFavoriteUniversity(university.id);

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
              child: Text(isArabic ? university.universityNameAr : university.universityNameEn),
            ),
          ],
        ),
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
              isFavorited ? Icons.favorite : Icons.favorite_outline,
              color: isFavorited ? Colors.red : null,
            ),
            onPressed: () {
              setState(() {
                if (isFavorited) {
                  _storageService.removeFavoriteUniversity(university.id);
                } else {
                  _storageService.addFavoriteUniversity(university.id);
                }
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1) Identity section
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade700, Colors.blue.shade500],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.white,
                          child: ClipOval(
                            child: Image.asset(
                              university.logoPath,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(
                                Icons.school,
                                color: Colors.blue.shade700,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isArabic ? university.universityNameAr : university.universityNameEn,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                isArabic ? university.cityAr : university.cityEn,
                                style: const TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${_localizedUniversityType(university.universityType, isArabic)} • ${university.foundedYear ?? '-'}',
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 16,
                      runSpacing: 8,
                      children: [
                        Text(
                          isArabic
                              ? 'النوع: ${_localizedUniversityType(university.universityType, true)}'
                              : 'Type: ${_localizedUniversityType(university.universityType, false)}',
                          style: const TextStyle(color: Colors.white),
                        ),
                        if (university.studentCount != null)
                          Text(
                            isArabic
                                ? 'الطلبة: ${university.studentCount}'
                                : 'Students: ${university.studentCount}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        Text(
                          isArabic
                              ? 'التخصصات: ${universityMajors.length}'
                              : 'Majors: ${universityMajors.length}',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            if (isFavorited) {
                              _storageService.removeFavoriteUniversity(university.id);
                            } else {
                              _storageService.addFavoriteUniversity(university.id);
                            }
                          });
                        },
                        icon: Icon(
                          isFavorited ? Icons.favorite : Icons.favorite_outline,
                          size: 18,
                        ),
                        label: Text(isArabic ? 'المفضلة' : 'Favorite'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white70),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // 2) About
              Text(
                isArabic ? 'عن الجامعة' : 'About University',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                isArabic ? university.descriptionAr : university.descriptionEn,
                style: const TextStyle(height: 1.6),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  isArabic
                      ? 'بيئة أكاديمية متميزة مع تركيز على جودة التعليم والحياة الجامعية.'
                      : 'An academic environment focused on quality, emphasizing teaching excellence and student experience.',
                ),
              ),
              const SizedBox(height: 24),

              // 3) Quick facts
              Text(
                isArabic ? 'حقائق سريعة' : 'Quick Facts',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 2.4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _FactCard(label: isArabic ? 'المدينة' : 'City', value: isArabic ? university.cityAr : university.cityEn),
                  _FactCard(label: isArabic ? 'النوع' : 'Type', value: _localizedUniversityType(university.universityType, isArabic)),
                  _FactCard(label: isArabic ? 'سنة التأسيس' : 'Founded', value: university.foundedYear?.toString() ?? '-'),
                  _FactCard(label: isArabic ? 'عدد الطلبة' : 'Students', value: _formatNumber(university.studentCount)),
                  _FactCard(label: isArabic ? 'لغة الدراسة الشائعة' : 'Common Language', value: languageSet.isEmpty ? '-' : languageSet.join(', ')),
                ],
              ),
              const SizedBox(height: 20),

              // Application / tuition snapshot
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green.shade100),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isArabic ? 'لمحة الرسوم (لكل ساعة)' : 'Tuition Snapshot (per credit hour)',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(isArabic
                        ? 'أدنى عادي: ${minRegular != null ? '$minRegular JOD' : '-'}'
                        : 'Lowest Regular: ${minRegular != null ? '$minRegular JOD' : '-'}'),
                    Text(isArabic
                        ? 'أدنى موازي: ${minParallel != null ? '$minParallel JOD' : '-'}'
                        : 'Lowest Parallel: ${minParallel != null ? '$minParallel JOD' : '-'}'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 4) Contact & links
              Text(
                isArabic ? 'التواصل والروابط' : 'Contact & Links',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              _ContactLine(
                icon: Icons.email_outlined,
                label: isArabic ? 'البريد الإلكتروني' : 'Email',
                value: university.contactEmail,
                onTap: () => launchUrl(Uri(scheme: 'mailto', path: university.contactEmail), mode: LaunchMode.externalApplication),
              ),
              _ContactLine(
                icon: Icons.phone_outlined,
                label: isArabic ? 'الهاتف' : 'Phone',
                value: university.contactPhone,
                onTap: () => launchUrl(Uri(scheme: 'tel', path: university.contactPhone), mode: LaunchMode.externalApplication),
              ),
              const SizedBox(height: 24),

              // 5) Location map
              Text(
                isArabic ? 'الموقع' : 'Location',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              if (university.latitude != null && university.longitude != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      SizedBox(
                        height: 220,
                        width: double.infinity,
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter: LatLng(university.latitude!, university.longitude!),
                            initialZoom: 15,
                          ),
                          children: [
                            TileLayer(
                              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                              userAgentPackageName: 'com.takhassusi.app',
                            ),
                            MarkerLayer(
                              markers: [
                                Marker(
                                  point: LatLng(university.latitude!, university.longitude!),
                                  child: const Icon(Icons.location_pin, color: Colors.red, size: 40),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Positioned.fill(
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => _openInGoogleMaps(
                              latitude: university.latitude!,
                              longitude: university.longitude!,
                              isArabic: isArabic,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 10,
                        bottom: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.open_in_new, color: Colors.white, size: 14),
                              const SizedBox(width: 6),
                              Text(
                                isArabic ? 'فتح في Google Maps' : 'Open in Google Maps',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),

              // 7) Actions
              Text(
                isArabic ? 'إجراءات' : 'Actions',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Scaffold(
                          appBar: AppBar(
                            title: Text(
                              isArabic
                                  ? 'تخصصات ${university.universityNameAr}'
                                  : '${university.universityNameEn} Majors',
                            ),
                          ),
                          body: MajorsScreen(universityId: university.id),
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.school),
                  label: Text(isArabic
                      ? 'عرض تخصصات هذه الجامعة'
                      : 'View Majors at this University'),
                ),
              ),
              const SizedBox(height: 20),

              AskAISection(
                title: isArabic ? 'أسئلة؟' : 'Questions?',
                description:
                    isArabic
                        ? 'اسأل الذكاء الاصطناعي عن البرامج والقبول والحياة الجامعية في هذه الجامعة.'
                        : 'Ask AI about programs, admissions, and campus life at this university.',
                contextType: 'university',
                contextName: isArabic ? university.universityNameAr : university.universityNameEn,
                onAskTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isArabic
                            ? 'جاري فتح المساعد الذكي لـ ${university.universityNameAr}...'
                            : 'Opening AI Assistant for ${university.universityNameEn}...',
                      ),
                      backgroundColor: Colors.purple.shade700,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    ),
    );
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

String _formatNumber(int? value) {
  if (value == null) return '-';
  final str = value.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    final reverseIndex = str.length - i;
    buffer.write(str[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write(',');
    }
  }
  return buffer.toString();
}

class _FactCard extends StatelessWidget {
  final String label;
  final String value;

  const _FactCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.blueGrey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.blueGrey.shade600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ContactLine extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _ContactLine({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tappable = onTap != null;
    final color = tappable ? Colors.blue.shade700 : Colors.blueGrey.shade700;

    final content = Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$label: $value',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: tappable ? Colors.blue.shade700 : null,
                decoration: tappable ? TextDecoration.underline : null,
              ),
            ),
          ),
          if (tappable)
            Icon(Icons.chevron_right, size: 18, color: Colors.blue.shade400),
        ],
      ),
    );

    if (tappable) {
      return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(6), child: content);
    }
    return content;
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
