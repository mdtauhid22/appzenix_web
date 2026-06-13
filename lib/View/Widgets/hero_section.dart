// widgets/hero_section.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../AppProvider/app_provider.dart';
import '../widgets/quote_form_dialog.dart';

class HeroSection extends StatelessWidget {
  final GlobalKey sectionKey;

  const HeroSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final appProvider = Provider.of<AppProvider>(context);

    return Container(
      key: sectionKey,
      height: 750,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeInUp(
                      duration: const Duration(milliseconds: 600),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.green,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.withOpacity(0.5),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Innovative Software Agency",
                              style: GoogleFonts.montserrat(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    FadeInUp(
                      delay: const Duration(milliseconds: 200),
                      child: Text(
                        "Transform Your\nBusiness With",
                        style: GoogleFonts.montserrat(
                          fontSize: isMobile ? 36 : 52,
                          height: 1.2,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    FadeInUp(
                      delay: const Duration(milliseconds: 300),
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                        ).createShader(bounds),
                        child: Text(
                          "Cutting-Edge Technology",
                          style: GoogleFonts.montserrat(
                            fontSize: isMobile ? 36 : 52,
                            height: 1.2,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    FadeInUp(
                      delay: const Duration(milliseconds: 400),
                      child: Text(
                        "We build powerful digital solutions that drive growth,\ninnovation, and success for modern businesses.",
                        style: GoogleFonts.montserrat(
                          fontSize: 16,
                          color: Colors.white60,
                          height: 1.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    FadeInUp(
                      delay: const Duration(milliseconds: 500),
                      child: Wrap(
                        spacing: 20,
                        runSpacing: 15,
                        children: [
                          _buildStatItem(
                            icon: FontAwesomeIcons.code,
                            value: "${appProvider.statistics['projects']}+",
                            label: "Projects",
                          ),
                          _buildStatItem(
                            icon: FontAwesomeIcons.users,
                            value: "${appProvider.statistics['clients']}+",
                            label: "Happy Clients",
                          ),
                          _buildStatItem(
                            icon: FontAwesomeIcons.globe,
                            value: "${appProvider.statistics['countries']}+",
                            label: "Countries",
                          ),
                          _buildStatItem(
                            icon: FontAwesomeIcons.calendar,
                            value: "${appProvider.statistics['experience']}+",
                            label: "Years Experience",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    FadeInUp(
                      delay: const Duration(milliseconds: 600),
                      child: Row(
                        children: [
                          _buildCTAButton(
                            text: "Start Your Project",
                            onPressed: () => showDialog(
                              context: context,
                              builder: (_) => const QuoteFormDialog(),
                            ),
                            isPrimary: true,
                          ),
                          const SizedBox(width: 20),
                          _buildCTAButton(
                            text: "View Portfolio",
                            onPressed: () {},
                            isPrimary: false,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              if (!isMobile)
                Expanded(
                  child: FadeInRight(
                    delay: const Duration(milliseconds: 400),
                    child: _buildHeroImage(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem({required dynamic icon, required String value, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.03),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.blueAccent, size: 20),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.montserrat(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCTAButton({required String text, required VoidCallback onPressed, required bool isPrimary}) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            gradient: isPrimary
                ? const LinearGradient(
              colors: [Color(0xff00C6FF), Color(0xff0072FF)],
            )
                : null,
            color: isPrimary ? null : Colors.white.withOpacity(0.05),
            border: Border.all(
              color: isPrimary ? Colors.transparent : Colors.white.withOpacity(0.1),
            ),
            boxShadow: isPrimary
                ? [
              BoxShadow(
                color: Colors.blue.withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ]
                : [],
          ),
          child: Text(
            text,
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroImage() {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1000),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Container(
            height: 500,
            width: 500,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              gradient: LinearGradient(
                colors: [
                  Colors.blue.withOpacity(0.2),
                  Colors.purple.withOpacity(0.1),
                ],
              ),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                ...List.generate(3, (index) {
                  return _buildGlowCircle(150 + index * 80, index);
                }),
                Container(
                  margin: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    color: Colors.white.withOpacity(0.03),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: Image.asset(
                      "assets/images/apzenix.png",
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 400,
                          color: Colors.grey[800],
                          child: const Center(
                            child: Icon(Icons.image, size: 100, color: Colors.white54),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGlowCircle(double size, int index) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: 2 * 3.14159),
      duration: Duration(seconds: 5 + index * 2),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(sin(value) * 20, cos(value) * 20),
          child: Container(
            height: size,
            width: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue.withOpacity(0.05),
              boxShadow: [
                BoxShadow(
                  blurRadius: 40,
                  color: Colors.blue.withOpacity(0.2),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}