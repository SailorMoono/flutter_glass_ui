import 'package:flutter/material.dart';

/// 文字头像：传入首字和颜色即可，不依赖联系人模型。
class GlassAvatar extends StatelessWidget {
  const GlassAvatar({
    super.key,
    required this.label,
    required this.color,
    this.radius = 25,
  });

  final String label;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: color.withValues(alpha: 0.15),
      child: Text(
        label.isEmpty ? '?' : label.substring(0, 1),
        style: TextStyle(
          color: color,
          fontSize: radius * 0.72,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
