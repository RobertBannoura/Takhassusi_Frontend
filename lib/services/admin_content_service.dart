import 'package:flutter/foundation.dart';

import '../data/mock/mock_data.dart';
import '../models/major.dart';
import '../models/major_cutoff.dart';
import '../models/managed_ad.dart';
import '../models/university.dart';

class AdminContentService extends ChangeNotifier {
  static final AdminContentService _instance = AdminContentService._internal();

  factory AdminContentService() => _instance;

  AdminContentService._internal();

  final List<ManagedAd> _ads = [
    ManagedAd(
      id: 'ad_1',
      title: 'Scholarship Season 2026',
      description: 'Check latest scholarship ads and deadlines.',
      status: 'active',
      createdByAdminId: 'admin_1',
      createdAt: DateTime.now(),
      impressions: 200,
      clicks: 42,
    ),
  ];

  List<University> get universities => MockData.universities;
  List<Major> get majors => MockData.majors;
  List<ManagedAd> get ads => _ads;

  void addUniversity(University university) {
    MockData.universities.add(university);
    notifyListeners();
  }

  void updateUniversity(University university) {
    final index = MockData.universities.indexWhere((u) => u.id == university.id);
    if (index != -1) MockData.universities[index] = university;
    notifyListeners();
  }

  void addMajor(Major major) {
    MockData.majors.add(major);
    notifyListeners();
  }

  void updateMajor(Major major) {
    final index = MockData.majors.indexWhere((m) => m.id == major.id);
    if (index != -1) MockData.majors[index] = major;
    notifyListeners();
  }

  void updateMajorCutoff({
    required String majorId,
    required MajorCutoff cutoff,
  }) {
    final majorIndex = MockData.majors.indexWhere((m) => m.id == majorId);
    if (majorIndex == -1) return;

    final major = MockData.majors[majorIndex];
    final cutoffs = List<MajorCutoff>.from(major.cutoffs);
    final cutoffIndex = cutoffs.indexWhere((c) => c.id == cutoff.id);

    if (cutoffIndex == -1) {
      cutoffs.add(cutoff);
    } else {
      cutoffs[cutoffIndex] = cutoff;
    }

    MockData.majors[majorIndex] = Major(
      id: major.id,
      universityId: major.universityId,
      facultyNameEn: major.facultyNameEn,
      facultyNameAr: major.facultyNameAr,
      majorNameEn: major.majorNameEn,
      majorNameAr: major.majorNameAr,
      degreeType: major.degreeType,
      programOptionType: major.programOptionType,
      programOptionTypeAr: major.programOptionTypeAr,
      durationYears: major.durationYears,
      languageOfStudy: major.languageOfStudy,
      totalHourCredits: major.totalHourCredits,
      studyPlanLink: major.studyPlanLink,
      majorDescriptionEn: major.majorDescriptionEn,
      majorDescriptionAr: major.majorDescriptionAr,
      careerOpportunitiesEn: major.careerOpportunitiesEn,
      careerOpportunitiesAr: major.careerOpportunitiesAr,
      categoriesEn: major.categoriesEn,
      categoriesAr: major.categoriesAr,
      createdAt: major.createdAt,
      updatedAt: DateTime.now().toIso8601String(),
      cutoffs: cutoffs,
    );
    notifyListeners();
  }

  void addOrUpdateAd(ManagedAd ad) {
    final index = _ads.indexWhere((a) => a.id == ad.id);
    if (index == -1) {
      _ads.add(ad);
    } else {
      _ads[index] = ad;
    }
    notifyListeners();
  }

  List<ManagedAd> adsForAdmin(String adminId) {
    return _ads.where((ad) => ad.createdByAdminId == adminId).toList();
  }
}