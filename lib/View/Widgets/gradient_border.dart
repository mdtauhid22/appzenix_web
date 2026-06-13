// widgets/gradient_border.dart
import 'package:flutter/material.dart';

class GradientBorder extends StatefulWidget {
  final Widget child;
  final double borderWidth;
  final Duration animationDuration;

  const GradientBorder({
    super.key,
    required this.child,
    this.borderWidth = 2,
    this.animationDuration = const Duration(seconds: 3),
  });

  @override
  State<GradientBorder> createState() => _GradientBorderState();
}

class _GradientBorderState extends State<GradientBorder> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                Colors.blue,
                Colors.purple,
                Colors.pink,
                Colors.blue,
              ],
              stops: const [0.0, 0.3, 0.7, 1.0],
              transform: GradientRotation(_controller.value * 2 * 3.14159),
            ),
          ),
          child: Container(
            margin: EdgeInsets.all(widget.borderWidth),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: const Color(0xff0B1020),
            ),
            child: widget.child,
          ),
        );
      },
    );
  }
}