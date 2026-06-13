// widgets/footer.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../AppProvider/app_provider.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;
    final appProvider = Provider.of<AppProvider>(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          children: [
            FadeInUp(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: const LinearGradient(
                                  colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                                ),
                              ),
                              child: const Icon(Icons.flash_on, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "Appzenix",
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "Building innovative digital solutions\nthat drive business growth and success.",
                          style: GoogleFonts.montserrat(
                            color: Colors.white60,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            _buildSocialIcon(FontAwesomeIcons.linkedin),
                            const SizedBox(width: 15),
                            _buildSocialIcon(FontAwesomeIcons.twitter),
                            const SizedBox(width: 15),
                            _buildSocialIcon(FontAwesomeIcons.github),
                            const SizedBox(width: 15),
                            _buildSocialIcon(FontAwesomeIcons.dribbble),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 40),

                  Expanded(
                    child: _buildFooterColumn(
                      title: "Quick Links",
                      links: ["Home", "Services", "Portfolio", "Contact"],
                    ),
                  ),

                  Expanded(
                    child: _buildFooterColumn(
                      title: "Services",
                      links: ["Web Development", "Mobile Apps", "UI/UX Design", "Cloud Solutions"],
                    ),
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Newsletter",
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          "Subscribe to get updates on our latest offers!",
                          style: GoogleFonts.montserrat(
                            color: Colors.white60,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                style: const TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: "Your email address",
                                  hintStyle: GoogleFonts.montserrat(color: Colors.white38),
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.05),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.send, color: Colors.white, size: 20),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            FadeInUp(
              delay: const Duration(milliseconds: 200),
              child: Divider(color: Colors.white.withOpacity(0.1)),
            ),

            const SizedBox(height: 20),

            FadeInUp(
              delay: const Duration(milliseconds: 300),
              child: Text(
                "© 2025 Appzenix. All rights reserved. | Privacy Policy | Terms of Service",
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterColumn({required String title, required List<String> links}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 15),
        ...links.map((link) => Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: GestureDetector(
            onTap: () {},
            child: Text(
              link,
              style: GoogleFonts.montserrat(
                color: Colors.white60,
                fontSize: 14,
              ),
            ),
          ),
        )),
      ],
    );
  }

  Widget _buildSocialIcon(dynamic icon) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.05),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: FaIcon(icon, color: Colors.white70, size: 18),
      ),
    );
  }
}