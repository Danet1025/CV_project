import 'package:flutter/material.dart';

class SkillBar extends StatelessWidget {
  final String skill;
  final double level;

  const SkillBar({super.key, required this.skill, required this.level});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(skill),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: level,
            minHeight: 8,
          ),
        ],
      ),
    );
  }
}
