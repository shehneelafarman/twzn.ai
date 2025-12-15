import 'package:animated_emoji/animated_emoji.dart';
import 'package:flutter/material.dart';

class EmojiContainer extends StatelessWidget {
  final AnimatedEmoji emoji;
  final String number;
  final VoidCallback? onTap;

  const EmojiContainer({
    super.key,
    required this.emoji,
    required this.number,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          emoji,
          const SizedBox(height: 6),
          Text(number, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
