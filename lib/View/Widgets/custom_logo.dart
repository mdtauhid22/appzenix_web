// widgets/custom_logo.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;

class CustomLogo extends StatelessWidget {
  final double size;
  final bool showText;

  const CustomLogo({
    super.key,
    this.size = 45,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Animated Logo Container
        TweenAnimationBuilder(
          tween: Tween<double>(begin: 0, end: 1),
          duration: const Duration(milliseconds: 800),
          builder: (context, value, child) {
            return Transform.scale(
              scale: value,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                  ),
                  borderRadius: BorderRadius.circular(size * 0.2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.5),
                      blurRadius: size * 0.15,
                      spreadRadius: size * 0.02,
                    ),
                  ],
                ),
                child: Center(
                  child: CustomPaint(
                    size: Size(size * 0.7, size * 0.7),
                    painter: AZMergePainter(),
                  ),
                ),
              ),
            );
          },
        ),
        if (showText) ...[
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                ).createShader(bounds),
                child: Text(
                  "Appzenix",
                  style: GoogleFonts.montserrat(
                    fontSize: size * 0.55,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              Container(
                height: 2,
                width: size * 0.7,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff00C6FF), Color(0xff0072FF)],
                  ),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

// Custom Painter for AZ Merge Logo
class AZMergePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.12
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final width = size.width;
    final height = size.height;

    // Draw 'A'
    final aPath = Path();
    aPath.moveTo(center.dx, height * 0.15);
    aPath.lineTo(center.dx + width * 0.4, height * 0.85);
    aPath.lineTo(center.dx + width * 0.15, height * 0.85);
    aPath.moveTo(center.dx, height * 0.15);
    aPath.lineTo(center.dx - width * 0.4, height * 0.85);
    aPath.lineTo(center.dx - width * 0.15, height * 0.85);
    canvas.drawPath(aPath, paint);

    // Draw 'Z'
    final zPath = Path();
    zPath.moveTo(center.dx - width * 0.45, height * 0.2);
    zPath.lineTo(center.dx + width * 0.45, height * 0.2);
    zPath.lineTo(center.dx - width * 0.45, height * 0.8);
    zPath.lineTo(center.dx + width * 0.45, height * 0.8);
    canvas.drawPath(zPath, paint);

    // Draw Center Dot (X - Excellence)
    final dotPaint = Paint()
      ..color = const Color(0xff00C6FF)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, width * 0.1, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}