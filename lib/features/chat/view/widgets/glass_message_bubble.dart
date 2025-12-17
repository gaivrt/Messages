import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/domain/model/message.dart';

class GlassMessageBubble extends StatelessWidget {
  final Message message;
  final bool isMe;

  const GlassMessageBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          // User: "Ocean Blue" Gradient (Classic Premium)
          // Bot: "Frosty Dark" (Subtle transparency)
          color: isMe
              ? const Color(0xFF2A85FF).withOpacity(0.85) // Apple Blue-ish
              : const Color(0xFF3A3A3C).withOpacity(0.7), // iOS Dark Grey Glass
          border: Border.all(
            color: Colors.white.withOpacity(isMe ? 0.2 : 0.1),
            width: 0.5,
          ),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: isMe
                ? const Radius.circular(20)
                : const Radius.circular(4),
            bottomRight: isMe
                ? const Radius.circular(4)
                : const Radius.circular(20),
          ),
        ),
        child: Text(
          message.content,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.4,
            fontFamily: 'SF Pro Text', // Suggest system font feel
          ),
        ),
      ),
    );
  }
}
