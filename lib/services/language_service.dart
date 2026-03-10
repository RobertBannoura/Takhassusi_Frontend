/// Service for managing app language and translations
enum AppLanguage {
  english('en', 'English'),
  arabic('ar', 'العربية'),
  ;

  final String code;
  final String displayName;

  const AppLanguage(this.code, this.displayName);
}

class LanguageService {
  static final LanguageService _instance = LanguageService._internal();

  factory LanguageService() {
    return _instance;
  }

  LanguageService._internal();

  AppLanguage _currentLanguage = AppLanguage.english;

  /// Get current language
  AppLanguage getCurrentLanguage() => _currentLanguage;

  bool get isArabic => _currentLanguage == AppLanguage.arabic;

  /// Set language
  void setLanguage(AppLanguage language) {
    _currentLanguage = language;
  }

  /// Toggle language between English and Arabic
  void toggleLanguage() {
    _currentLanguage = _currentLanguage == AppLanguage.english
        ? AppLanguage.arabic
        : AppLanguage.english;
  }

  /// Simple translation map
  static final Map<String, Map<String, String>> _translations = {
    'home': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
    'majors': {
      'en': 'Majors',
      'ar': 'التخصصات',
    },
    'universities': {
      'en': 'Universities',
      'ar': 'الجامعات',
    },
    'favorites': {
      'en': 'Favorites',
      'ar': 'المفضلة',
    },
    'ai_assistant': {
      'en': 'AI Assistant',
      'ar': 'مساعد ذكي',
    },
    'login': {
      'en': 'Login',
      'ar': 'تسجيل الدخول',
    },
    'signup': {
      'en': 'Sign Up',
      'ar': 'إنشاء حساب',
    },
    'logout': {
      'en': 'Logout',
      'ar': 'تسجيل الخروج',
    },
    'continue_as_guest': {
      'en': 'Continue as Guest',
      'ar': 'متابعة كضيف',
    },
    'welcome': {
      'en': 'Welcome',
      'ar': 'مرحبا',
    },
    'search': {
      'en': 'Search',
      'ar': 'بحث',
    },
    'user_profile': {
      'en': 'User Profile',
      'ar': 'ملف المستخدم',
    },
    'chat_history': {
      'en': 'Chat History',
      'ar': 'سجل الدردشة',
    },
    'clear_history': {
      'en': 'Clear History',
      'ar': 'امسح السجل',
    },
    // Home screen translations
    'start_your_future': {
      'en': 'Start your future with us',
      'ar': 'ابدأ مستقبلك معنا',
    },
    'home_subtitle': {
      'en': 'Explore Palestinian universities and majors to find the perfect program for your dreams',
      'ar': 'استكشف الجامعات والتخصصات الفلسطينية للعثور على البرنامج المثالي لأحلامك',
    },
    'explore_majors': {
      'en': 'Explore Majors',
      'ar': 'استكشف التخصصات',
    },
    'explore_universities': {
      'en': 'Explore Universities',
      'ar': 'استكشف الجامعات',
    },
    'browse_by_category': {
      'en': 'Browse by Category',
      'ar': 'تصفح حسب الفئة',
    },
    'engineering': {
      'en': '🔧 Engineering',
      'ar': '🔧 الهندسة',
    },
    'medical': {
      'en': '⚕️ Medical',
      'ar': '⚕️ الطب',
    },
    'it': {
      'en': '💻 IT',
      'ar': '💻 تكنولوجيا المعلومات',
    },
    'business': {
      'en': '💼 Business',
      'ar': '💼 الأعمال',
    },
    'arts': {
      'en': '🎨 Arts',
      'ar': '🎨 الفنون',
    },
    'education': {
      'en': '📚 Education',
      'ar': '📚 التعليم',
    },
    'trending_universities': {
      'en': 'Trending Universities',
      'ar': 'أفضل الجامعات',
    },
    'view_all_universities': {
      'en': 'View All Universities',
      'ar': 'عرض جميع الجامعات',
    },
    'popular_majors': {
      'en': 'Popular Majors',
      'ar': 'التخصصات الشهيرة',
    },
    'view_all_majors': {
      'en': 'View All Majors',
      'ar': 'عرض جميع التخصصات',
    },
    'not_sure_where_to_start': {
      'en': 'Not sure where to start?',
      'ar': 'غير متأكد من أين تبدأ؟',
    },
    'guidance_subtitle': {
      'en': 'Let us guide you through the options',
      'ar': 'دعنا نرشدك من خلال الخيارات',
    },
    'explore_now': {
      'en': 'Explore Now',
      'ar': 'اكتشف الآن',
    },
    'coming_soon': {
      'en': 'Filtering by',
      'ar': 'التصفية حسب',
    },
    'coming_soon_suffix': {
      'en': ' - Coming soon!',
      'ar': ' - سيتوفر قريباً!',
    },
  };

  /// Get translated string
  String translate(String key) {
    final translations = _translations[key];
    if (translations == null) {
      return key;
    }
    return translations[_currentLanguage.code] ?? key;
  }

  String pick({required String en, required String ar}) {
    return isArabic ? ar : en;
  }

  /// Get all available languages
  List<AppLanguage> getAvailableLanguages() {
    return AppLanguage.values;
  }
}
