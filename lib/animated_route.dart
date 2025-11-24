import 'package:flutter/material.dart';

class AnimatedRoute extends PageRouteBuilder {
  final Widget page;

  AnimatedRoute({required this.page})
      : super(
          transitionDuration: Duration(milliseconds: 450),
          reverseTransitionDuration: Duration(milliseconds: 350),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // ===== Animation Type: Slide From Right =====
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.easeInOut));

            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        );
}
