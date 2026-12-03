import 'package:flutter/material.dart';

import '../tokens.dart';

/// 列表为空时的统一占位。
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 46, color: GlassColors.chevron),
        const SizedBox(height: GlassSpacing.lg),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: GlassColors.inkPrimary,
          ),
        ),
        const SizedBox(height: GlassSpacing.sm),
        Text(
          message,
          style: GlassTypography.captionMuted,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
