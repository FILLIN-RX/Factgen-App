import 'package:factgen/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/welcome_screen.dart'; // 🔹 Ajoute l'import de ton nouvel écran

class MyApp extends StatefulWidget {
  final bool isLoggedIn;
  final String initialRoute;
  const MyApp({super.key, required this.isLoggedIn, required this.initialRoute});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _updateTheme(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: AppTheme.light,
        textTheme: GoogleFonts.latoTextTheme(),
      ),

      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: AppTheme.dark,
        textTheme: GoogleFonts.latoTextTheme(
          ThemeData(brightness: Brightness.dark).textTheme,
        ),
      ),

      // 🔹 On change l'entrée de l'app pour le WelcomeScreen
     initialRoute: widget.initialRoute,

      routes: {
        '/': (context) => const WelcomeScreen(), // 🔹 Premier écran affiché
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const RegisterScreen(),

        '/home': (context) => HomePage(
          currentTheme: _themeMode,
          onThemeChanged: _updateTheme,
          themeMode: _themeMode,
        ),
      },
    );
  }
}
