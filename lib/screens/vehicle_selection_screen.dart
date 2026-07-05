import 'package:flutter/material.dart';
import 'match_drivers_screen.dart';

class VehicleSelectionScreen extends StatelessWidget {
  const VehicleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      _buildRouteSummaryCard(),
                      const SizedBox(height: 32),
                      const Text(
                        'Choose your fleet',
                        style: TextStyle(
                          color: Color(0xFF1A1A1A),
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Select the vehicle that best fits your cargo load.',
                        style: TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Vehicle List
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const MatchDriversScreen()),
                          );
                        },
                        child: _buildVehicleCard(
                          title: 'Mini Truck\n(1.5 Ton)',
                          maxLoad: 'Max Load: 1500kg',
                          timeAway: '10 mins away',
                          fare: 'PKR\n12,500',
                          icon: Icons.local_shipping_outlined,
                          isActive: true,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildVehicleCard(
                        title: 'Standard Truck (5 Ton)',
                        maxLoad: 'Max Load: 5000kg',
                        timeAway: '10 mins away',
                        fare: '28,000',
                        icon: Icons.local_shipping_outlined,
                        isActive: false,
                      ),
                      const SizedBox(height: 16),
                      _buildVehicleCard(
                        title: 'Heavy Duty (22-Wheeler)',
                        maxLoad: 'Max Load: 25,000kg',
                        timeAway: '10 mins away',
                        fare: '85,000',
                        icon: Icons.local_shipping_outlined,
                        isActive: false,
                      ),
                      const SizedBox(height: 16),
                      _buildVehicleCard(
                        title: 'Specialized (Cold Storage)',
                        maxLoad: 'Temperature Controlled',
                        timeAway: '12 mins away',
                        fare: '45,000',
                        icon: Icons.ac_unit,
                        isActive: false,
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, color: Color(0xFF0A4D34)),
              ),
              const SizedBox(width: 16),
              const Text(
                'Vehicle Selection',
                style: TextStyle(
                  color: Color(0xFF0A4D34),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Icon(Icons.help_outline, color: Color(0xFF757575)),
        ],
      ),
    );
  }

  Widget _buildRouteSummaryCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: 20,
            bottom: -10,
            child: Icon(
              Icons.route,
              color: const Color(0xFFE0E0E0).withValues(alpha: 0.5),
              size: 100,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    const SizedBox(height: 4),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0A4D34),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Container(
                      width: 2,
                      height: 36,
                      color: const Color(0xFFE0E0E0),
                    ),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFFBC02D), width: 2),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PICKUP',
                        style: TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Lahore, Punjab',
                        style: TextStyle(
                          color: Color(0xFF1A1A1A),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'DROP-OFF',
                        style: TextStyle(
                          color: Color(0xFF757575),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Karachi, Sindh',
                        style: TextStyle(
                          color: Color(0xFF1A1A1A),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.edit,
                    color: Color(0xFF0A4D34),
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVehicleCard({
    required String title,
    required String maxLoad,
    required String timeAway,
    required String fare,
    required IconData icon,
    required bool isActive,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: isActive
            ? Border.all(color: const Color(0xFF81C784), width: 1.5)
            : Border.all(color: const Color(0xFFF0F0F0), width: 1),
        boxShadow: [
          BoxShadow(
            color: isActive
                ? const Color(0xFF81C784).withValues(alpha: 0.1)
                : Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center, // Vertically centered asset alignment
        children: [
          // 1. Left Icon Asset Container
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFE5F4EC) : const Color(0xFFF5F5F5),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                icon,
                color: isActive ? const Color(0xFF0A4D34) : const Color(0xFF757575),
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 16),

          // 2. Center Text Details Block
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1A1A1A),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  maxLoad,
                  style: const TextStyle(
                    color: Color(0xFF757575),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                // Dynamic Status Time Pill Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5F4EC),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.access_time, color: Color(0xFF0A4D34), size: 12),
                      const SizedBox(width: 4),
                      Text(
                        timeAway,
                        style: const TextStyle(
                          color: Color(0xFF0A4D34),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 3. Right Section: Verified Status & Fare Column (Collision Fixed)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Checkmark takes top spot if active, otherwise placeholders keep height balanced
              isActive
                  ? const Icon(Icons.check_circle, color: Color(0xFF0A4D34), size: 18)
                  : const SizedBox(height: 18),
              const SizedBox(height: 4),
              const Text(
                'EST. FARE',
                style: TextStyle(
                  color: Color(0xFF757575),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              Text(
                'PKR',
                style: TextStyle(
                  color: isActive ? const Color(0xFFD97706) : const Color(0xFFB07D2B),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                ),
              ),
              Text(
                fare,
                style: TextStyle(
                  color: isActive ? const Color(0xFFD97706) : const Color(0xFFB07D2B),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}