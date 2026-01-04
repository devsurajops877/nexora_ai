import 'package:flutter/material.dart';

class AnimatedBar extends StatelessWidget {
  final int value;

  const AnimatedBar({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value / 100),
      duration: const Duration(milliseconds: 700),
      builder: (context, v, _) {
        return LinearProgressIndicator(value: v);
      },
    );
  }
}

