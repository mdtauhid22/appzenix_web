// widgets/navbar.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import 'custom_logo.dart';

class Navbar extends StatefulWidget {
  final GlobalKey homeKey;
  final GlobalKey servicesKey;
  final GlobalKey portfolioKey;
  final GlobalKey contactKey;
  final Function(GlobalKey) scrollToSection;

  const Navbar({
    super.key,
    required this.homeKey,
    required this.servicesKey,
    required this.portfolioKey,
    required this.contactKey,
    required this.scrollToSection,
  });

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return AnimatedBuilder(
      animation: _hoverController,
      builder: (context, _) {
        return FadeInDown(
          duration: const Duration(milliseconds: 800),
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(60),
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.08),
                  Colors.white.withOpacity(0.04),
                ],
              ),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Row(
              children: [
                // Custom Logo - Premium Design
                _buildLogo(),
                const Spacer(),

                // Navigation Links
                if (!isMobile) ...[
                  _navLink('Home', widget.homeKey),
                  _navLink('Services', widget.servicesKey),
                  _navLink('Portfolio', widget.portfolioKey),
                  _navLink('Contact', widget.contactKey),
                  const SizedBox(width: 20),
                  _buildGetStartedButton(),
                ] else
                  IconButton(
                    onPressed: () => _showMobileMenu(context),
                    icon: const Icon(Icons.menu, color: Colors.white),
                    splashRadius: 24,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Premium Custom Logo
  Widget _buildLogo() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.scrollToSection(widget.homeKey),
        child: const CustomLogo(
          size: 45,
          showText: true,
        ),
      ),
    );
  }

  // Navigation Link with Hover Effect
  Widget _navLink(String title, GlobalKey key) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isHovered = false;

        return MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          cursor: SystemMouseCursors.click,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: TextButton(
              onPressed: () => widget.scrollToSection(key),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.montserrat(
                      color: isHovered ? Colors.white : Colors.white70,
                      fontWeight: isHovered ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                  if (isHovered)
                    Positioned(
                      bottom: 0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 2,
                        width: 20,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(2),
                          gradient: const LinearGradient(
                            colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Premium Get Started Button
  Widget _buildGetStartedButton() {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isHovered = false;

        return MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          cursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            transform: Matrix4.identity()..translate(0.0, isHovered ? -2 : 0),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [Color(0xff00C6FF), Color(0xff0072FF)],
              ),
              boxShadow: isHovered
                  ? [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.6),
                  blurRadius: 20,
                  spreadRadius: 3,
                ),
              ]
                  : [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.4),
                  blurRadius: 15,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Get Started",
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  transform: Matrix4.identity()..translate(isHovered ? 5 : 0),
                  child: const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Premium Mobile Menu
  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          gradient: LinearGradient(
            colors: [
              const Color(0xff1A1F3A),
              const Color(0xff0B1020),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 16),
              width: 50,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2),
                color: Colors.white.withOpacity(0.3),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _mobileMenuItem('Home', widget.homeKey, Icons.home_outlined),
                  _mobileMenuItem('Services', widget.servicesKey, Icons.business_outlined),
                  _mobileMenuItem('Portfolio', widget.portfolioKey, Icons.photo_library_outlined),
                  _mobileMenuItem('Contact', widget.contactKey, Icons.contact_mail_outlined),
                  const SizedBox(height: 30),
                  _buildMobileGetStartedButton(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Mobile Menu Item with Icon
  Widget _mobileMenuItem(String title, GlobalKey key, IconData icon) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            colors: [Color(0xff00C6FF), Color(0xff0072FF)],
          ),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Text(
        title,
        style: GoogleFonts.montserrat(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
      onTap: () {
        Navigator.pop(context);
        widget.scrollToSection(key);
      },
    );
  }

  // Mobile Get Started Button
  Widget _buildMobileGetStartedButton() {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        widget.scrollToSection(widget.contactKey);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: const LinearGradient(
            colors: [Color(0xff00C6FF), Color(0xff0072FF)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.4),
              blurRadius: 15,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Center(
          child: Text(
            "Get Started",
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}