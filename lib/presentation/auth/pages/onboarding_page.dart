import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../data/service/auth_service.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController _pageController;
  int _currentPage = 0;
  final AuthService _authService = AuthService();

  final List<OnboardingData> _onboardingData = [
    OnboardingData(
      image: 'assets/images/WashingMachine.png',
      title: 'Laundry Berkualitas',
      subtitle:
          'Percayakan cucian Anda pada layanan laundry terpercaya dengan teknologi modern',
    ),
    OnboardingData(
      image: 'assets/images/baju.png',
      title: 'Perawatan Pakaian Terbaik',
      subtitle:
          'Pakaian Anda akan dirawat dengan baik menggunakan deterjen berkualitas premium',
    ),
    OnboardingData(
      image: 'assets/images/avatar.png',
      title: 'Layanan Profesional',
      subtitle:
          'Tim profesional kami siap melayani kebutuhan laundry Anda dengan cepat dan tepat',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top logo
            const SizedBox(height: 40),
            Image.asset(
              'assets/images/jagoanlaundry 3.png',
              height: screenHeight * 0.08, // 8% of screen height
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 40),

            // PageView for slides
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        // Main image
                        Expanded(
                          flex: 2,
                          child: Container(
                            width: screenWidth * 0.7, // 70% of screen width
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.grey.shade50,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Image.asset(
                                _onboardingData[index].image,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),

                        // Title
                        Text(
                          _onboardingData[index].title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),

                        // Subtitle
                        Expanded(
                          child: Text(
                            _onboardingData[index].subtitle,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade600,
                              height: 1.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom section
            Expanded(
              child: Column(
                children: [
                  // Dots indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _onboardingData.length,
                      (index) => _buildDot(index == _currentPage),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Navigation buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        // Skip button (only show if not last page)
                        if (_currentPage < _onboardingData.length - 1)
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                _completeOnboarding('/login');
                              },
                              child: Text(
                                'Skip',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),

                        // Next/Get Started button
                        Expanded(
                          flex: _currentPage == _onboardingData.length - 1
                              ? 1
                              : 2,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              elevation: 2,
                            ),
                            onPressed: () {
                              if (_currentPage == _onboardingData.length - 1) {
                                // Last page - mark onboarding as shown and go to register
                                _completeOnboarding('/register');
                              } else {
                                // Next page
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                            child: Text(
                              _currentPage == _onboardingData.length - 1
                                  ? 'Get Started'
                                  : 'Next',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Login link (only show on last page)
                  if (_currentPage == _onboardingData.length - 1) ...[
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        _completeOnboarding('/login');
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style: const TextStyle(color: Colors.black),
                          children: [
                            TextSpan(
                              text: "Sign In",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 24 : 10,
      height: 10,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  Future<void> _completeOnboarding(String route) async {
    // Mark onboarding as shown
    await _authService.setOnboardingShown();

    if (mounted) {
      Navigator.pushReplacementNamed(context, route);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _authService.dispose();
    super.dispose();
  }
}

class OnboardingData {
  final String image;
  final String title;
  final String subtitle;

  OnboardingData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
