import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';
import 'glass_close_button.dart';

/// 顶部导航栏，和 GlassBottomTabs 配套。
class GlassTopBar extends StatelessWidget {
  const GlassTopBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.centerTitle = true,
    this.onBack,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool centerTitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return lg.GlassAppBar(
      title: Text(title, style: GlassTypography.cardTitle),
      leading: leading ??
          (onBack == null
              ? null
              : GlassCloseButton(
                  icon: Icons.arrow_back_ios_new,
                  semanticLabel: '返回',
                  onTap: onBack!,
                )),
      actions: actions,
      centerTitle: centerTitle,
    );
  }
}
