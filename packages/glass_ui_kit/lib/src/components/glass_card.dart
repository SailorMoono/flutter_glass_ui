import 'package:flutter/material.dart';

import '../tokens.dart';

/// 通用玻璃卡片：不带任何业务模型，只负责外观与点击行为。
///
/// 特意命名为 GlassSurfaceCard，避免与 liquid_glass_widgets 自带的
/// GlassCard 产生同名冲突。
class GlassSurfaceCard extends StatelessWidget {
  const GlassSurfaceCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(
      horizontal: GlassSpacing.lg,
      vertical: GlassSpacing.lg,
    ),
    this.margin = const EdgeInsets.only(bottom: GlassSpacing.sm),
    this.borderRadius = GlassRadii.md,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final double borderRadius;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final surface = Material(
      color: GlassColors.glassFill,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: const BorderSide(color: GlassColors.glassBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? Padding(padding: padding, child: child)
          : InkWell(
              onTap: onTap,
              child: Padding(padding: padding, child: child),
            ),
    );

    final result = Padding(padding: margin, child: surface);
    if (semanticLabel == null) return result;
    return Semantics(label: semanticLabel, child: result);
  }
}
