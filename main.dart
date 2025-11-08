import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'login_page.dart';
import 'profil_page.dart';
import 'pengaturan_page.dart';
import 'data_page.dart';

void main() {
  runApp(const ProfilApp());
}

class ProfilApp extends StatefulWidget {
  const ProfilApp({Key? key}) : super(key: key);

  @override
  State<ProfilApp> createState() => _ProfilAppState();
}

class _ProfilAppState extends State<ProfilApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        cardColor: Colors.grey[100],
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0B0B),
        cardColor: const Color(0xFF1A1A1A),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      routes: {
        '/': (context) => LoginPage(onThemeToggle: _toggleTheme),
        '/dashboard': (context) => DashboardPage(onThemeToggle: _toggleTheme),
        '/profil': (context) => ProfilPage(onThemeToggle: _toggleTheme),
        '/data': (context) => const DataPage(), // Hapus onThemeToggle
        '/pengaturan': (context) =>
            PengaturanPage(onThemeToggle: _toggleTheme),
      },
    );
  }
}
