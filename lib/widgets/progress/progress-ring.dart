import 'package:flutter/material.dart';

class ProgressRing extends StatelessWidget {
  final double percent;

  const ProgressRing({super.key, required this.percent});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: percent,
            strokeWidth: 12,
            backgroundColor: Colors.grey.shade300,
          ),
          Text(
            "${(percent * 100).toInt()}%",
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

