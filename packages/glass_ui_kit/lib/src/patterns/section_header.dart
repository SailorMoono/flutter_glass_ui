import 'package:flutter/material.dart';

import '../tokens.dart';

/// 列表分组标题：左侧标题，右侧数量。
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.count,
    this.countSuffix = '位',
  });

  final String title;
  final int? count;
  final String countSuffix;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: GlassColors.inkSecondary,
          ),
        ),
        const Spacer(),
        if (count != null)
          Text('$count $countSuffix', style: GlassTypography.captionMuted),
      ],
    );
  }
}
