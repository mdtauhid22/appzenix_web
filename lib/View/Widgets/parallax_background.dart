// widgets/parallax_background.dart
import 'package:flutter/material.dart';


class ParallaxBackground extends StatelessWidget {
  final Widget child;
  final ScrollController? scrollController;

  const ParallaxBackground({
    super.key,
    required this.child,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    // If no scrollController provided, use PrimaryScrollController
    final controller = scrollController ?? PrimaryScrollController.of(context);

    return Stack(
      children: [
        // Parallax Background Layer
        if (controller != null && controller.hasClients)
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              final offset = controller.offset;
              return Transform.translate(
                offset: Offset(0, -offset * 0.3),
                child: Container(
                  width: double.infinity,
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.blue.withOpacity(0.1),
                        Colors.purple.withOpacity(0.05),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

        // Main Content
        child,
      ],
    );
  }
}