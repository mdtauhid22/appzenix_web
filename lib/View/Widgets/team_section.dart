// widgets/team_section.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../AppProvider/app_provider.dart';

class TeamSection extends StatelessWidget {
  const TeamSection({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
      color: Colors.black.withOpacity(0.2),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          children: [
            FadeInUp(
              child: Text(
                "Meet Our Team",
                style: GoogleFonts.montserrat(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -1,
                ),
              ),
            ),

            const SizedBox(height: 20),

            FadeInUp(
              delay: const Duration(milliseconds: 100),
              child: Text(
                "The passionate experts behind our success",
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  color: Colors.white60,
                  fontSize: 18,
                ),
              ),
            ),

            const SizedBox(height: 60),

            FadeInUp(
              delay: const Duration(milliseconds: 200),
              child: Wrap(
                spacing: 40,
                runSpacing: 40,
                alignment: WrapAlignment.center,
                children: appProvider.teamMembers.map((member) {
                  return _buildTeamCard(member);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamCard(dynamic member) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: StatefulBuilder(
        builder: (context, setState) {
          bool isHovered = false;

          return SizedBox(
            width: 320,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              transform: Matrix4.identity()..translate(0.0, isHovered ? -10 : 0),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: isHovered ? 5 : 0,
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 100,
                          backgroundImage: AssetImage(member.imageUrl),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isHovered ? Colors.blueAccent : Colors.transparent,
                                width: 3,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Social Links Overlay
                      if (isHovered)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.black.withOpacity(0.7),
                            ),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: member.socialLinks.entries.map<Widget>((entry) {
                                  return IconButton(
                                    onPressed: () {
                                      // Launch social link
                                    },
                                    icon: FaIcon(
                                      entry.key == 'linkedin' ? FontAwesomeIcons.linkedin :
                                      entry.key == 'twitter' ? FontAwesomeIcons.twitter :
                                      entry.key == 'github' ? FontAwesomeIcons.github :
                                      FontAwesomeIcons.dribbble,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Text(
                    member.name,
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    member.role,
                    style: GoogleFonts.montserrat(
                      color: Colors.blueAccent,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    member.bio,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                      color: Colors.white60,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}