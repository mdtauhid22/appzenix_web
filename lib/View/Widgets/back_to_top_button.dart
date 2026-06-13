// widgets/back_to_top_button.dart
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class BackToTopButton extends StatelessWidget {
  final ScrollController? scrollController;

  const BackToTopButton({super.key, this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 30,
      right: 30,
      child: FadeInRight(
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () {
              _scrollToTop(context);
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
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
              child: const Icon(
                Icons.arrow_upward,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _scrollToTop(BuildContext context) {
    // Method 1: Using Scrollable.ensureVisible with a GlobalKey
    // You need to pass a GlobalKey from the parent widget

    // Method 2: Using ScrollController (Recommended)
    if (scrollController != null && scrollController!.hasClients) {
      scrollController!.animateTo(
        0,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    } else {
      // Method 3: Fallback - Find the first scrollable in the tree
      try {
        final ScrollableState scrollableState = Scrollable.of(context);
        scrollableState.position.animateTo(
          0,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutCubic,
        );
      } catch (e) {
        debugPrint("Error scrolling to top: $e");
      }
    }
  }
}