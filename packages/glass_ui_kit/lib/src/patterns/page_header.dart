import 'package:flutter/material.dart';

import '../tokens.dart';

/// 页面大标题区域：眉题 + 主标题 + 尾部信息。
class PageHeader extends StatelessWidget {
  const PageHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow, style: GlassTypography.eyebrow),
        const SizedBox(height: GlassSpacing.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(title, style: GlassTypography.pageTitle),
            const Spacer(),
            if (trailing != null)
              Padding(
                padding: const EdgeInsets.only(bottom: GlassSpacing.sm),
                child: trailing,
              ),
          ],
        ),
      ],
    );
  }
}
