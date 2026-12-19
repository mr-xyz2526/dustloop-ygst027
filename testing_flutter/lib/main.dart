// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'client.dart';
import 'design_tokens.dart';
import 'dustloop_home.dart';
import 'screens/sign_in_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

ThemeData _buildTheme() {
  final base = GoogleFonts.dmSansTextTheme(ThemeData.light().textTheme);
  final text = base.copyWith(
    headlineLarge: GoogleFonts.fraunces(
      color: DustColors.ink,
      fontSize: 38,
      fontWeight: FontWeight.w700,
      height: 1.1,
    ),
    headlineMedium: GoogleFonts.fraunces(
      color: DustColors.ink,
      fontSize: 29,
      fontWeight: FontWeight.w700,
    ),
    titleLarge: GoogleFonts.dmSans(
      color: DustColors.ink,
      fontSize: 19,
      fontWeight: FontWeight.w800,
    ),
    bodyMedium: base.bodyMedium?.copyWith(color: DustColors.ink),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme:
        ColorScheme.fromSeed(
          seedColor: DustColors.green,
        ).copyWith(
          primary: DustColors.forest,
          onPrimary: DustColors.white,
          secondary: DustColors.green,
          primaryContainer: DustColors.pale,
          onPrimaryContainer: DustColors.forest,
          surface: DustColors.white,
          onSurface: DustColors.ink,
        ),
    scaffoldBackgroundColor: DustColors.canvas,
    textTheme: text,
    appBarTheme: const AppBarTheme(
      backgroundColor: DustColors.canvas,
      foregroundColor: DustColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    cardTheme: CardThemeData(
      color: DustColors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: DustColors.border),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: DustColors.forest,
        foregroundColor: DustColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(13),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: DustColors.white,
      labelStyle: const TextStyle(color: DustColors.muted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: DustColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: DustColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: DustColors.green, width: 2),
      ),
    ),
    dividerColor: DustColors.border,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DustLoop',
      theme: _buildTheme(),
      themeMode: ThemeMode.light,
      home: const Scaffold(body: SignInScreen(child: DustLoopHome())),
    );
  }
}
