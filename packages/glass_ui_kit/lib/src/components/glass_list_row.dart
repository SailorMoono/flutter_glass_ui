import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';

/// 设置行 / 列表行，统一标题、副标题和左右插槽。
class GlassListRow extends StatelessWidget {
  const GlassListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.titleStyle,
    this.subtitleStyle,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    return lg.GlassListTile(
      title: Text(title, style: titleStyle ?? GlassTypography.cardTitle),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, style: subtitleStyle ?? GlassTypography.caption),
      leading: leading,
      trailing: trailing,
      onTap: onTap,
    );
  }
}
