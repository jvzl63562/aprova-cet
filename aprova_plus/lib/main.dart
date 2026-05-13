import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/encceja_screen.dart';
import 'screens/cet_screen.dart';
import 'screens/history_screen.dart';
import 'screens/materials_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/progress_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const AprovaPlusApp(),
    ),
  );
}

class AprovaPlusApp extends StatelessWidget {
  const AprovaPlusApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    
    return MaterialApp(
      title: 'Aprova+',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          primary: const Color(0xFF0D47A1),
          secondary: const Color(0xFF42A5F5),
          brightness: appProvider.isDarkMode ? Brightness.dark : Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D47A1),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/encceja': (context) => const EnccejaScreen(),
        '/cet': (context) => const CetScreen(),
        '/history': (context) => const HistoryScreen(),
        '/materials': (context) => const MaterialsScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/progress': (context) => const ProgressScreen(),
      },
    );
  }
}
