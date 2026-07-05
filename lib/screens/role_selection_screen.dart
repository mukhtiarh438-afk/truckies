import 'package:flutter/material.dart';
// TODO: Apni identity_verification_screen ka sahi path yahan lagayein
import 'identity_verification_screen.dart';
import 'login_screen.dart';

// ==========================================
// 1. App Colors
// ==========================================
class AppColors {
  static const bgColor = Color(0xFFFAF8F6);
  static const primaryGreen = Color(0xFF0B3D2E);
  static const lightGreen = Color(0xFFEAF3EE);
  static const yellowGold = Color(0xFFF5B841);
  static const headingBlack = Color(0xFF1A1A1A);
  static const greyText = Color(0xFF6B6B6B);
  static const footerGrey = Color(0xFFB0B0B0);
}

// ==========================================
// 2. Main Screen
// ==========================================
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Stack(
        children: [
          // Top-right decorative design
          _buildBackgroundPattern(),

          // Scrollable content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  _buildLogo(),
                  const SizedBox(height: 36), // Balanced spacing as per design
                  _buildHeading(),
                  const SizedBox(height: 32),

                  // Shipper card
                  const RoleCard(
                    badgeText: "SHIPPER",
                    title: "I am Sending Cargo",
                    description:
                    "Connect with reliable drivers, track your shipments in real-time, and manage enterprise logistics.",
                    buttonText: "Continue as Shipper",
                    imagePath: 'assets/images/firstscreen_icon/cargo_sender_icon.png',
                  ),
                  const SizedBox(height: 20),

                  // Driver card
                  const RoleCard(
                    badgeText: "PARTNER",
                    title: "I am a Driver",
                    description:
                    "Find profitable routes, manage your fleet performance, and get paid instantly for your deliveries.",
                    buttonText: "Continue as Driver",
                    imagePath: 'assets/images/firstscreen_icon/driver_icon.png',
                  ),
                  const SizedBox(height: 48),

                  _buildFooter(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundPattern() {
    const double size = 300.0;
    return Positioned(
      top: -size * 0.35, // Hide about 35% of the height from the top
      right: -size * 0.42, // Hide about 35% of the width from the right
      child: Image.asset(
        'assets/images/side_icon/side_icon.jpeg',
        width: size,
        height: size,
        color: AppColors.bgColor,
        colorBlendMode: BlendMode.multiply,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildLogo() {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          padding: const EdgeInsets.all(7), // Icon ke side pe balance spacing
          decoration: BoxDecoration(
            color: AppColors.primaryGreen,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(
            'assets/images/app_icon_of_truckies/img.png',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          "Truckies",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryGreen,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildHeading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Welcome",
          style: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.w800,
            color: AppColors.headingBlack,
            height: 1.05,
            letterSpacing: -0.5,
          ),
        ),
        const Text(
          "to Truckies",
          style: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryGreen,
            height: 1.05,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          "Choose your journey to get started with seamless logistics.",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: AppColors.greyText,
            height: 1.35,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return const Center(
      child: Text(
        "INDUSTRIAL LOGISTICS PLATFORM © 2024",
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
          color: AppColors.footerGrey,
        ),
      ),
    );
  }
}

// ==========================================
// 3. Reusable RoleCard Widget
// ==========================================
class RoleCard extends StatelessWidget {
  final String badgeText;
  final String title;
  final String description;
  final String buttonText;
  final String imagePath;

  const RoleCard({
    super.key,
    required this.badgeText,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28), // Target design jaisa smooth corner
        boxShadow: const [
          BoxShadow(
            color: Color(0x04000000), // Soft shadow
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopRow(),
          const SizedBox(height: 24),
          _buildTitle(),
          const SizedBox(height: 12),
          _buildDescription(),
          const SizedBox(height: 24),
          _buildButton(context),
        ],
      ),
    );
  }

  Widget _buildTopRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 46,
          height: 46,
          padding: const EdgeInsets.all(9), // Is se icon chhota aur center mein rahega
          decoration: BoxDecoration(
            color: AppColors.lightGreen,
            borderRadius: BorderRadius.circular(36),
          ),
          child: Image.asset(
            imagePath,
            fit: BoxFit.contain, // Icon crop nahi hoga, background saaf dikhega
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), // Tight padding for badge
          decoration: BoxDecoration(
            color: AppColors.lightGreen,
            borderRadius: BorderRadius.circular(10), // Semi-rounded badge corners
          ),
          child: Text(
            badgeText,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: AppColors.primaryGreen,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryGreen,
        letterSpacing: -0.3,
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      description,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.normal,
        color: AppColors.greyText,
        height: 1.45,
      ),
    );
  }

  Widget _buildButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: () {
          if (badgeText == "SHIPPER") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const IdentityVerificationScreen(),
              ),
            );
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const LoginScreen(),
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.yellowGold,
          foregroundColor: AppColors.primaryGreen,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28), // Fully rounded sides like target
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centered text and icon
          children: [
            Text(
              buttonText,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryGreen, // Match text color with icons/theme
              ),
            ),
            const SizedBox(width: 8), // Gap between text and icon
            const Icon(
              Icons.arrow_forward,
              color: AppColors.primaryGreen,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}