// widgets/tilt_card.dart
import 'package:flutter/material.dart';

class TiltCard extends StatefulWidget {
  final Widget child;
  final double height;
  final double width;

  const TiltCard({
    super.key,
    required this.child,
    required this.height,
    required this.width,
  });

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard> with SingleTickerProviderStateMixin {
  double _tiltX = 0;
  double _tiltY = 0;
  double _shadowStrength = 0;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onHover: (event) {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final localPosition = box.globalToLocal(event.position);
        final width = widget.width;
        final height = widget.height;

        setState(() {
          _tiltX = ((localPosition.dx - width / 2) / (width / 2)) * 10;
          _tiltY = ((localPosition.dy - height / 2) / (height / 2)) * 10;
          _shadowStrength = 1;
        });
      },
      onExit: (_) {
        setState(() {
          _tiltX = 0;
          _tiltY = 0;
          _shadowStrength = 0;
        });
      },
      child: Transform(
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(_tiltY * 0.0174533)
          ..rotateY(-_tiltX * 0.0174533),
        alignment: FractionalOffset.center,
        child: Container(
          height: widget.height,
          width: widget.width,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3 * _shadowStrength),
                blurRadius: 20 * _shadowStrength,
                spreadRadius: 5 * _shadowStrength,
              ),
            ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}