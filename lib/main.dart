import 'package:flutter/material.dart';
import 'screens/main_app_shell.dart';
import 'screens/university_detail_screen.dart';
import 'screens/major_details_screen.dart';
import 'screens/admin_portal_screen.dart';

void main() {
  runApp(const TakhassusiApp());
}

class TakhassusiApp extends StatelessWidget {
  const TakhassusiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Takhassusi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: const MainAppShell(),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/university-detail':
            return MaterialPageRoute(
              builder: (context) => UniversityDetailScreen(
                universityId: settings.arguments as String,
              ),
            );
          case '/major-details':
            return MaterialPageRoute(
              builder: (context) => MajorDetailsScreen(
                majorId: settings.arguments as String,
              ),
            );
          case '/universities':
          case '/majors':
          case '/favorites':
          case '/ai-assistant':
            // These are handled by MainAppShell navigation
            return MaterialPageRoute(
              builder: (context) => MainAppShell(
                initialRoute: settings.name,
              ),
            );
          case '/admin':
            return MaterialPageRoute(
              builder: (context) => const AdminPortalScreen(),
            );
          default:
            return MaterialPageRoute(
              builder: (context) => const MainAppShell(),
            );
        }
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
