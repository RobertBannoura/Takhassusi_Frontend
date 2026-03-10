import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'majors_screen.dart';
import 'universities_screen.dart';
import 'favorites_screen.dart';
import 'chatbot_screen.dart';
import 'dashboard_screen.dart';
import '../services/language_service.dart';

class MainAppShell extends StatefulWidget {
  final int initialScreen;
  final bool showDashboard;
  final String? initialRoute;

  const MainAppShell({
    super.key,
    this.initialScreen = 0,
    this.showDashboard = false,
    this.initialRoute,
  });

  @override
  State<MainAppShell> createState() => _MainAppShellState();
}

class _MainAppShellState extends State<MainAppShell> {
  late int _selectedIndex;
  final _languageService = LanguageService();

  List<Widget> _buildScreens() {
    return [
      widget.showDashboard
          ? const DashboardScreen()
          : HomeScreen(onNavigationChange: _onNavItemTapped),
      const MajorsScreen(),
      const UniversitiesScreen(),
      const FavoritesScreen(),
      const ChatbotScreen(),
    ];
  }

  List<String> _buildScreenTitles() {
    return [
      widget.showDashboard ? 'Dashboard' : _languageService.translate('home'),
      _languageService.translate('majors'),
      _languageService.translate('universities'),
      _languageService.translate('favorites'),
      _languageService.translate('ai_assistant'),
    ];
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    
    // Determine initial screen based on route if provided
    if (widget.initialRoute != null) {
      switch (widget.initialRoute) {
        case '/universities':
          _selectedIndex = 2;
          break;
        case '/majors':
          _selectedIndex = 1;
          break;
        case '/favorites':
          _selectedIndex = 3;
          break;
        case '/ai-assistant':
          _selectedIndex = 4;
          break;
        default:
          _selectedIndex = widget.initialScreen;
      }
    } else {
      _selectedIndex = widget.initialScreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentLanguage = _languageService.getCurrentLanguage();
    final isArabic = currentLanguage == AppLanguage.arabic;
    final textDirection = isArabic ? TextDirection.rtl : TextDirection.ltr;
    final screens = _buildScreens();

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        // Professional App Bar
        appBar: AppBar(
          elevation: 4,
          backgroundColor: Colors.white,
          shadowColor: Colors.grey.withValues(alpha: 0.2),
          title: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 0;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'TK',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'تخصصي' : 'Takhassusi',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                  ),
                  Text(
                    _languageService.translate(
                      _selectedIndex == 0 ? (widget.showDashboard ? 'dashboard' : 'home') :
                      _selectedIndex == 1 ? 'majors' :
                      _selectedIndex == 2 ? 'universities' :
                      _selectedIndex == 3 ? 'favorites' :
                      'ai_assistant'
                    ),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                ],
              ),
              const Spacer(),
              // Language toggle button (simplified - just EN/AR)
              Container(
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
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
                  tooltip: isArabic ? 'Switch to English' : 'التبديل إلى العربية',
                ),
              ),
              const SizedBox(width: 8),
              // Admin portal button
              Container(
                decoration: BoxDecoration(
                  color: Colors.deepPurple.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.admin_panel_settings,
                    color: Colors.deepPurple.shade700,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/admin');
                  },
                  tooltip: 'Admin Portal',
                ),
              ),
              const SizedBox(width: 8),
              // Info button
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: Icon(Icons.info_outline, color: Colors.blue.shade700),
                  onPressed: () {
                    _showAppInfo(context);
                  },
                ),
              ),
            ],
          ),
        ),
        // Main content
        body: SafeArea(
          child: screens[_selectedIndex],
        ),
        // Persistent Bottom Navigation Bar
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onNavItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 20,
            selectedItemColor: Colors.blue.shade700,
            unselectedItemColor: Colors.grey.shade600,
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_rounded),
                label: _languageService.translate('home'),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.school_rounded),
                label: _languageService.translate('majors'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.apartment_rounded),
              label: _languageService.translate('universities'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.favorite_rounded),
              label: _languageService.translate('favorites'),
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.smart_toy_rounded),
              label: _languageService.translate('ai_assistant'),
            ),
          ],
        ),
      ),
    ),
    );
  }

  void _showAppInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Takhassusi'),
        content: const Text(
          'Takhassusi is your guide to exploring Palestinian universities and majors.\n\n'
          '• Browse all available universities and their programs\n'
          '• Explore different majors and specializations\n'
          '• Save your favorite options\n'
          '• Get instant AI assistance with questions\n\n'
          'Version 1.0.0',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
