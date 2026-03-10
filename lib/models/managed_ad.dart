class ManagedAd {
  final String id;
  final String title;
  final String description;
  final String status;
  final String createdByAdminId;
  final DateTime createdAt;
  final int impressions;
  final int clicks;

  const ManagedAd({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.createdByAdminId,
    required this.createdAt,
    this.impressions = 0,
    this.clicks = 0,
  });

  ManagedAd copyWith({
    String? id,
    String? title,
    String? description,
    String? status,
    String? createdByAdminId,
    DateTime? createdAt,
    int? impressions,
    int? clicks,
  }) {
    return ManagedAd(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      createdByAdminId: createdByAdminId ?? this.createdByAdminId,
      createdAt: createdAt ?? this.createdAt,
      impressions: impressions ?? this.impressions,
      clicks: clicks ?? this.clicks,
    );
  }
}