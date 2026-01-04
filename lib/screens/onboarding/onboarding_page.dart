import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class _OnboardingPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String lottie;

  const _OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.lottie,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(lottie, height: 260),
          const SizedBox(height: 32),
          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

