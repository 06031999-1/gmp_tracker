import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const GMPTrackerApp());
}

class GMPTrackerApp extends StatelessWidget {
  const GMPTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GMP Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F4F4),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF31C37C)),
      ),
      home: const SplashScreen(),
    );
  }
}
