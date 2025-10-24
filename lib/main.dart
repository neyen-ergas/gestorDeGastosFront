import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_shell.dart';

void main() => runApp(const GestorApp());

class GestorApp extends StatelessWidget {
  const GestorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF2F6B57);
    final dark = ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestor',
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: dark.copyWith(
          secondary: const Color(0xFFBFA3FF),
          tertiary: const Color(0xFF7BE0C3),
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
        scaffoldBackgroundColor: const Color(0xFF131A11),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Color(0xFF244F41),
          titleTextStyle: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
        cardTheme: const CardThemeData(
          elevation: 0.5,
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFF4C542), foregroundColor: Colors.black),
      ),
      home: const HomeShell(),
    );
  }
}
