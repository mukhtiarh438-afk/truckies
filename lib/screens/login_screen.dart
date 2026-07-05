import 'package:flutter/material.dart';
import 'identity_verification_screen.dart';
import 'role_selection_screen.dart'; // Import to reuse AppColors

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late List<FocusNode> _focusNodes;
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _focusNodes = List.generate(4, (index) => FocusNode());
    _controllers = List.generate(4, (index) => TextEditingController());
  }

  @override
  void dispose() {
    for (var node in _focusNodes) {
      node.dispose();
    }
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: Stack(
        children: [
          // Top-right background decorative pattern
          _buildBackgroundPattern(),

          // Main screen content
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: IntrinsicHeight(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 24),
                            _buildLogo(context),
                            const SizedBox(height: 36),
                            _buildHeading(),
                            const SizedBox(height: 32),
                            _buildPhoneField(),
                            const SizedBox(height: 24),
                            _buildVerificationSection(),
                            const SizedBox(height: 32),
                            _buildContinueButton(context),
                            const Spacer(),
                            const SizedBox(height: 40),
                            _buildFooter(context),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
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
      right: -size * 0.35, // Hide about 35% of the width from the right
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

  Widget _buildLogo(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryGreen),
          onPressed: () => Navigator.pop(context),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        const SizedBox(width: 8),
        Container(
          width: 36,
          height: 36,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: AppColors.primaryGreen,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Image.asset(
            'assets/images/app_icon_of_truckies/img.png',
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          "Truckies",
          style: TextStyle(
            fontSize: 20,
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
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: AppColors.headingBlack,
            height: 1.1,
            letterSpacing: -0.5,
          ),
        ),
        const Text(
          "Back Partner",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryGreen,
            height: 1.1,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          "Enter your phone number to manage your fleet and shipments.",
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.normal,
            color: AppColors.greyText,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "PHONE NUMBER",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
            color: AppColors.greyText,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE0E0E0), width: 1.0),
          ),
          child: const TextField(
            keyboardType: TextInputType.phone,
            style: TextStyle(
              fontSize: 15,
              color: AppColors.headingBlack,
            ),
            decoration: InputDecoration(
              hintText: "+1 (555) 000-0000",
              hintStyle: TextStyle(
                color: Color(0xFFB0B0B0),
                fontSize: 15,
              ),
              prefixIcon: Icon(
                Icons.phone_iphone_outlined,
                color: Color(0xFFB0B0B0),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVerificationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "VERIFICATION CODE",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.0,
                color: AppColors.greyText,
              ),
            ),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Resending verification code..."),
                    backgroundColor: AppColors.primaryGreen,
                  ),
                );
              },
              child: const Text(
                "Resend code",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.yellowGold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(4, (index) => _buildOtpBox(index)),
        ),
      ],
    );
  }

  Widget _buildOtpBox(int index) {
    return Container(
      width: 64,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x04000000), // Soft subtle shadow as per design
            blurRadius: 24,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.headingBlack,
        ),
        decoration: const InputDecoration(
          counterText: "",
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 3) {
              _focusNodes[index + 1].requestFocus();
            } else {
              _focusNodes[index].unfocus();
            }
          } else {
            if (index > 0) {
              _focusNodes[index - 1].requestFocus();
            }
          }
        },
      ),
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>  IdentityVerificationScreen(),
            ),
          );
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Verifying your details..."),
              backgroundColor: AppColors.primaryGreen,
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.yellowGold,
          foregroundColor: AppColors.primaryGreen,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // Rounded rectangle
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "Continue",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.headingBlack,
              ),
            ),
            SizedBox(width: 5,),



            Icon(
              Icons.arrow_forward,
              color: AppColors.headingBlack,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Opening account registration flow..."),
                backgroundColor: AppColors.primaryGreen,
              ),
            );
          },
          child: RichText(
            text: const TextSpan(
              style: TextStyle(
                fontSize: 14,
              ),
              children: [
                TextSpan(
                  text: "New to Truckies? ",
                  style: TextStyle(
                    color: AppColors.greyText,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                TextSpan(
                  text: "Create an account",
                  style: TextStyle(
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
