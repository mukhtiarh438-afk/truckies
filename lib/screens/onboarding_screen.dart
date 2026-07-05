import 'package:flutter/material.dart';
import 'role_selection_screen.dart';

class OnboardingPageData {
  final String imagePath;
  final String title;
  final String description;
  final String badgeTitle;
  final String badgeSubtitle;
  final IconData badgeIcon;
  final Color badgeIconBgColor;

  const OnboardingPageData({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.badgeTitle,
    required this.badgeSubtitle,
    required this.badgeIcon,
    required this.badgeIconBgColor,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPageData> _pages = const [
    OnboardingPageData(
      imagePath: 'assets/images/onboard_screen/onboard_img_1.png',
      title: "Book Trucks Easily",
      description: "Find reliable drivers for your cargo anytime, anywhere.",
      badgeTitle: "LIVE FLEET",
      badgeSubtitle: "2,480+ Active Carriers",
      badgeIcon: Icons.local_shipping,
      badgeIconBgColor: Color(0xFFFF7A1A),
    ),
    OnboardingPageData(
      imagePath: 'assets/images/onboard_screen/onboard_img_2.png',
      title: "Real Time Tracking",
      description: "Monitor your shipments every step of the way with precision GPS and live status updates.",
      badgeTitle: "LIVE TRACKING",
      badgeSubtitle: "100% BACKGROUND CHECKED",
      badgeIcon: Icons.verified_user,
      badgeIconBgColor: Color(0xFFE5A93C),
    ),
    OnboardingPageData(
      imagePath: 'assets/images/onboard_screen/onboard_img_3.png',
      title: "Verified Drivers",
      description: "Every driver in our fleet is background checked for your peace of mind.",
      badgeTitle: "SECURE FLEET",
      badgeSubtitle: "100% BACKGROUND CHECKED",
      badgeIcon: Icons.verified_user,
      badgeIconBgColor: Color(0xFFE5A93C),
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _onNextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to Role Selection Screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const RoleSelectionScreen()),
      );
    }
  }

  void _onSkip() {
    // Skip goes directly to Role Selection Screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const RoleSelectionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Color(0xFFFAF8F6);
    const Color primaryGreen = Color(0xFF0B4D3B);
    const Color orange = Color(0xFFFF7A1A);
    const Color lightGrey = Color(0xFFD8D8D8);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Section (Static)
              Row(
                children: [
                  const Text(
                    "TRUCKIES",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: primaryGreen,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _onSkip,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.black54,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      "SKIP",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Scrollable Page Content (Image + Card + Headings)
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  itemCount: _pages.length,
                  itemBuilder: (context, index) {
                    final page = _pages[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 2 & 3. Rounded Card & Stacked Overlay Badge
                        Container(
                          width: double.infinity,
                          height: 340,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(32),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0F000000),
                                blurRadius: 25,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(14),
                          child: Stack(
                            children: [
                              // Image
                              Positioned.fill(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(28),
                                  child: Image.asset(
                                    page.imagePath,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              // Dynamic Float Card Badge Overlay
                              Positioned(
                                left: 20,
                                right: 20,
                                bottom: 16,
                                child: Container(
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF4A4A4A),
                                    borderRadius: BorderRadius.circular(35),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x42000000),
                                        blurRadius: 18,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 20,
                                        backgroundColor: page.badgeIconBgColor,
                                        child: Icon(
                                          page.badgeIcon,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              page.badgeTitle,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                letterSpacing: 1.5,
                                                color: Colors.white70,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              page.badgeSubtitle,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 30),

                        // 4. Page Indicator (Indented for matching the design layout inside content Column)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List.generate(_pages.length, (dotIndex) {
                            final bool isActive = dotIndex == _currentPage;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.only(right: 6),
                              width: isActive ? 30 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: isActive ? primaryGreen : lightGrey,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 25),

                        // 5. Heading
                        Text(
                          page.title,
                          style: const TextStyle(
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                            color: primaryGreen,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // 6. Description
                        Text(
                          page.description,
                          maxLines: 2,
                          style: const TextStyle(
                            fontSize: 18,
                            color: Color(0xFF6E6E6E),
                            height: 1.3,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // 7. Continue Button (Static)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onNextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Continue",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 8. Bottom Gesture Indicator (Static)
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: lightGrey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
