// widgets/testimonials_section.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';

import '../AppProvider/app_provider.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          children: [
            FadeInUp(
              child: Text(
                "What Our Clients Say",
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
                "Don't just take our word for it",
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
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 400,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  enlargeStrategy: CenterPageEnlargeStrategy.height,
                  viewportFraction: isMobile ? 0.9 : 0.4,
                  autoPlayInterval: const Duration(seconds: 5),
                ),
                items: appProvider.testimonials.map((testimonial) {
                  return _buildTestimonialCard(testimonial);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestimonialCard(dynamic testimonial) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          // Rating Stars
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return Icon(
                index < testimonial.rating ? Icons.star : Icons.star_border,
                color: Colors.amber,
                size: 20,
              );
            }),
          ),

          const SizedBox(height: 20),

          // Testimonial Text
          Expanded(
            child: Text(
              "\"${testimonial.content}\"",
              textAlign: TextAlign.center,
              style: GoogleFonts.montserrat(
                color: Colors.white,
                fontSize: 16,
                height: 1.6,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Avatar
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(testimonial.imageUrl),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blueAccent, width: 2),
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Name
          Text(
            testimonial.name,
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 5),

          // Position
          Text(
            testimonial.position,
            style: GoogleFonts.montserrat(
              color: Colors.white60,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}