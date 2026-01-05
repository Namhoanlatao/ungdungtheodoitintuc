import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tintuc/pages/login_page.dart';

void main() {
  runApp(const TintucApp());
}

class TintucApp extends StatelessWidget {
  const TintucApp({super.key});


  static const Color kPrimaryColor = Color(0xFF0C2461); 
  static const Color kAccentColor = Color(0xFFF59E0B); 
  static const Color kBackgroundColor = Color(0xFFF8F9FA); 
  static const Color kTextColor = Color(0xFF1F2937); 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tin Tức Premium',
      theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: kBackgroundColor,
          colorScheme: ColorScheme.fromSeed(
            seedColor: kPrimaryColor,
            primary: kPrimaryColor,
            secondary: kAccentColor,
            surface: Colors.white,
            background: kBackgroundColor,
          ),

          textTheme:
              GoogleFonts.latoTextTheme(Theme.of(context).textTheme).copyWith(
            displayLarge: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.w800, color: kTextColor),
            displayMedium: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.w700, color: kTextColor),
            headlineSmall: GoogleFonts.playfairDisplay(
                fontWeight: FontWeight.w700, color: kTextColor, fontSize: 20),
            titleLarge: GoogleFonts.playfairDisplay(
                color: kPrimaryColor,
                fontSize: 22,
                fontWeight: FontWeight.bold),
            bodyLarge:
                GoogleFonts.lato(color: kTextColor, fontSize: 16, height: 1.5),
            bodyMedium:
                GoogleFonts.lato(color: Colors.grey.shade700, fontSize: 14),
          ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            elevation: 0,
            scrolledUnderElevation: 2,
            backgroundColor: Colors.white,
            foregroundColor: kPrimaryColor,
            titleTextStyle: GoogleFonts.playfairDisplay(
                color: kPrimaryColor,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0),
            iconTheme: const IconThemeData(color: kPrimaryColor),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  elevation: 4,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  textStyle: const TextStyle(
                      fontWeight: FontWeight.bold, letterSpacing: 1.0)))),
      home: const LoginPage(),
    );
  }
}
