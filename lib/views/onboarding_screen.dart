import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'language_screen.dart';
import '../widgets/wave_clipper.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _ctaPulse;
  late final AnimationController _floatController;
  int _currentPage = 0;
  bool _showJourneyCard = false;

  final List<_OnboardCard> _pages = [
    _OnboardCard(
      title: 'AHOY!',
      subtitle: 'Welcome aboard!',
      description:
          'Learn language as you sail through islands of adventure!',
      footerLabel: 'HOPPIE',
      accent: const Color(0xFF7ED957),
      secondary: const Color(0xFF0D2B50),
      emoji: '🐸',
    ),
    _OnboardCard(
      title: 'FOCUS!',
      subtitle: 'Your Mind!',
      description:
          'Master words, unlock treasures and level up your journey.',
      footerLabel: 'MOKSH',
      accent: const Color(0xFFEE9C46),
      secondary: const Color(0xFF0D2B50),
      emoji: '🧘',
    ),
    _OnboardCard(
      title: 'PREPARE!',
      subtitle: 'For the Quest!',
      description:
          'Face tougher challenges, earn rare rewards & rise as a true language warrior.',
      footerLabel: 'CAPTAIN',
      accent: const Color(0xFF0DB6C4),
      secondary: const Color(0xFF0D2B50),
      emoji: '🧭',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _ctaPulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
      lowerBound: 0.92,
      upperBound: 1.04,
    )..repeat(reverse: true);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _ctaPulse.dispose();
    _floatController.dispose();
    super.dispose();
  }

  Future<void> _handleNext() async {
    if (_currentPage < _pages.length - 1) {
      await _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    } else {
      setState(() => _showJourneyCard = true);
    }
  }

  void _handleSkip() {
    setState(() => _showJourneyCard = true);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF0D2B50),
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              physics: const BouncingScrollPhysics(),
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                final card = _pages[index];
                return _OnboardSlide(
                  data: card,
                  floatAnimation: Tween(begin: -8.0, end: 8.0)
                      .animate(CurvedAnimation(
                    parent: _floatController,
                    curve: Curves.easeInOut,
                  )),
                );
              },
            ),
            Positioned(
              left: 24,
              right: 24,
              bottom: 160,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: _pages.length,
                    effect: const ExpandingDotsEffect(
                      dotColor: Color(0xFF335070),
                      activeDotColor: Colors.white,
                      dotHeight: 8,
                      dotWidth: 10,
                      expansionFactor: 3,
                      spacing: 8,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SizedBox(
                height: size.height * 0.26,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeOut,
                      left: -24,
                      right: -24,
                      bottom: -12,
                      child: ClipPath(
                        clipper: WaveClipper(),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 450),
                          curve: Curves.easeOut,
                          height: size.height * 0.28,
                          color: _pages[_currentPage].accent,
                        ),
                      ),
                    ),
                    ScaleTransition(
                      scale: _ctaPulse,
                      child: GestureDetector(
                        onTap: _handleNext,
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.18),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.arrow_forward_rounded,
                              color: Color(0xFF0D2B50)),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 20,
                      bottom: 18,
                      child: TextButton(
                        onPressed: _handleSkip,
                        child: Text(
                          'Skip',
                          style: GoogleFonts.poppins(
                            color: Colors.white.withOpacity(0.8),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 24,
              top: 12,
              child: IconButton(
                onPressed: _handleSkip,
                icon: const Icon(Icons.close, color: Colors.white70),
              ),
            ),
            if (_showJourneyCard)
              _JourneyOverlay(
                accent: _pages.last.accent,
                onClose: () => setState(() => _showJourneyCard = false),
                onStart: () {
                  setState(() => _showJourneyCard = false);
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) =>
                          const LanguageScreen(),
                      transitionsBuilder:
                          (context, animation, secondaryAnimation, child) {
                        final tween = Tween(begin: 0.95, end: 1.0)
                            .chain(CurveTween(curve: Curves.easeOut));
                        return FadeTransition(
                          opacity: animation,
                          child: ScaleTransition(
                            scale: animation.drive(tween),
                            child: child,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _OnboardSlide extends StatelessWidget {
  const _OnboardSlide({
    required this.data,
    required this.floatAnimation,
  });

  final _OnboardCard data;
  final Animation<double> floatAnimation;

  @override
  Widget build(BuildContext context) {
    final titleStyle = GoogleFonts.poppins(
      fontSize: 36,
      fontWeight: FontWeight.w800,
      color: Colors.white,
      letterSpacing: 1.2,
    );
    final subtitleStyle = GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    );
    final descStyle = GoogleFonts.poppins(
      fontSize: 16,
      height: 1.5,
      fontWeight: FontWeight.w400,
      color: Colors.white.withOpacity(0.9),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 32),
          Text(data.title, style: titleStyle, textAlign: TextAlign.center),
          const SizedBox(height: 4),
          Text(data.subtitle, style: subtitleStyle, textAlign: TextAlign.center),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(data.description,
                style: descStyle, textAlign: TextAlign.center),
          ),
          const SizedBox(height: 32),
          AnimatedBuilder(
            animation: floatAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, floatAnimation.value),
                child: child,
              );
            },
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.08),
                    Colors.white.withOpacity(0.02),
                  ],
                ),
              ),
              child: Center(
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: data.accent.withOpacity(0.35),
                        blurRadius: 18,
                        spreadRadius: 6,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      data.emoji,
                      style: const TextStyle(fontSize: 84),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Text(
            data.footerLabel,
            style: GoogleFonts.poppins(
              fontSize: 16,
              letterSpacing: 3,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const Spacer(),
        ],
      ),
    ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.06, end: 0);
  }
}

class _JourneyOverlay extends StatelessWidget {
  const _JourneyOverlay({
    required this.accent,
    required this.onClose,
    required this.onStart,
  });

  final Color accent;
  final VoidCallback onClose;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.35),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Material(
              color: const Color(0xFF0D2B50),
              borderRadius: BorderRadius.circular(28),
              elevation: 12,
              child: Stack(
                children: [
                  Positioned(
                    top: 12,
                    right: 12,
                    child: IconButton(
                      onPressed: onClose,
                      icon: const Icon(Icons.close, color: Colors.white70),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'JOURNEY!',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Awaits!',
                          style: GoogleFonts.poppins(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Hero(
                          tag: 'mascot',
                          child: Container(
                            width: 170,
                            height: 170,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: accent.withOpacity(0.35),
                                  blurRadius: 18,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                              border: Border.all(
                                color: Colors.white.withOpacity(0.12),
                                width: 6,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '🐸',
                                style: const TextStyle(fontSize: 80),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'LingoBreeze',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(height: 22),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: const Color(0xFF0D2B50),
                              padding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 18,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: onStart,
                            child: Text(
                              'Let’s Get Started',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().scale(
                  duration: 320.ms,
                  curve: Curves.easeOutBack,
                  begin: const Offset(0.9, 0.9),
                  end: const Offset(1, 1),
                ),
          ),
        ),
      ),
    );
  }
}

class _OnboardCard {
  const _OnboardCard({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.footerLabel,
    required this.accent,
    required this.secondary,
    required this.emoji,
  });

  final String title;
  final String subtitle;
  final String description;
  final String footerLabel;
  final Color accent;
  final Color secondary;
  final String emoji;
}

