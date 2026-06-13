import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:appzenix/View/HomeScreen/home_screen.dart';
import 'package:appzenix/View/ServiceScreen/service_screen.dart';
import 'package:appzenix/View/PortfolioScreen/portfolio_screen.dart';
import 'package:appzenix/View/ContactScreen/contact_screen.dart';
import 'package:appzenix/View/AboutScreen/about_screen.dart';
import 'View/AppProvider/app_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: MaterialApp(
        title: 'Appzenix - Digital Solutions Agency',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: Colors.blueAccent,
          scaffoldBackgroundColor: const Color(0xff0B1020),
          fontFamily: GoogleFonts.montserrat().fontFamily,
          brightness: Brightness.dark,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.white),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white.withOpacity(0.05),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.blueAccent),
            ),
            labelStyle: const TextStyle(color: Colors.white60),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          textTheme: TextTheme(
            headlineLarge: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            headlineMedium: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            bodyLarge: GoogleFonts.montserrat(
              color: Colors.white70,
            ),
            bodyMedium: GoogleFonts.montserrat(
              color: Colors.white60,
            ),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          // '/services': (context) =>  ServicesSection(),
          // '/portfolio': (context) =>  PortfolioSection(),
          // '/contact': (context) => const ContactScreen(),
          // '/about': (context) => const AboutPage(),
        },
        onGenerateRoute: (settings) {
          // Handle dynamic routes if needed
          return null;
        },
      ),
    );
  }
}