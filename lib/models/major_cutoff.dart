class MajorCutoff {
  final String id;
  final String majorId;
  final String tawjihiStreamEn;
  final String tawjihiStreamAr;
  final double? cutoffAverage;
  final double? regularCreditHourPrice;
  final double? firstSemesterYear1Tuition;
  final double? parallelAdmissionCutoff;
  final double? parallelCreditHourPrice;
  final String currency;
  final String createdAt;
  final String updatedAt;

  const MajorCutoff({
    required this.id,
    required this.majorId,
    required this.tawjihiStreamEn,
    required this.tawjihiStreamAr,
    this.cutoffAverage,
    this.regularCreditHourPrice,
    this.firstSemesterYear1Tuition,
    this.parallelAdmissionCutoff,
    this.parallelCreditHourPrice,
    required this.currency,
    required this.createdAt,
    this.updatedAt = '',
  });

  factory MajorCutoff.fromMap(Map<String, dynamic> map) {
    return MajorCutoff(
      id: (map['cutoff_id'] ?? map['id']).toString(),
      majorId: (map['major_id'] ?? map['majorId']).toString(),
      tawjihiStreamEn: map['tawjihi_stream_en'] ?? map['tawjihiStreamEn'] ?? '',
      tawjihiStreamAr: map['tawjihi_stream_ar'] ?? map['tawjihiStreamAr'] ?? '',
      cutoffAverage: _toDouble(map['cutoff_average'] ?? map['cutoffAverage']),
      regularCreditHourPrice:
          _toDouble(map['regular_credit_hour_price'] ?? map['regularCreditHourPrice']),
      firstSemesterYear1Tuition:
          _toDouble(map['first_semester_year1_tuition'] ?? map['firstSemesterYear1Tuition']),
      parallelAdmissionCutoff:
          _toDouble(map['parallel_admission_cutoff'] ?? map['parallelAdmissionCutoff']),
      parallelCreditHourPrice:
          _toDouble(map['parallel_credit_hour_price'] ?? map['parallelCreditHourPrice']),
      currency: map['currency'] ?? 'NIS',
      createdAt: map['created_at'] ?? map['createdAt'] ?? '',
      updatedAt: map['updated_at'] ?? map['updatedAt'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cutoff_id': id,
      'major_id': majorId,
      'tawjihi_stream_en': tawjihiStreamEn,
      'tawjihi_stream_ar': tawjihiStreamAr,
      'cutoff_average': cutoffAverage,
      'regular_credit_hour_price': regularCreditHourPrice,
      'first_semester_year1_tuition': firstSemesterYear1Tuition,
      'parallel_admission_cutoff': parallelAdmissionCutoff,
      'parallel_credit_hour_price': parallelCreditHourPrice,
      'currency': currency,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString());
  }

  @override
  String toString() =>
      'MajorCutoff(id: $id, stream: $tawjihiStreamEn, cutoff: $cutoffAverage)';
}