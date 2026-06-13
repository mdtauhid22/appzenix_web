// widgets/contact_section.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../AppProvider/app_provider.dart';

class ContactSection extends StatelessWidget {
  final GlobalKey sectionKey;

  const ContactSection({super.key, required this.sectionKey});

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
                "Let's Talk",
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
                "Ready to start your next project? Get in touch with us",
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
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _buildContactInfo(
                          icon: FontAwesomeIcons.locationDot,
                          title: "Visit Us",
                          content: " Mohali \n Chandigarh",
                        ),
                        const SizedBox(height: 30),
                        _buildContactInfo(
                          icon: FontAwesomeIcons.envelope,
                          title: "Email Us",
                          content: "appzenix3@gmail.com\nsupport@appzenix.com",
                        ),
                        const SizedBox(height: 30),
                        _buildContactInfo(
                          icon: FontAwesomeIcons.phone,
                          title: "Call Us",
                          content: "+919162489076\n+917979890884",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 40),

                  Expanded(
                    child: _buildContactForm(appProvider, context), // Pass context here
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo({required dynamic icon, required String title, required String content}) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.03),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.blueAccent.withOpacity(0.1),
            ),
            child: FaIcon(icon, color: Colors.blueAccent, size: 30),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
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
                const SizedBox(height: 8),
                Text(
                  content,
                  style: GoogleFonts.montserrat(
                    color: Colors.white60,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactForm(AppProvider appProvider, BuildContext context) { // Added context parameter
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.05),
            Colors.white.withOpacity(0.02),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Form(
        key: appProvider.contactFormKey,
        child: Column(
          children: [
            _buildFormField(
              controller: appProvider.contactControllers['name']!,
              label: "Your Name",
              icon: Icons.person,
              validator: (value) => value!.isEmpty ? "Please enter your name" : null,
            ),
            const SizedBox(height: 20),
            _buildFormField(
              controller: appProvider.contactControllers['email']!,
              label: "Email Address",
              icon: Icons.email,
              validator: (value) {
                if (value!.isEmpty) return "Please enter your email";
                if (!value.contains('@')) return "Please enter a valid email";
                return null;
              },
            ),
            const SizedBox(height: 20),
            _buildFormField(
              controller: appProvider.contactControllers['phone']!,
              label: "Phone Number",
              icon: Icons.phone,
              validator: (value) => value!.isEmpty ? "Please enter your phone number" : null,
            ),
            const SizedBox(height: 20),
            _buildFormField(
              controller: appProvider.contactControllers['message']!,
              label: "Your Message",
              icon: Icons.message,
              maxLines: 4,
              validator: (value) => value!.isEmpty ? "Please enter your message" : null,
            ),
            const SizedBox(height: 30),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () async {
                  if (await appProvider.submitContactForm()) {
                    // Use the passed context here
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Message sent successfully!"),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 3),
                      ),
                    );
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(
                      colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: appProvider.isLoading
                      ? const Center(
                    child: SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                  )
                      : Text(
                    "Send Message",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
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

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.montserrat(color: Colors.white60),
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blueAccent),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}