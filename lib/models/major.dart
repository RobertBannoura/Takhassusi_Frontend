import 'major_cutoff.dart';

class Major {
  final String id;
  final String universityId;
  final String facultyNameEn;
  final String facultyNameAr;
  final String majorNameEn;
  final String majorNameAr;
  final String degreeType;
  final String programOptionType;
  final String programOptionTypeAr;
  final double? durationYears;
  final String languageOfStudy;
  final double? totalHourCredits;
  final String studyPlanLink;
  final String majorDescriptionEn;
  final String majorDescriptionAr;
  final String careerOpportunitiesEn;
  final String careerOpportunitiesAr;
  final List<String> categoriesEn;
  final List<String> categoriesAr;
  final String createdAt;
  final String updatedAt;
  final List<MajorCutoff> cutoffs;

  const Major({
    required this.id,
    required this.universityId,
    required this.facultyNameEn,
    required this.facultyNameAr,
    required this.majorNameEn,
    required this.majorNameAr,
    required this.degreeType,
    this.programOptionType = 'major',
    this.programOptionTypeAr = 'تخصص',
    this.durationYears,
    required this.languageOfStudy,
    this.totalHourCredits,
    required this.studyPlanLink,
    required this.majorDescriptionEn,
    required this.majorDescriptionAr,
    required this.careerOpportunitiesEn,
    required this.careerOpportunitiesAr,
    this.categoriesEn = const [],
    this.categoriesAr = const [],
    required this.createdAt,
    this.updatedAt = '',
    required this.cutoffs,
  });

  factory Major.fromMap(Map<String, dynamic> map) {
    return Major(
      id: (map['major_id'] ?? map['id']).toString(),
      universityId: (map['university_id'] ?? map['universityId']).toString(),
      facultyNameEn: map['faculty_name_en'] ?? map['facultyNameEn'] ?? '',
      facultyNameAr: map['faculty_name_ar'] ?? map['facultyNameAr'] ?? '',
      majorNameEn: map['major_name_en'] ?? map['majorNameEn'] ?? '',
      majorNameAr: map['major_name_ar'] ?? map['majorNameAr'] ?? '',
      degreeType: map['degree_type'] ?? map['degreeType'] ?? 'other',
      programOptionType:
          map['program_option_type'] ?? map['programOptionType'] ?? 'major',
      programOptionTypeAr:
          map['program_option_type_ar'] ?? map['programOptionTypeAr'] ?? 'تخصص',
      durationYears: _toDouble(map['duration_years'] ?? map['durationYears']),
      languageOfStudy: map['language_of_study'] ?? map['languageOfStudy'] ?? 'other',
      totalHourCredits: _toDouble(map['total_hour_credits'] ?? map['totalHourCredits']),
      studyPlanLink: map['study_plan_link'] ?? map['studyPlanLink'] ?? '',
      majorDescriptionEn: map['major_description_en'] ?? map['majorDescriptionEn'] ?? '',
      majorDescriptionAr: map['major_description_ar'] ?? map['majorDescriptionAr'] ?? '',
      careerOpportunitiesEn:
          map['career_opportunities_en'] ?? map['careerOpportunitiesEn'] ?? '',
      careerOpportunitiesAr:
          map['career_opportunities_ar'] ?? map['careerOpportunitiesAr'] ?? '',
      categoriesEn: (map['categories_en'] ?? map['categoriesEn'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      categoriesAr: (map['categories_ar'] ?? map['categoriesAr'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      createdAt: map['created_at'] ?? map['createdAt'] ?? '',
      updatedAt: map['updated_at'] ?? map['updatedAt'] ?? '',
      cutoffs: (map['cutoffs'] as List<dynamic>? ?? map['major_cutoffs'] as List<dynamic>? ?? [])
          .map((e) => MajorCutoff.fromMap(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'major_id': id,
      'university_id': universityId,
      'faculty_name_en': facultyNameEn,
      'faculty_name_ar': facultyNameAr,
      'major_name_en': majorNameEn,
      'major_name_ar': majorNameAr,
      'degree_type': degreeType,
      'program_option_type': programOptionType,
      'program_option_type_ar': programOptionTypeAr,
      'duration_years': durationYears,
      'language_of_study': languageOfStudy,
      'total_hour_credits': totalHourCredits,
      'study_plan_link': studyPlanLink,
      'major_description_en': majorDescriptionEn,
      'major_description_ar': majorDescriptionAr,
      'career_opportunities_en': careerOpportunitiesEn,
      'career_opportunities_ar': careerOpportunitiesAr,
      'categories_en': categoriesEn,
      'categories_ar': categoriesAr,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'cutoffs': cutoffs.map((c) => c.toMap()).toList(),
    };
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString());
  }

  @override
  String toString() => 'Major(id: $id, majorNameEn: $majorNameEn)';
}