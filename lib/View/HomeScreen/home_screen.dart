import 'package:appzenix/View/Widgets/hero_section.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';
import '../AboutScreen/about_screen.dart';
import '../ContactScreen/contact_screen.dart';
import '../PortfolioScreen/portfolio_screen.dart';
import '../ServiceScreen/service_screen.dart';
import '../Widgets/animated_cursor.dart';
import '../Widgets/back_to_top_button.dart';
import '../Widgets/contact_section.dart';
import '../Widgets/footer.dart';
import '../Widgets/gradient_border.dart';
import '../Widgets/loading_overlay.dart';
import '../Widgets/navbar.dart';
import '../Widgets/parallax_background.dart';
import '../Widgets/particle_background.dart';
import '../Widgets/quote_form_dialog.dart';
import '../Widgets/team_section.dart';
import '../Widgets/testimonials_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _portfolioKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 500 && !_showBackToTop) {
      setState(() => _showBackToTop = true);
    } else if (_scrollController.offset <= 500 && _showBackToTop) {
      setState(() => _showBackToTop = false);
    }
  }

  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Scaffold(
      backgroundColor: const Color(0xff0B1020),
      body: Stack(
        children: [
          // Particle Background
          ParticleBackground(
            particleCount: 40,
            child: Container(),
          ),

          // Main Content
          if (!isMobile)
            AnimatedCursor(
              child: _buildMainContent(),
            )
          else
            _buildMainContent(),

          // Back to Top Button
          if (_showBackToTop)
            BackToTopButton(
              scrollController: _scrollController,
            ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return ParallaxBackground(
      scrollController: _scrollController, // Pass the controller
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Navbar
            Navbar(
              homeKey: _homeKey,
              servicesKey: _servicesKey,
              portfolioKey: _portfolioKey,
              contactKey: _contactKey,
              scrollToSection: scrollToSection,
            ),

            // Hero Section with Gradient Border
            GradientBorder(
              borderWidth: 1.5,
              animationDuration: const Duration(seconds: 4),
              child: HeroSection(sectionKey: _homeKey),
            ),

            const SizedBox(height: 40),

            // Services Section
            ServicesSection(sectionKey: _servicesKey),

            const SizedBox(height: 60),

            // Portfolio Section
            PortfolioSection(sectionKey: _portfolioKey),

            const SizedBox(height: 60),

            // Testimonials Section
            const TestimonialsSection(),

            const SizedBox(height: 60),

            // Team Section
            const TeamSection(),

            const SizedBox(height: 60),

            // Contact Section
            ContactSection(sectionKey: _contactKey),

            // Footer
            const Footer(),
          ],
        ),
      ),
    );
  }
}




// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _bgController;
//   final ScrollController _scrollController = ScrollController();
//
//   final homeKey = GlobalKey();
//   final serviceKey = GlobalKey();
//   final contactKey = GlobalKey();
//
//   @override
//   void initState() {
//     super.initState();
//
//     _bgController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 15),
//     )..repeat();
//   }
//
//   @override
//   void dispose() {
//     _bgController.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void scrollTo(GlobalKey key) {
//     Scrollable.ensureVisible(
//       key.currentContext!,
//       duration: const Duration(milliseconds: 700),
//       curve: Curves.easeInOut,
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     bool isMobile = MediaQuery.of(context).size.width < 768;
//
//     return Scaffold(
//       backgroundColor: const Color(0xff0B1020),
//       body: Stack(
//         children: [
//
//           // Animated Background
//           AnimatedBuilder(
//             animation: _bgController,
//             builder: (_, __) {
//               return Container(
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: const [
//                       Color(0xff0B1020),
//                       Color(0xff161B33),
//                       Color(0xff1F2A56),
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                     transform: GradientRotation(
//                       _bgController.value * 2 * pi,
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//
//           SingleChildScrollView(
//             controller: _scrollController,
//             child: Column(
//               children: [
//
//                 // NAVBAR
//                 Container(
//                   margin: const EdgeInsets.all(18),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 40,
//                     vertical: 20,
//                   ),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(22),
//                     color: Colors.white.withOpacity(.04),
//                     border: Border.all(
//                       color: Colors.white10,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         blurRadius: 30,
//                         color: Colors.black.withOpacity(.18),
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     children: [
//
//                       // Logo
//                       Row(
//                         children: [
//                           Container(
//                             padding: const EdgeInsets.all(10),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(12),
//                               gradient: const LinearGradient(
//                                 colors: [
//                                   Color(0xff00C6FF),
//                                   Color(0xff0072FF),
//                                 ],
//                               ),
//                             ),
//                             child: const Icon(
//                               Icons.flash_on_rounded,
//                               color: Colors.white,
//                             ),
//                           ),
//                           const SizedBox(width: 12),
//                           Text(
//                             "Appzenix",
//                             style: GoogleFonts.montserrat(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 24,
//                             ),
//                           )
//                         ],
//                       ),
//
//                       const Spacer(),
//
//                       if (!isMobile) ...[
//                         navButton("Home", homeKey),
//                         navButton("Services", serviceKey),
//                         navButton("Contact", contactKey),
//
//                         const SizedBox(width: 20),
//
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 22,
//                             vertical: 12,
//                           ),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12),
//                             gradient: const LinearGradient(
//                               colors: [
//                                 Color(0xff00C6FF),
//                                 Color(0xff0072FF),
//                               ],
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 blurRadius: 15,
//                                 color: Colors.blue.withOpacity(.35),
//                               )
//                             ],
//                           ),
//                           child: Text(
//                             "Get Started",
//                             style: GoogleFonts.montserrat(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ]
//                     ],
//                   ),
//                 ),
//
//                 // HERO SECTION
//                 Container(
//                   key: homeKey,
//                   height: 700,
//                   alignment: Alignment.center,
//                   padding: const EdgeInsets.symmetric(horizontal: 40),
//                   child: ConstrainedBox(
//                     constraints:
//                     const BoxConstraints(maxWidth: 1200),
//                     child: Row(
//                       children: [
//
//                         // LEFT
//                         Expanded(
//                           child: Column(
//                             mainAxisAlignment:
//                             MainAxisAlignment.center,
//                             crossAxisAlignment:
//                             CrossAxisAlignment.start,
//                             children: [
//
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 14,
//                                   vertical: 8,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.white.withOpacity(.05),
//                                   borderRadius:
//                                   BorderRadius.circular(30),
//                                   border: Border.all(
//                                     color: Colors.white12,
//                                   ),
//                                 ),
//                                 child: Text(
//                                   "🚀 Innovative Software Agency",
//                                   style: GoogleFonts.montserrat(
//                                     color: Colors.white70,
//                                   ),
//                                 ),
//                               ),
//
//                               const SizedBox(height: 25),
//
//                               TweenAnimationBuilder(
//                                 tween: Tween<double>(
//                                   begin: 0,
//                                   end: 1,
//                                 ),
//                                 duration: const Duration(
//                                   milliseconds: 1200,
//                                 ),
//                                 builder: (context, value, child) {
//
//                                   return Opacity(
//                                     opacity: value,
//                                     child: Transform.translate(
//                                       offset: Offset(
//                                         0,
//                                         30 * (1 - value),
//                                       ),
//                                       child: child,
//                                     ),
//                                   );
//                                 },
//                                 child: Text(
//                                   "Innovative Digital Solutions for Modern Businesses",
//                                   style: GoogleFonts.montserrat(
//                                     fontSize: isMobile ? 38 : 58,
//                                     height: 1.1,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ),
//
//                               const SizedBox(height: 20),
//
//                               Text(
//                                 "Mobile Apps • Web Development • UI/UX • Cloud • AI",
//                                 style: GoogleFonts.montserrat(
//                                   fontSize: 18,
//                                   color: Colors.white60,
//                                 ),
//                               ),
//
//                               const SizedBox(height: 35),
//
//                               Wrap(
//                                 spacing: 25,
//                                 runSpacing: 15,
//                                 children: [
//
//                                   trustItem(
//                                     Icons.verified_rounded,
//                                     "Trusted Solutions",
//                                   ),
//
//                                   trustItem(
//                                     Icons.support_agent_rounded,
//                                     "24/7 Support",
//                                   ),
//
//                                   trustItem(
//                                     Icons.speed_rounded,
//                                     "Modern Tech",
//                                   ),
//                                 ],
//                               ),
//
//                               const SizedBox(height: 35),
//
//                               Row(
//                                 children: [
//
//                                   // CTA 1
//                                   glassButton(
//                                     "Get Started",
//                                     true,
//                                   ),
//
//                                   const SizedBox(width: 18),
//
//                                   // CTA 2
//                                   glassButton(
//                                     "View Portfolio",
//                                     false,
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//
//                         // RIGHT
//                         if (!isMobile)
//                           Expanded(
//                             child: TweenAnimationBuilder(
//                               tween: Tween<double>(
//                                 begin: 40,
//                                 end: 0,
//                               ),
//                               duration: const Duration(
//                                 milliseconds: 1200,
//                               ),
//                               curve: Curves.easeOut,
//                               builder: (context, value, child) {
//
//                                 return Transform.translate(
//                                   offset: Offset(value, 0),
//                                   child: child,
//                                 );
//                               },
//                               child: Center(
//                                 child: Container(
//                                   height: 460,
//                                   width: 460,
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(40),
//                                     gradient: LinearGradient(
//                                       colors: [
//                                         Colors.blue.withOpacity(.20),
//                                         Colors.purple.withOpacity(.12),
//                                       ],
//                                     ),
//                                     border: Border.all(
//                                       color: Colors.white10,
//                                     ),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         blurRadius: 60,
//                                         spreadRadius: 4,
//                                         color: Colors.blue.withOpacity(.25),
//                                       ),
//                                     ],
//                                   ),
//                                   child: Stack(
//                                     alignment: Alignment.center,
//                                     children: [
//
//                                       Positioned(
//                                         top: 30,
//                                         right: 30,
//                                         child: glowCircle(70),
//                                       ),
//
//                                       Positioned(
//                                         bottom: 40,
//                                         left: 40,
//                                         child: glowCircle(50),
//                                       ),
//
//                                       Container(
//                                         margin: const EdgeInsets.all(30),
//                                         decoration: BoxDecoration(
//                                           borderRadius:
//                                           BorderRadius.circular(28),
//                                           color: Colors.white.withOpacity(.03),
//                                         ),
//                                         child: TweenAnimationBuilder<double>(
//                                           tween: Tween(
//                                             begin: -10,
//                                             end: 10,
//                                           ),
//                                           duration: const Duration(
//                                             seconds: 4,
//                                           ),
//                                           curve: Curves.easeInOut,
//                                           onEnd: () {},
//                                           builder: (
//                                               context,
//                                               value,
//                                               child,
//                                               ) {
//                                             return Transform.translate(
//                                               offset: Offset(
//                                                 0,
//                                                 value,
//                                               ),
//                                               child: child,
//                                             );
//                                           },
//                                           child: Container(
//                                             width: double.infinity,
//                                             constraints: const BoxConstraints(
//                                               maxWidth: 700,
//                                             ),
//                                             decoration: BoxDecoration(
//                                               borderRadius: BorderRadius.circular(32),
//                                               boxShadow: [
//                                                 BoxShadow(
//                                                   blurRadius: 60,
//                                                   spreadRadius: 5,
//                                                   color: Colors.blue.withOpacity(.22),
//                                                 ),
//                                               ],
//                                             ),
//                                             child: ClipRRect(
//                                               borderRadius: BorderRadius.circular(32),
//                                               child: Image.asset(
//                                                 "assets/images/apzenix.png",
//                                                 fit: BoxFit.cover,
//                                               ),
//                                             ),
//                                           ),
//                                         )
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           )
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 100),
//
//                 const SizedBox(height: 60),
//
// // SERVICES SECTION
//                 Container(
//                   key: serviceKey,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 30,
//                     vertical: 60,
//                   ),
//                   child: ConstrainedBox(
//                     constraints: const BoxConstraints(maxWidth: 1200),
//                     child: Column(
//                       children: [
//
//                         Text(
//                           "Our Services",
//                           style: GoogleFonts.montserrat(
//                             fontSize: 40,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//
//                         const SizedBox(height: 15),
//
//                         Text(
//                           "Modern digital solutions for startups and businesses",
//                           style: GoogleFonts.montserrat(
//                             color: Colors.white60,
//                             fontSize: 16,
//                           ),
//                         ),
//
//                         const SizedBox(height: 50),
//
//                         Wrap(
//                           spacing: 25,
//                           runSpacing: 25,
//                           alignment: WrapAlignment.center,
//                           children: [
//
//                             serviceCard(
//                               Icons.phone_android_rounded,
//                               "Mobile Apps",
//                               "Android & iOS applications with Flutter.",
//                             ),
//
//                             serviceCard(
//                               Icons.language_rounded,
//                               "Web Development",
//                               "Modern responsive websites & portals.",
//                             ),
//
//                             serviceCard(
//                               Icons.cloud_rounded,
//                               "Cloud Solutions",
//                               "Secure cloud hosting & integrations.",
//                             ),
//
//                             serviceCard(
//                               Icons.psychology_rounded,
//                               "AI Solutions",
//                               "AI powered smart business systems.",
//                             ),
//                             serviceCard(
//                               Icons.design_services_rounded,
//                               "Figma UI/UX",
//                               "Modern UI/UX design and prototype solutions.",
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 80),
//
//                 Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 30),
//                   padding: const EdgeInsets.all(40),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(30),
//                     gradient: LinearGradient(
//                       colors: [
//                         Colors.blue.withOpacity(.25),
//                         Colors.purple.withOpacity(.18),
//                       ],
//                     ),
//                     border: Border.all(
//                       color: Colors.white12,
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//
//                       Text(
//                         "Let's Build Something Amazing",
//                         textAlign: TextAlign.center,
//                         style: GoogleFonts.montserrat(
//                           color: Colors.white,
//                           fontSize: 36,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//
//                       const SizedBox(height: 18),
//
//                       Text(
//                         "Grow your business with Appzenix digital solutions.",
//                         textAlign: TextAlign.center,
//                         style: GoogleFonts.montserrat(
//                           color: Colors.white60,
//                           fontSize: 16,
//                         ),
//                       ),
//
//                       const SizedBox(height: 30),
//
//                       glassButton(
//                         "Get Free Quote",
//                         true,
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 100),
//
// // FOOTER
//                 Container(
//                   key: contactKey,
//                   width: double.infinity,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 30,
//                     vertical: 50,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(.35),
//                     border: Border(
//                       top: BorderSide(
//                         color: Colors.white10,
//                       ),
//                     ),
//                   ),
//                   child: ConstrainedBox(
//                     constraints: const BoxConstraints(
//                       maxWidth: 1200,
//                     ),
//                     child: Wrap(
//                       spacing: 40,
//                       runSpacing: 30,
//                       alignment: WrapAlignment.spaceBetween,
//                       children: [
//
//                         footerCol(
//                           "Appzenix",
//                           "We build powerful web & mobile experiences.",
//                         ),
//
//                         footerCol(
//                           "Quick Links",
//                           "Home\nServices\nContact",
//                         ),
//
//                         footerCol(
//                           "Contact",
//                           "support@appzenix.com\n+91 XXXXXXXX",
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 Text(
//                   "© 2025 Appzenix • All rights reserved",
//                   style: GoogleFonts.montserrat(
//                     color: Colors.white38,
//                   ),
//                 ),
//
//                 const SizedBox(height: 40),
//
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget navButton(String text, GlobalKey key) {
//     return TextButton(
//       onPressed: () => scrollTo(key),
//       child: Text(
//         text,
//         style: GoogleFonts.montserrat(
//           color: Colors.white70,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }
//
//   Widget glassButton(String text, bool primary) {
//     return MouseRegion(
//       cursor: SystemMouseCursors.click,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: () {
//
//           // CTA Action
//           debugPrint("$text clicked");
//
//         },
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           padding: const EdgeInsets.symmetric(
//             horizontal: 28,
//             vertical: 16,
//           ),
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(16),
//             gradient: primary
//                 ? const LinearGradient(
//               colors: [
//                 Color(0xff00C6FF),
//                 Color(0xff0072FF),
//               ],
//             )
//                 : null,
//             color: primary
//                 ? null
//                 : Colors.white.withOpacity(.05),
//             border: Border.all(
//               color: Colors.white12,
//             ),
//             boxShadow: primary
//                 ? [
//               BoxShadow(
//                 blurRadius: 20,
//                 color: Colors.blue.withOpacity(.35),
//               )
//             ]
//                 : [],
//           ),
//           child: Text(
//             text,
//             style: GoogleFonts.montserrat(
//               color: Colors.white,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget serviceCard(
//       IconData icon,
//       String title,
//       String subtitle,
//       ) {
//     return StatefulBuilder(
//       builder: (context, setState) {
//
//         bool hover = false;
//
//         return MouseRegion(
//           onEnter: (_) => setState(() => hover = true),
//           onExit: (_) => setState(() => hover = false),
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 300),
//             width: 260,
//             padding: const EdgeInsets.all(28),
//             transform: Matrix4.identity()
//               ..translate(
//                 0.0,
//                 hover ? -10 : 0,
//               ),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(28),
//               color: Colors.white.withOpacity(.05),
//               border: Border.all(
//                 color: hover
//                     ? Colors.blueAccent
//                     : Colors.white10,
//               ),
//               boxShadow: hover
//                   ? [
//                 BoxShadow(
//                   blurRadius: 35,
//                   color: Colors.blue.withOpacity(.25),
//                 )
//               ]
//                   : [],
//             ),
//             child: Column(
//               children: [
//
//                 Icon(
//                   icon,
//                   size: 50,
//                   color: Colors.blueAccent,
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 Text(
//                   title,
//                   style: GoogleFonts.montserrat(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 20,
//                   ),
//                 ),
//
//                 const SizedBox(height: 12),
//
//                 Text(
//                   subtitle,
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.montserrat(
//                     color: Colors.white60,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Widget footerCol(
//       String title,
//       String text,
//       ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//
//         Text(
//           title,
//           style: GoogleFonts.montserrat(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//           ),
//         ),
//
//         const SizedBox(height: 12),
//
//         Text(
//           text,
//           style: GoogleFonts.montserrat(
//             color: Colors.white60,
//             height: 1.7,
//           ),
//         ),
//       ],
//     );
//   }
//   Widget trustItem(
//       IconData icon,
//       String text,
//       ) {
//     return Container(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 16,
//         vertical: 10,
//       ),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30),
//         color: Colors.white.withOpacity(.05),
//         border: Border.all(
//           color: Colors.white10,
//         ),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//
//           Icon(
//             icon,
//             color: Colors.blueAccent,
//             size: 18,
//           ),
//
//           const SizedBox(width: 8),
//
//           Text(
//             text,
//             style: GoogleFonts.montserrat(
//               color: Colors.white70,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   Widget glowCircle(
//       double size,
//       ) {
//     return Container(
//       height: size,
//       width: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: Colors.blue.withOpacity(.18),
//         boxShadow: [
//           BoxShadow(
//             blurRadius: 45,
//             spreadRadius: 10,
//             color: Colors.blue.withOpacity(.35),
//           )
//         ],
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'dart:math';
// import '../AboutScreen/about_screen.dart';
// import '../ContactScreen/contact_screen.dart';
// import '../PortfolioScreen/portfolio_screen.dart';
// import '../ServiceScreen/service_screen.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
//   late AnimationController _gradientController;
//
//   @override
//   void initState() {
//     super.initState();
//     _gradientController = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 12),
//     )..repeat();
//   }
//
//   @override
//   void dispose() {
//     _gradientController.dispose();
//     super.dispose();
//   }
//
//   void _launchURL(String url) async {
//     final Uri uri = Uri.parse(url);
//     if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//       throw 'Could not launch $url';
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         title: AppzenixLogo(fontSize: 26, withShadow: false),
//         elevation: 4,
//         backgroundColor: Colors.blueAccent,
//         actions: [
//           _buildNavButton(context, Icons.home, 'Home', const HomeScreen()),
//           _buildNavButton(context, Icons.build_circle_outlined, 'Service', ServicesScreen()),
//           _buildNavButton(context, Icons.info_outline, 'About', AboutPage()),
//           _buildNavButton(context, Icons.work_outline, 'Portfolio', PortfolioPage()),
//           _buildNavButton(context, Icons.contact_mail_outlined, 'Contact', ContactScreen()),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             // Hero Section with Animated Gradient
//             AnimatedBuilder(
//               animation: _gradientController,
//               builder: (context, child) {
//                 return Container(
//                   height: 450,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: const [Colors.blueAccent, Colors.indigo, Colors.deepPurple],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                       transform: GradientRotation(_gradientController.value * 2 * pi),
//                     ),
//                   ),
//                   child: child,
//                 );
//               },
//               child: Center(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                   child: Container(
//                     padding: const EdgeInsets.all(28),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(color: Colors.white.withOpacity(0.25)),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.15),
//                           blurRadius: 20,
//                           offset: const Offset(0, 8),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         const SizedBox(height: 16),
//                         _TypingText(text: 'We Build Powerful Mobile Apps'),
//                         const SizedBox(height: 30),
//                         InkWell(
//                           onTap: () {
//                             // TODO: Add action
//                           },
//                           hoverColor: Colors.transparent,
//                           borderRadius: BorderRadius.circular(12),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
//                             decoration: BoxDecoration(
//                               color: Colors.white,
//                               borderRadius: BorderRadius.circular(12),
//                               boxShadow: const [
//                                 BoxShadow(
//                                   color: Colors.black26,
//                                   offset: Offset(0, 6),
//                                   blurRadius: 12,
//                                 ),
//                               ],
//                             ),
//                             child: Text(
//                               "Get a Quote",
//                               style: GoogleFonts.montserrat(
//                                 color: Colors.blueAccent,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 18,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 60),
//
//             // About Section with Icon
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 32.0),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: const [
//                       Icon(Icons.info_outline, size: 32, color: Colors.blueAccent),
//                       SizedBox(width: 10),
//                       Text(
//                         'About Appzenix',
//                         style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   AnimatedOpacity(
//                     duration: const Duration(seconds: 2),
//                     opacity: 1,
//                     child: Text(
//                       'At Appzenix, we build elegant & fast apps using Flutter, designed to delight users and empower businesses. Whether for Android or iOS, we deliver with precision and passion.',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(fontSize: 18, color: Colors.grey[800], height: 1.5),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: 60),
//
//             // Footer
//             Container(
//               width: double.infinity,
//               color: Colors.blueGrey.shade900,
//               padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Wrap(
//                     alignment: WrapAlignment.spaceEvenly,
//                     runSpacing: 20,
//                     spacing: 40,
//                     children: [
//                       // Company Info
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: const [
//                           Text(
//                             'Appzenix',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: 8),
//                           Text(
//                             'We build powerful mobile & web solutions.\nInnovate. Build. Launch.',
//                             style: TextStyle(color: Colors.white70),
//                           ),
//                         ],
//                       ),
//
//                       // Quick Links
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: const [
//                           Text(
//                             'Quick Links',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: 8),
//                           Text('Home', style: TextStyle(color: Colors.white70)),
//                           Text('About', style: TextStyle(color: Colors.white70)),
//                           Text('Portfolio', style: TextStyle(color: Colors.white70)),
//                           Text('Contact', style: TextStyle(color: Colors.white70)),
//                         ],
//                       ),
//
//                       // Contact Info
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: const [
//                           Text(
//                             'Contact Us',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           SizedBox(height: 8),
//                           Text('Email: support@appzenix.com', style: TextStyle(color: Colors.white70)),
//                           Text('Phone: +91 9162489076', style: TextStyle(color: Colors.white70)),
//                           Text('Location: Bihar, India', style: TextStyle(color: Colors.white70)),
//                         ],
//                       ),
//
//                       // Social Icons
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Follow Us',
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Row(
//                             children: [
//                               IconButton(
//                                 icon: const FaIcon(FontAwesomeIcons.facebookF, color: Colors.white70),
//                                 onPressed: () => _launchURL('https://facebook.com/Appzenix'),
//                               ),
//                               IconButton(
//                                 icon: const FaIcon(FontAwesomeIcons.twitter, color: Colors.white70),
//                                 onPressed: () => _launchURL('https://twitter.com/Appzenix'),
//                               ),
//                               IconButton(
//                                 icon: const FaIcon(FontAwesomeIcons.instagram, color: Colors.white70),
//                                 onPressed: () => _launchURL('https://instagram.com/Appzenix'),
//                               ),
//                               IconButton(
//                                 icon: const FaIcon(FontAwesomeIcons.linkedinIn, color: Colors.white70),
//                                 onPressed: () => _launchURL('https://linkedin.com/company/Appzenix'),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//
//                     ],
//                   ),
//                   const SizedBox(height: 30),
//                   const Divider(color: Colors.white24),
//                   const SizedBox(height: 10),
//                   const Text(
//                     '© 2025 Appzenix. All rights reserved.',
//                     style: TextStyle(color: Colors.white54, fontSize: 14),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNavButton(BuildContext context, IconData icon, String label, Widget screen) {
//     return TextButton.icon(
//       onPressed: () {
//         Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
//       },
//       icon: Icon(icon, color: Colors.white, size: 18),
//       label: Text(
//         label,
//         style: GoogleFonts.montserrat(
//           fontWeight: FontWeight.w600,
//           fontSize: 15,
//           color: Colors.white,
//         ),
//       ),
//     );
//   }
// }
//
// // Typing text animation widget
// class _TypingText extends StatefulWidget {
//   final String text;
//   const _TypingText({required this.text});
//
//   @override
//   State<_TypingText> createState() => _TypingTextState();
// }
//
// class _TypingTextState extends State<_TypingText> with SingleTickerProviderStateMixin {
//   String _displayText = '';
//   int _index = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _startTyping();
//   }
//
//   void _startTyping() async {
//     for (int i = 0; i <= widget.text.length; i++) {
//       await Future.delayed(const Duration(milliseconds: 50));
//       setState(() {
//         _displayText = widget.text.substring(0, i);
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       _displayText,
//       textAlign: TextAlign.center,
//       style: GoogleFonts.montserrat(
//         fontSize: 22,
//         fontWeight: FontWeight.w500,
//         color: Colors.white.withOpacity(0.95),
//         letterSpacing: 0.5,
//       ),
//     );
//   }
// }
//
// // Reusable logo widget
// class AppzenixLogo extends StatelessWidget {
//   final double fontSize;
//   final bool withShadow;
//   final bool showIcon;
//
//   const AppzenixLogo({
//     super.key,
//     this.fontSize = 40,
//     this.withShadow = true,
//     this.showIcon = true,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         if (showIcon)
//           Container(
//             padding: const EdgeInsets.all(6),
//             margin: const EdgeInsets.only(right: 8),
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               gradient: const LinearGradient(
//                 colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
//               ),
//               boxShadow: withShadow
//                   ? [const BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(2, 2))]
//                   : [],
//             ),
//             child: const Icon(Icons.flash_on_rounded, color: Colors.white, size: 24),
//           ),
//         RichText(
//           text: TextSpan(
//             style: GoogleFonts.montserrat(
//               fontSize: fontSize,
//               fontWeight: FontWeight.w700,
//               letterSpacing: 1.2,
//               color: Colors.black87,
//               shadows: withShadow
//                   ? [const Shadow(blurRadius: 6, color: Colors.black26, offset: Offset(1, 2))]
//                   : [],
//             ),
//             children: const [
//               TextSpan(text: "App"),
//               TextSpan(
//                 text: "Zenix",
//                 style: TextStyle(fontWeight: FontWeight.w300, color: Colors.redAccent),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
