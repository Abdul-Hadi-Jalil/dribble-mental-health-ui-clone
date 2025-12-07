import 'package:flutter/material.dart';

class Emojis extends StatelessWidget {
  final String emoji;
  const Emojis({super.key, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue.shade600,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(8),
      child: Text(emoji, style: TextStyle(fontSize: 28)),
    );
  }
}
