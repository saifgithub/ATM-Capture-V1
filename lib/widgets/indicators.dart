import 'package:flutter/material.dart';

class LevelIndicator extends StatelessWidget {
  final bool isLevel;
  const LevelIndicator({super.key, required this.isLevel});
  @override
  Widget build(BuildContext context) {
    return Icon(Icons.horizontal_rule, color: isLevel ? Colors.green : Colors.grey, size: 32);
  }
}

class SharpnessIndicator extends StatelessWidget {
  final bool isSharp;
  const SharpnessIndicator({super.key, required this.isSharp});
  @override
  Widget build(BuildContext context) {
    return Icon(Icons.center_focus_strong, color: isSharp ? Colors.green : Colors.amber, size: 32);
  }
}
