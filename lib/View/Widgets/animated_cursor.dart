// widgets/animated_cursor.dart
import 'package:flutter/material.dart';

class AnimatedCursor extends StatefulWidget {
  final Widget child;
  const AnimatedCursor({super.key, required this.child});

  @override
  State<AnimatedCursor> createState() => _AnimatedCursorState();
}

class _AnimatedCursorState extends State<AnimatedCursor> with SingleTickerProviderStateMixin {
  Offset _mousePosition = Offset.zero;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) {
        setState(() {
          _mousePosition = event.localPosition;
        });
        _controller.forward().then((_) => _controller.reverse());
      },
      child: Stack(
        children: [
          widget.child,
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return IgnorePointer(
                child: CustomPaint(
                  painter: CursorTrailPainter(
                    position: _mousePosition,
                    progress: _animation.value,
                  ),
                  size: Size.infinite,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class CursorTrailPainter extends CustomPainter {
  final Offset position;
  final double progress;

  CursorTrailPainter({required this.position, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blueAccent.withOpacity(0.3 * (1 - progress))
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    canvas.drawCircle(position, 20 * (1 - progress), paint);
  }

  @override
  bool shouldRepaint(CursorTrailPainter oldDelegate) {
    return oldDelegate.position != position || oldDelegate.progress != progress;
  }
}