import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// widgets/portfolio_section.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Models/project_model.dart';
import '../AppProvider/app_provider.dart';


class PortfolioSection extends StatelessWidget {
  final GlobalKey sectionKey;

  const PortfolioSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
      color: Colors.black.withOpacity(0.2),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          children: [
            FadeInUp(
              child: Text(
                "Our Portfolio",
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
                "Check out some of our amazing projects",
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
                spacing: 30,
                runSpacing: 30,
                alignment: WrapAlignment.center,
                children: appProvider.projects.map((project) {
                  return _buildProjectCard(project);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectCard(ProjectModel project) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: StatefulBuilder(
        builder: (context, setState) {
          bool isHovered = false;

          return SizedBox(
            width: 380,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              transform: Matrix4.identity()..translate(0.0, isHovered ? -10 : 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white.withOpacity(0.05),
                border: Border.all(
                  color: isHovered ? Colors.blueAccent.withOpacity(0.5) : Colors.white.withOpacity(0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.asset(
                      project.imageUrl,
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 250,
                          color: Colors.grey[800],
                          child: const Center(
                            child: Icon(Icons.image, size: 50, color: Colors.white54),
                          ),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Colors.blueAccent.withOpacity(0.2),
                          ),
                          child: Text(
                            project.category,
                            style: GoogleFonts.montserrat(
                              color: Colors.blueAccent,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          project.title,
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          project.description,
                          style: GoogleFonts.montserrat(
                            color: Colors.white60,
                            fontSize: 14,
                            height: 1.4,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 15),

                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: project.technologies.map((tech) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Colors.white.withOpacity(0.05),
                              ),
                              child: Text(
                                tech,
                                style: GoogleFonts.montserrat(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            _buildProjectButton("Live Demo", project.liveUrl),
                            const SizedBox(width: 15),
                            _buildProjectButton("Source Code", project.githubUrl),
                          ],
                        ),
                      ],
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

  Widget _buildProjectButton(String text, String? url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (url != null) {
            // Launch URL
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Text(
            text,
            style: GoogleFonts.montserrat(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
