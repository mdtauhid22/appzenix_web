import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';

import '../AppProvider/app_provider.dart';
class ServicesSection extends StatelessWidget {
  final GlobalKey sectionKey;

  const ServicesSection({super.key, required this.sectionKey});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      key: sectionKey,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          children: [
            FadeInUp(
              child: Text(
                "Our Services",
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
                "Comprehensive digital solutions tailored to your business needs",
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
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? 1 : 3,
                  childAspectRatio: 0.9,
                  crossAxisSpacing: 25,
                  mainAxisSpacing: 25,
                ),
                itemCount: appProvider.services.length,
                itemBuilder: (context, index) {
                  return _buildServiceCard(appProvider.services[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(dynamic service) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: StatefulBuilder(
        builder: (context, setState) {
          bool isHovered = false;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            transform: Matrix4.identity()..translate(0.0, isHovered ? -10 : 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isHovered
                    ? [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ]
                    : [
                  Colors.white.withOpacity(0.05),
                  Colors.white.withOpacity(0.02),
                ],
              ),
              border: Border.all(
                color: isHovered ? service.color.withOpacity(0.5) : Colors.white.withOpacity(0.1),
                width: isHovered ? 1.5 : 1,
              ),
              boxShadow: isHovered
                  ? [
                BoxShadow(
                  color: service.color.withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ]
                  : [],
            ),
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [service.color.withOpacity(0.2), service.color.withOpacity(0.1)],
                      ),
                    ),
                    child: Icon(
                      service.icon,
                      size: 40,
                      color: service.color,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    service.title,
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    service.description,
                    style: GoogleFonts.montserrat(
                      color: Colors.white60,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: service.features.map<Widget>((feature) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: service.color.withOpacity(0.1),
                          border: Border.all(color: service.color.withOpacity(0.2)),
                        ),
                        child: Text(
                          feature,
                          style: GoogleFonts.montserrat(
                            color: service.color,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const Spacer(),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        service.price,
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: service.color.withOpacity(0.2),
                        ),
                        child: Icon(
                          Icons.arrow_forward,
                          color: service.color,
                          size: 20,
                        ),
                      ),
                    ],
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
