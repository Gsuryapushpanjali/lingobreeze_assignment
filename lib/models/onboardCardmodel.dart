import 'dart:ui';

class OnboardCard {
  const OnboardCard({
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
