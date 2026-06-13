import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFC),
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Text(
          'About',
          style: GoogleFonts.montserrat(fontWeight: FontWeight.bold,color: Colors.white),
        ),
        //centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Who We Are', color: Colors.indigo.shade900),
            const SizedBox(height: 12),
            Text(
              'At Appzenix, we are passionate about creating cross-platform mobile experiences using Flutter. Our goal is to help businesses go digital with elegant, fast, and scalable mobile applications.',
              style: GoogleFonts.poppins(fontSize: 16, height: 1.6, color: Colors.black87),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 36),
            _sectionTitle('Why Choose Us?'),
            const SizedBox(height: 20),
            _buildReasonCard(
              icon: Icons.phone_iphone,
              title: 'Cross-Platform Expertise',
              description: 'We build apps that work flawlessly on both Android and iOS.',
            ),
            _buildReasonCard(
              icon: Icons.design_services,
              title: 'Modern UI/UX',
              description: 'Pixel-perfect designs focused on user experience and simplicity.',
            ),
            _buildReasonCard(
              icon: Icons.bolt,
              title: 'Performance Optimized',
              description: 'Our apps are fast, lightweight, and optimized for all devices.',
            ),
            _buildReasonCard(
              icon: Icons.support_agent,
              title: 'Dedicated Support',
              description: 'We don’t just build apps, we help you grow with long-term support.',
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, {Color color = Colors.indigo}) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: color,
      ),
    );
  }

  Widget _buildReasonCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: Colors.indigo.shade50,
          child: Icon(icon, color: Colors.indigo, size: 26),
        ),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            description,
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey.shade800),
          ),
        ),
      ),
    );
  }
}
