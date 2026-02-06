import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const ProviderScope(child: SpotnikApp()));
}

class SpotnikApp extends StatelessWidget {
  const SpotnikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spotnik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF1DB954),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF1DB954),
          surface: Color(0xFF121212),
          background: Color(0xFF121212),
          secondary: Color(0xFF1DB954),
        ),
        cardColor: const Color(0xFF181818),
        iconTheme: const IconThemeData(color: Colors.white),
        textTheme: GoogleFonts.dmSansTextTheme(
          Theme.of(context).textTheme.apply(
            bodyColor: Colors.white,
            displayColor: Colors.white,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF121212), // Or slightly lighter? Spotify is often translucent or black
          selectedItemColor: Colors.white,
          unselectedItemColor: Color(0xFFB3B3B3),
        ),
      ),
      home: const MainScreen(),
    );
  }
}
