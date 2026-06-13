// widgets/page_transition.dart
import 'package:flutter/material.dart';

class PageTransition extends PageRouteBuilder {
  final Widget page;
  final TransitionType type;

  PageTransition({
    required this.page,
    this.type = TransitionType.slideUp,
  }) : super(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      switch (type) {
        case TransitionType.fade:
          return FadeTransition(opacity: animation, child: child);
        case TransitionType.slideUp:
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
            child: child,
          );
        case TransitionType.slideRight:
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(-1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
            child: child,
          );
        case TransitionType.scale:
          return ScaleTransition(scale: animation, child: child);
        case TransitionType.rotate:
          return RotationTransition(turns: animation, child: child);
      }
    },
    transitionDuration: const Duration(milliseconds: 500),
  );
}

enum TransitionType {
  fade,
  slideUp,
  slideRight,
  scale,
  rotate,
}