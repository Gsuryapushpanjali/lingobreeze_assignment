import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen>
    with SingleTickerProviderStateMixin {
  final List<String> _languages = const [
    'हिन्दी',
    'English',
    'मराठी',
    'தமிழ்',
    'اردو',
    'తెలుగు',
    'ಕನ್ನಡ',
    'മലയാളം',
    'বাংলা',
  ];

  String? _selected;
  late final AnimationController _bubbleController;

  @override
  void initState() {
    super.initState();
    _bubbleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
      lowerBound: -4,
      upperBound: 4,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _bubbleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = GoogleFonts.poppins(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      color: Colors.white,
    );
    final subtitleStyle = GoogleFonts.poppins(
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: Colors.white.withOpacity(0.9),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0D2B50),
      body: SafeArea(
        child: Stack(
          children: [
            /// ---------------------------
            /// MAIN PAGE CONTENT
            /// ---------------------------
            Positioned.fill(
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  /// Mascot
                  Hero(
                    tag: 'mascot',
                    child: Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.12),
                        border: Border.all(color: Colors.white24, width: 2),
                      ),
                      child: const Center(
                        child: Text('🐸', style: TextStyle(fontSize: 38)),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text('Choose your language', style: titleStyle),
                  const SizedBox(height: 6),
                  Text('We will personalise lessons for you.',
                      style: subtitleStyle),

                  const SizedBox(height: 40),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 14,
                        alignment: WrapAlignment.center,
                        children: _languages.map((lang) {
                          final isSelected = _selected == lang;
                          return GestureDetector(
                            onTap: () => setState(() => _selected = lang),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.white24,
                                  width: 1.2,
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color:
                                              Colors.white.withOpacity(0.12),
                                          blurRadius: 12,
                                          offset: const Offset(0, 6),
                                        )
                                      ]
                                    : [],
                              ),
                              child: Text(
                                lang,
                                style: GoogleFonts.poppins(
                                  color: isSelected
                                      ? const Color(0xFF0D2B50)
                                      : Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  /// Continue Button
                  Container(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x000D2B50),
                          Color(0x330D2B50),
                          Color(0x660D2B50),
                        ],
                      ),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _selected == null ? null : () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF0D2B50),
                          disabledBackgroundColor:
                              Colors.white.withOpacity(0.12),
                          disabledForegroundColor:
                              Colors.white.withOpacity(0.45),
                          padding: const EdgeInsets.symmetric(
                              vertical: 14, horizontal: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Text(
                          _selected == null
                              ? 'Continue'
                              : 'Continue in $_selected',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          
            Positioned(
              top: 300, // moved DOWN to avoid overlapping
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _bubbleController,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _bubbleController.value),
                    child: child,
                  );
                },
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.chat_bubble_outline,
                            color: Colors.white70),
                        const SizedBox(width: 10),
                        Text(
                          'Pick any language to start',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
