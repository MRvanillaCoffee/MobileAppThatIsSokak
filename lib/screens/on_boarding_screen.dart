import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../constants/app_colors.dart';
import 'main_screen.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageDecoration _pageDecoration = const PageDecoration(
    pageColor: Colors.white,
    contentMargin: EdgeInsets.zero,
    imagePadding: EdgeInsets.zero,
    titlePadding: EdgeInsets.zero,
    bodyPadding: EdgeInsets.zero,
    footerPadding: EdgeInsets.zero,
    imageFlex: 0,
    bodyFlex: 1,
  );

  List<PageViewModel> get pages => [
        PageViewModel(
          titleWidget: _OnboardingContent(
            titleSegments: const [
              _TitleSegment('Discover '),
              _TitleSegment('Instruments ', bold: true),
              _TitleSegment('Built For '),
              _TitleSegment('Every Player', bold: true),
            ],
            subtitle:
                'From electric to acoustic, explore gear picked for your style.',
            imageUrl:
                'https://images.unsplash.com/photo-1556449895-a33c9dba33dd?q=80&w=800&auto=format&fit=crop',
          ),
          bodyWidget: const SizedBox.shrink(),
          image: const SizedBox.shrink(),
          decoration: _pageDecoration,
        ),
        PageViewModel(
          titleWidget: _OnboardingContent(
            titleSegments: const [
              _TitleSegment('Shop '),
              _TitleSegment('Smart ', bold: true),
              _TitleSegment('With Curated '),
              _TitleSegment('Collections', bold: true),
            ],
            subtitle:
                'Browse categories, compare gear, and find exactly what fits.',
            imageUrl:
                'https://images.unsplash.com/photo-1516924962500-2b4b3b99ea02?q=80&w=800&auto=format&fit=crop',
          ),
          bodyWidget: const SizedBox.shrink(),
          image: const SizedBox.shrink(),
          decoration: _pageDecoration,
        ),
        PageViewModel(
          titleWidget: _OnboardingContent(
            titleSegments: const [
              _TitleSegment('Stay '),
              _TitleSegment('Inspired ', bold: true),
              _TitleSegment('And Keep '),
              _TitleSegment('Playing', bold: true),
            ],
            subtitle:
                'Get new arrivals, exclusive deals, and playing tips delivered to you.',
            imageUrl:
                'https://images.unsplash.com/photo-1525201548942-d8732f6617a0?q=80&w=800&auto=format&fit=crop',
          ),
          bodyWidget: const SizedBox.shrink(),
          image: const SizedBox.shrink(),
          decoration: _pageDecoration,
        ),
      ];

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IntroductionScreen(
        pages: pages,
        globalBackgroundColor: Colors.white,
        // Equal size + activeSize turns the dots into flat, uniform
        // segments (a stand-in for the reference's segmented bar,
        // since DotsDecorator only supports circle/rect "dots", not
        // a true continuous progress track).
        dotsDecorator: DotsDecorator(
          size: const Size(22, 4),
          activeSize: const Size(22, 4),
          color: Colors.grey.shade300,
          activeColor: Colors.black,
          spacing: const EdgeInsets.symmetric(horizontal: 3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        showSkipButton: true,
        skip: const Text(
          'Skip',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        showNextButton: true,
        next: const _CircleIconButton(icon: Icons.arrow_forward),
        showDoneButton: true,
        done: const _CircleIconButton(icon: Icons.check),
        controlsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
        curve: Curves.easeOutCubic,
        onSkip: _finishOnboarding,
        onDone: _finishOnboarding,
      ),
    );
  }
}

class _TitleSegment {
  final String text;
  final bool bold;

  const _TitleSegment(this.text, {this.bold = false});
}

/// Full page content (title + subtitle + image) passed in as a single
/// titleWidget, since PageViewModel's plain `title` string can't mix
/// bold and regular weight within one line.
class _OnboardingContent extends StatelessWidget {
  final List<_TitleSegment> titleSegments;
  final String subtitle;
  final String imageUrl;

  const _OnboardingContent({
    required this.titleSegments,
    required this.subtitle,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: titleSegments
                  .map(
                    (segment) => TextSpan(
                      text: segment.text,
                      style: TextStyle(
                        fontSize: 30,
                        height: 1.2,
                        color: Colors.black,
                        fontWeight:
                            segment.bold ? FontWeight.w800 : FontWeight.w400,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 28),
          AspectRatio(
            aspectRatio: 1.1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    color: Colors.grey.shade100,
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade100,
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 40,
                      color: Colors.black26,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Circular next/done button matching the reference's filled purple
/// arrow button.
class _CircleIconButton extends StatelessWidget {
  final IconData icon;

  const _CircleIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, size: 20, color: Colors.white),
    );
  }
}
