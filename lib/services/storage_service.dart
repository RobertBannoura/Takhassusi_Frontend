/// Service for managing user preferences like favorites
/// This is a local in-memory storage for now
/// Future: Replace with local database (hive, sqflite) or backend
class StorageService {
  static final StorageService _instance = StorageService._internal();

  factory StorageService() {
    return _instance;
  }

  StorageService._internal();

  // In-memory storage for favorites
  final Set<String> _favoriteUniversities = {};
  final Set<String> _favoriteMajors = {};

  // Favorite Universities

  /// Add a university to favorites
  void addFavoriteUniversity(String universityId) {
    _favoriteUniversities.add(universityId);
  }

  /// Remove a university from favorites
  void removeFavoriteUniversity(String universityId) {
    _favoriteUniversities.remove(universityId);
  }

  /// Check if a university is favorited
  bool isFavoriteUniversity(String universityId) {
    return _favoriteUniversities.contains(universityId);
  }

  /// Get all favorite university IDs
  Set<String> getFavoriteUniversities() {
    return Set.from(_favoriteUniversities);
  }

  // Favorite Majors

  /// Add a major to favorites
  void addFavoriteMajor(String majorId) {
    _favoriteMajors.add(majorId);
  }

  /// Remove a major from favorites
  void removeFavoriteMajor(String majorId) {
    _favoriteMajors.remove(majorId);
  }

  /// Check if a major is favorited
  bool isFavoriteMajor(String majorId) {
    return _favoriteMajors.contains(majorId);
  }

  /// Get all favorite major IDs
  Set<String> getFavoriteMajors() {
    return Set.from(_favoriteMajors);
  }

  /// Clear all favorites
  void clearAllFavorites() {
    _favoriteUniversities.clear();
    _favoriteMajors.clear();
  }
}
