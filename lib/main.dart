import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_palette.dart';
import 'portfolio_page.dart';

void main() {
  runApp(const DevGamePortfolioApp());
}

class DevGamePortfolioApp extends StatelessWidget {
  const DevGamePortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme baseTextTheme =
        ThemeData(brightness: Brightness.light).textTheme;
    final TextTheme uiTextTheme = GoogleFonts.manropeTextTheme(baseTextTheme);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dev Game Portfolio',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppPalette.background,
        colorScheme: const ColorScheme.light(
          primary: AppPalette.primaryBlue,
          secondary: AppPalette.accentCyan,
          surface: AppPalette.surface,
          onSurface: AppPalette.textDark,
        ),
        textTheme: uiTextTheme.copyWith(
          headlineLarge: GoogleFonts.orbitron(
            fontSize: 42,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
            height: 1.05,
            letterSpacing: -0.2,
          ),
          headlineMedium: GoogleFonts.orbitron(
            fontSize: 31,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
            height: 1.1,
            letterSpacing: -0.1,
          ),
          headlineSmall: GoogleFonts.orbitron(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
            letterSpacing: 0.0,
          ),
          titleLarge: GoogleFonts.sora(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
          ),
          titleMedium: GoogleFonts.sora(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
          ),
          bodyLarge: uiTextTheme.bodyLarge?.copyWith(
            fontSize: 14,
            color: AppPalette.textDark,
          ),
          bodyMedium: uiTextTheme.bodyMedium?.copyWith(
            fontSize: 13,
            color: AppPalette.textDark,
          ),
          bodySmall: uiTextTheme.bodySmall?.copyWith(
            fontSize: 12,
            color: AppPalette.textMutedDark,
          ),
          labelLarge: uiTextTheme.labelLarge?.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
          ),
          labelMedium: uiTextTheme.labelMedium?.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
          ),
          labelSmall: uiTextTheme.labelSmall?.copyWith(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppPalette.textDark,
          ),
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}
