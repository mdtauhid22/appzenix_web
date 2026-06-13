// widgets/flip_card.dart
import 'package:flutter/material.dart';

class FlipCard extends StatefulWidget {
  final Widget frontWidget;
  final Widget backWidget;
  final double width;
  final double height;

  const FlipCard({
    super.key,
    required this.frontWidget,
    required this.backWidget,
    required this.width,
    required this.height,
  });

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard> with SingleTickerProviderStateMixin {
  bool isFlipped = false;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  void flip() {
    if (isFlipped) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      isFlipped = !isFlipped;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: flip,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final angle = _animation.value * 3.14159;
          final isFront = angle < 3.14159 / 2;

          return Transform(
            transform: Matrix4.identity()..rotateY(angle),
            alignment: Alignment.center,
            child: SizedBox(
              width: widget.width,
              height: widget.height,
              child: isFront ? widget.frontWidget : widget.backWidget,
            ),
          );
        },
      ),
    );
  }
}