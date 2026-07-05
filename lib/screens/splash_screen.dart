import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.3;

  @override
  void initState() {
    super.initState();
    // Simulate loading progress
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _progress = 0.7);
    });
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() => _progress = 1.0);
        // Automatically navigate to OnboardingScreen once progress reaches 1.0
        Future.delayed(const Duration(milliseconds: 300), () {
          if (mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const OnboardingScreen()),
            );
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color darkGreen = Color(0xFF0B3D2E);
    const Color orange = Color(0xFFF47A20);
    const Color progressBg = Color(0xFFF5D7C4);
    const Color bgColor = Color(0xFFFAF8F6);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Top-right peach blob
            Positioned(
              top: -80,
              right: -80,
              child: Container(
                width: 250,
                height: 250,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0xFFFBE6D9), Colors.transparent],
                  ),
                ),
              ),
            ),
            // Bottom-left peach blob
            Positioned(
              bottom: -100,
              left: -100,
              child: Container(
                width: 280,
                height: 280,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0xFFFBE6D9), Colors.transparent],
                  ),
                ),
              ),
            ),
            // Decorative dots
            const Positioned(top: 220, left: 100, child: _Dot()),
            const Positioned(top: 300, right: 90, child: _Dot()),
            const Positioned(bottom: 220, left: 8, child: _Dot()),
            const Positioned(bottom: 150, right: 100, child: _Dot()),

            // Main content
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    Container(
                      width: 120,
                      height: 120,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // App Name
                    const Text(
                      "Truckies",
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),

                    // Tagline
                    const Text(
                      "PRECISION LOGISTICS",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 3,
                        color: orange,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 80),

                    // Progress Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 200,
                        height: 8,
                        color: progressBg,
                        child: LinearProgressIndicator(
                          value: _progress,
                          backgroundColor: progressBg,
                          valueColor: const AlwaysStoppedAnimation<Color>(orange),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Loading Text
                    const Text(
                      "INITIALIZING FLEET DATA",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                        color: darkGreen,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Secure Connection Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.shield_outlined, color: orange, size: 16),
                        SizedBox(width: 6),
                        Text(
                          "Secure Connection Established",
                          style: TextStyle(
                            fontSize: 13,
                            color: darkGreen,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: const BoxDecoration(
        color: Color(0xFFD8D8D8),
        shape: BoxShape.circle,
      ),
    );
  }
}
