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
  static const _pageDecoration = PageDecoration(
    pageColor: AppColors.primary,
    contentMargin: EdgeInsets.zero,
    imagePadding: EdgeInsets.zero,
    titlePadding: EdgeInsets.zero,
    bodyPadding: EdgeInsets.zero,
    footerPadding: EdgeInsets.zero,
    imageFlex: 0,
    bodyFlex: 1,
  );

  // Built once in initState (not as a getter) so IntroductionScreen isn't
  // handed a fresh widget/image tree on every rebuild — that was causing
  // needless Image.network reloads and flicker whenever this widget's
  // parent rebuilt for any reason.
  late final List<PageViewModel> _pages = [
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

  bool _isFinishing = false;

  Future<void> _finishOnboarding() async {
    // Guard against double taps (e.g. fast Skip + Done) firing this twice.
    if (_isFinishing) return;
    _isFinishing = true;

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
      backgroundColor: AppColors.primary,
      body: IntroductionScreen(
        pages: _pages,
        globalBackgroundColor: AppColors.primary,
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        showSkipButton: true,
        skip: Semantics(
          button: true,
          label: 'Skip onboarding',
          child: Text(
            'Skip',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        showNextButton: true,
        next: const _CircleIconButton(
          icon: Icons.arrow_forward,
          semanticLabel: 'Next',
        ),
        showDoneButton: true,
        done: const _CircleIconButton(
          icon: Icons.check,
          semanticLabel: 'Finish onboarding',
        ),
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
  static const double _titleFontSize = 30;
  static const double _subtitleFontSize = 15;
  static const double _imageRadius = 28;
  static const double _imageAspectRatio = 1.1;
  // A darker "sky blue" (Tailwind sky-600) rather than the pastel #87CEEB —
  // the pastel version has ~1.5:1 contrast on a light background, well
  // under the ~4.5:1 needed for body text to stay readable.
  static const Color _skyBlue = Color(0xFF0284C7);

  final List<_TitleSegment> titleSegments;
  final String subtitle;
  final String imageUrl;

  const _OnboardingContent({
    required this.titleSegments,
    required this.subtitle,
    required this.imageUrl,
  });

  Widget _buildTitleAndSubtitle() {
    return Container(
      // Translucent panel behind the title/subtitle so they stay legible
      // regardless of how light or dark the gradient ends up being — a
      // fixed text color alone can't guarantee that.
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(20),
      ),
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
                        fontSize: _titleFontSize,
                        height: 1.2,
                        color: Colors.black,
                        fontWeight: segment.bold
                            ? FontWeight.w800
                            : FontWeight.w400,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: _subtitleFontSize,
              color: _skyBlue,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return Semantics(
      image: true,
      label: 'Onboarding illustration',
      child: AspectRatio(
        aspectRatio: _imageAspectRatio,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_imageRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 20,
                spreadRadius: 1,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_imageRadius),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              // Avoids a jarring cross-fade from placeholder to image once
              // bytes are already fully loaded.
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded) return child;
                return AnimatedOpacity(
                  opacity: frame == null ? 0 : 1,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  child: child,
                );
              },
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Full-bleed gradient behind the page content. NOTE: this widget is
      // handed to PageViewModel as `titleWidget`, which the
      // introduction_screen package places as a *non-flexible* child of an
      // internal Column. Non-flexible Column children are always given
      // unbounded height constraints (so the Column can measure them
      // before allocating flex space to the image/body). A fixed
      // `height: double.infinity` here previously hit that unbounded
      // constraint and threw "BoxConstraints forces an infinite height",
      // which made the whole onboarding screen render blank. Only set
      // `width: double.infinity` (the Column's width constraint is tight,
      // not unbounded) and let the height size itself to the content.
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary,
            Color.lerp(AppColors.primary, Colors.white, 0.5) ??
                AppColors.primary,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitleAndSubtitle(),
            const SizedBox(height: 28),
            _buildImage(),
          ],
        ),
      ),
    );
  }
}

/// Circular next/done button matching the reference's filled purple
/// arrow button.
class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final String semanticLabel;

  const _CircleIconButton({required this.icon, required this.semanticLabel});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Container(
        // 10px padding + 18px icon = ~38px diameter (was 14+20=48px),
        // since Row sizes the whole control bar to its tallest child.
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              // withValues replaces the deprecated withOpacity.
              color: AppColors.primary.withValues(alpha: 0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: Colors.white),
      ),
    );
  }
}
