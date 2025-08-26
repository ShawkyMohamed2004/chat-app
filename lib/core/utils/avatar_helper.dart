import 'package:flutter/material.dart';

class AvatarHelper {
  static const List<Color> avatarColors = [
    Color(0xFF128C7E), // WhatsApp Green
    Color(0xFF388E3C), // Green
    Color(0xFFD32F2F), // Red
    Color(0xFFF57C00), // Orange
    Color(0xFF7B1FA2), // Purple
    Color(0xFF00796B), // Teal
    Color(0xFF5D4037), // Brown
    Color(0xFF25D366), // WhatsApp Light Green
    Color(0xFFE91E63), // Pink
    Color(0xFF795548), // Brown
    Color(0xFFAFB42B), // Lime
    Color(0xFF6A1B9A), // Deep Purple
    Color(0xFF0097A7), // Cyan
    Color(0xFFFBC02D), // Yellow
    Color(0xFFFF5722), // Deep Orange
  ];

  static Color getAvatarColor(String text) {
    if (text.isEmpty) return avatarColors[0];

    // استخدام مجموع قيم ASCII للحروف لتوليد لون ثابت لنفس النص
    int sum = 0;
    for (int i = 0; i < text.length; i++) {
      sum += text.codeUnitAt(i);
    }

    return avatarColors[sum % avatarColors.length];
  }

  static Widget buildAvatar({
    required String name,
    required double radius,
    double fontSize = 18,
  }) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: getAvatarColor(name),
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : 'U',
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
