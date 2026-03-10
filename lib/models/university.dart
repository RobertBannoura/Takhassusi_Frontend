class University {
  final String id;
  final String universityNameEn;
  final String universityNameAr;
  final String cityEn;
  final String cityAr;
  final String officialWebsite;
  final String descriptionEn;
  final String descriptionAr;
  final String logoPath;
  final String contactEmail;
  final String contactPhone;
  final String universityType;
  final int? foundedYear;
  final int? studentCount;
  final int? globalRanking;
  final int? localRanking;
  final double? latitude;
  final double? longitude;
  final String createdAt;
  final String updatedAt;

  const University({
    required this.id,
    required this.universityNameEn,
    required this.universityNameAr,
    required this.cityEn,
    required this.cityAr,
    required this.officialWebsite,
    required this.descriptionEn,
    required this.descriptionAr,
    required this.logoPath,
    required this.contactEmail,
    required this.contactPhone,
    required this.universityType,
    this.foundedYear,
    this.studentCount,
    this.globalRanking,
    this.localRanking,
    this.latitude,
    this.longitude,
    required this.createdAt,
    this.updatedAt = '',
  });

  factory University.fromMap(Map<String, dynamic> map) {
    return University(
      id: (map['university_id'] ?? map['id']).toString(),
      universityNameEn: map['university_name_en'] ?? map['universityNameEn'] ?? '',
      universityNameAr: map['university_name_ar'] ?? map['universityNameAr'] ?? '',
      cityEn: map['city_en'] ?? map['cityEn'] ?? '',
      cityAr: map['city_ar'] ?? map['cityAr'] ?? '',
      officialWebsite: map['official_website'] ?? map['officialWebsite'] ?? '',
      descriptionEn: map['description_en'] ?? map['descriptionEn'] ?? '',
      descriptionAr: map['description_ar'] ?? map['descriptionAr'] ?? '',
      logoPath: map['logo_path'] ?? map['logoPath'] ?? '',
      contactEmail: map['contact_email'] ?? map['contactEmail'] ?? '',
      contactPhone: map['contact_phone'] ?? map['contactPhone'] ?? '',
      universityType: map['university_type'] ?? map['universityType'] ?? 'other',
      foundedYear: map['founded_year'] ?? map['foundedYear'],
      studentCount: map['student_count'] ?? map['studentCount'],
      globalRanking: map['global_ranking'] ?? map['globalRanking'],
      localRanking: map['local_ranking'] ?? map['localRanking'],
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      createdAt: map['created_at'] ?? map['createdAt'] ?? '',
      updatedAt: map['updated_at'] ?? map['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'university_id': id,
      'university_name_en': universityNameEn,
      'university_name_ar': universityNameAr,
      'city_en': cityEn,
      'city_ar': cityAr,
      'official_website': officialWebsite,
      'description_en': descriptionEn,
      'description_ar': descriptionAr,
      'logo_path': logoPath,
      'contact_email': contactEmail,
      'contact_phone': contactPhone,
      'university_type': universityType,
      'founded_year': foundedYear,
      'student_count': studentCount,
      'global_ranking': globalRanking,
      'local_ranking': localRanking,
      'latitude': latitude,
      'longitude': longitude,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  @override
  String toString() => 'University(id: $id, universityNameEn: $universityNameEn)';
}

  factory University.fromMap(Map<String, dynamic> map) {
    return University(
      id: (map['university_id'] ?? map['id']).toString(),
      universityNameEn: map['university_name_en'] ?? map['universityNameEn'] ?? '',
      universityNameAr: map['university_name_ar'] ?? map['universityNameAr'] ?? '',
      cityEn: map['city_en'] ?? map['cityEn'] ?? '',
      cityAr: map['city_ar'] ?? map['cityAr'] ?? '',
      officialWebsite: map['official_website'] ?? map['officialWebsite'] ?? '',
      descriptionEn: map['description_en'] ?? map['descriptionEn'] ?? '',
      descriptionAr: map['description_ar'] ?? map['descriptionAr'] ?? '',
      logoPath: map['logo_path'] ?? map['logoPath'] ?? '',
      contactEmail: map['contact_email'] ?? map['contactEmail'] ?? '',
      contactPhone: map['contact_phone'] ?? map['contactPhone'] ?? '',
      universityType: map['university_type'] ?? map['universityType'] ?? 'other',
      foundedYear: map['founded_year'] ?? map['foundedYear'],
      studentCount: map['student_count'] ?? map['studentCount'],
      globalRanking: map['global_ranking'] ?? map['globalRanking'],
      localRanking: map['local_ranking'] ?? map['localRanking'],
      createdAt: map['created_at'] ?? map['createdAt'] ?? '',
      updatedAt: map['updated_at'] ?? map['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'university_id': id,
      'university_name_en': universityNameEn,
      'university_name_ar': universityNameAr,
      'city_en': cityEn,
      'city_ar': cityAr,
      'official_website': officialWebsite,
      'description_en': descriptionEn,
      'description_ar': descriptionAr,
      'logo_path': logoPath,
      'contact_email': contactEmail,
      'contact_phone': contactPhone,
      'university_type': universityType,
      'founded_year': foundedYear,
      'student_count': studentCount,
      'global_ranking': globalRanking,
      'local_ranking': localRanking,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  @override
  String toString() => 'University(id: $id, universityNameEn: $universityNameEn)';
}