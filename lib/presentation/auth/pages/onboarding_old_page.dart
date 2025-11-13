import 'package:flutter/material.dart';
import 'package:flutter_jagoan_laundry_app/core/assets/assets.gen.dart';
import 'package:flutter_jagoan_laundry_app/core/components/buttons.dart';
import 'package:flutter_jagoan_laundry_app/core/components/spaces.dart';
import 'package:flutter_jagoan_laundry_app/core/constants/colors.dart';
import 'package:flutter_jagoan_laundry_app/core/extensions/build_context_ext.dart';
import 'package:flutter_jagoan_laundry_app/presentation/auth/pages/login_page.dart';

class OnboardingOldPage extends StatefulWidget {
  const OnboardingOldPage({super.key});

  @override
  State<OnboardingOldPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingOldPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingContent> _contents = [
    OnboardingContent(
      title: "Kami disini untuk anda!",
      image: Assets.images.baju.path,
    ),
    OnboardingContent(
      title: "Layanan Laundry Terpercaya",
      image: Assets.images.baju.path,
    ),
    OnboardingContent(
      title: "Kualitas Terjamin",
      image: Assets.images.baju.path,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Logo
            Padding(
              padding: const EdgeInsets.only(top: 30.0, bottom: 24.0),
              child: Image.asset(Assets.images.jagoanlaundry3.path, height: 84),
            ),

            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (int page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                itemCount: _contents.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Gambar
                        Container(
                          height: context.deviceHeight * 0.4,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Image.asset(
                            _contents[index].image,
                            fit: BoxFit.contain,
                          ),
                        ),

                        SpaceHeight(10),

                        // Title
                        Text(
                          _contents[index].title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textBlack,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Dots Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _contents.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.primary
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  SizedBox(
                    width: context.deviceWidth * 0.5,
                    height: 48,
                    child: Button.filled(
                      label: _currentPage == _contents.length - 1
                          ? "Buat Akun"
                          : "Lanjut",
                      onPressed: () {
                        if (_currentPage == _contents.length - 1) {
                          context.push(LoginPage());
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                    ),
                  ),

                  SpaceHeight(10),
                  InkWell(
                    onTap: () {
                      context.push(LoginPage());
                    },
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        children: [
                          const TextSpan(text: 'Sudah punya akun? '),
                          TextSpan(
                            text: 'Masuk',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingContent {
  final String title;
  final String image;

  OnboardingContent({required this.title, required this.image});
}
