import 'package:flutter/material.dart';
import 'dart:math';

import 'package:truckies/screens/home_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0B3D2E), size: 24),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xFF0B3D2E),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              
              // Photo Upload Section
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        CustomPaint(
                          painter: DashedCirclePainter(
                            color: const Color(0xFFC4C4C4), 
                            strokeWidth: 2,
                            dashSize: 6,
                            gapSize: 6,
                          ),
                          child: Container(
                            width: 136,
                            height: 136,
                            padding: const EdgeInsets.all(4), // Space between dash and inner circle
                            child: Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFF0EEEC),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  color: Color(0xFF9E9E9E),
                                  size: 34,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFF0B3D2E),
                              border: Border.all(color: Colors.white, width: 2.5),
                            ),
                            child: const Center(
                              child: Icon(Icons.add, color: Colors.white, size: 20),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Upload Photo',
                      style: TextStyle(
                        color: Color(0xFF0B3D2E),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              
              const Text(
                'Personal Information',
                style: TextStyle(
                  color: Color(0xFF0B3D2E),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 20),

              _buildInputField(
                label: 'FULL NAME',
                hint: 'e.g. Johnathan Miller',
              ),

              _buildInputField(
                label: 'EMAIL ADDRESS',
                hint: 'j.miller@logistics.com',
                trailing: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF2E7D5B),
                  ),
                  child: const Center(
                    child: Icon(Icons.check, color: Colors.white, size: 16),
                  ),
                ),
              ),

              _buildInputField(
                label: 'PROVINCE',
                hint: 'Melbourne, VIC',
                isDropdown: true,
              ),

              _buildInputField(
                label: 'CITY',
                hint: 'Melbourne, VIC',
                isDropdown: true,
              ),

              const SizedBox(height: 4),
              
              // Info Box
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDEBE8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.gpp_good_outlined, 
                      color: Color(0xFF0B3D2E),
                      size: 20,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Your information is securely encrypted and only shared with verified transport partners during active shipments.',
                        style: TextStyle(
                          color: Color(0xFF5A5A5A),
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1, thickness: 1, color: Color(0xFFEBEBEB)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(),));

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF5B841),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Continue',
                        style: TextStyle(
                          color: Color(0xFF1A1A1A),
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward,
                        color: Color(0xFF1A1A1A),
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    Widget? trailing,
    bool isDropdown = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF6B6B6B),
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 20),
              Expanded(
                child: TextField(
                  readOnly: isDropdown,
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: const TextStyle(
                      color: Color(0xFFB0B0B0),
                      fontSize: 15,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              if (trailing != null) ...[
                trailing,
                const SizedBox(width: 16),
              ] else if (isDropdown) ...[
                const Icon(Icons.keyboard_arrow_down, color: Color(0xFF9E9E9E)),
                const SizedBox(width: 16),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class DashedCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashSize;
  final double gapSize;

  DashedCirclePainter({
    required this.color,
    this.strokeWidth = 2.0,
    this.dashSize = 5.0,
    this.gapSize = 5.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final double radius = min(size.width / 2, size.height / 2);
    final Offset center = Offset(size.width / 2, size.height / 2);

    final double circumference = 2 * pi * radius;
    final int dashCount = (circumference / (dashSize + gapSize)).floor();
    final double adjustedDashLength = circumference / dashCount * (dashSize / (dashSize + gapSize));
    final double adjustedGapLength = circumference / dashCount * (gapSize / (dashSize + gapSize));

    for (int i = 0; i < dashCount; i++) {
      final double startAngle = (i * (adjustedDashLength + adjustedGapLength)) / radius;
      final double sweepAngle = adjustedDashLength / radius;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant DashedCirclePainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashSize != dashSize ||
        oldDelegate.gapSize != gapSize;
  }
}
