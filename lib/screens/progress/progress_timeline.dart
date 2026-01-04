import 'package:flutter/material.dart';
import '../../models/progress_model.dart';
import '../../widgets/progress/animated_bar.dart';

class ProgressTimeline extends StatelessWidget {
  final List<ProgressModel> data;

  const ProgressTimeline({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: data.map((e) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              SizedBox(
                width: 80,
                child: Text(
                  "${e.date.day}/${e.date.month}",
                ),
              ),
              Expanded(child: AnimatedBar(value: e.completed)),
              const SizedBox(width: 8),
              Text("${e.completed}%"),
            ],
          ),
        );
      }).toList(),
    );
  }
}

