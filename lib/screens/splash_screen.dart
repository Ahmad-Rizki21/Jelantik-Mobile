import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_screen.dart'; // Import onboarding screen
import 'login_screen.dart'; // Import login screen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Cek apakah user sudah pernah melihat onboarding
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    // Tunggu 3 detik untuk splash screen
    await Future.delayed(const Duration(seconds: 3));

    final prefs = await SharedPreferences.getInstance();
    final bool hasSeenOnboarding = prefs.getBool('hasSeenOnboarding') ?? false;

    if (hasSeenOnboarding) {
      // Jika sudah pernah melihat onboarding, langsung ke login screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } else {
      // Jika belum pernah, tampilkan onboarding screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Sesuaikan background jika perlu
      body: Center(
        child: Image.asset(
          'assets/images/Jelantik_Logo.png', // Pastikan path ini benar
          width: 150,
          height: 150,
        ),
      ),
    );
  }
}
