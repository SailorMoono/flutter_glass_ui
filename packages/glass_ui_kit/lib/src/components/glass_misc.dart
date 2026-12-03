import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';

/// 标签 Chip，默认选中色跟随主题令牌。
class GlassTagChip extends StatelessWidget {
  const GlassTagChip({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.selected = false,
    this.settings,
    this.isolated = true,
    this.quality = lg.GlassQuality.premium,
  });

  final String label;
  final Widget? icon;
  final VoidCallback? onTap;
  final bool selected;
  final lg.LiquidGlassSettings? settings;
  final bool isolated;
  final lg.GlassQuality quality;

  @override
  Widget build(BuildContext context) {
    return lg.GlassIsolationScope(
      isolated: isolated,
      defaultQuality: quality,
      child: lg.GlassChip(
        label: label,
        icon: icon,
        onTap: onTap,
        selected: selected,
        selectedColor: GlassTokens.of(context).primary,
        labelStyle: GlassTypography.caption,
        settings: settings,
      ),
    );
  }
}

/// 未读数 / 状态圆点徽章。
class GlassCountBadge extends StatelessWidget {
  const GlassCountBadge({
    super.key,
    required this.child,
    this.count = 0,
    this.position = lg.BadgePosition.topRight,
    this.backgroundColor,
    this.showZero = false,
    this.dotColor,
    this.semanticLabel,
  }) : isDot = false;

  const GlassCountBadge.dot({
    super.key,
    required this.child,
    this.dotColor,
    this.position = lg.BadgePosition.topRight,
    this.semanticLabel,
  })  : count = 0,
        backgroundColor = null,
        showZero = false,
        isDot = true;

  final Widget child;
  final int count;
  final lg.BadgePosition position;
  final Color? backgroundColor;
  final bool showZero;
  final Color? dotColor;
  final String? semanticLabel;
  final bool isDot;

  @override
  Widget build(BuildContext context) {
    if (isDot) {
      return lg.GlassBadge.dot(
        position: position,
        dotColor: dotColor ?? GlassTokens.of(context).primary,
        semanticLabel: semanticLabel,
        child: child,
      );
    }
    return lg.GlassBadge(
      count: count,
      position: position,
      backgroundColor:
          backgroundColor ?? GlassTokens.of(context).primary,
      showZero: showZero,
      semanticLabel: semanticLabel,
      child: child,
    );
  }
}

/// 玻璃分隔线，默认使用令牌描边色。
class GlassSeparator extends StatelessWidget {
  const GlassSeparator({
    super.key,
    this.thickness = 0.5,
    this.indent = 0.0,
    this.endIndent = 0.0,
    this.color,
    this.height,
    this.axis = Axis.horizontal,
  });

  final double thickness;
  final double indent;
  final double endIndent;
  final Color? color;
  final double? height;
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    return lg.GlassDivider(
      thickness: thickness,
      indent: indent,
      endIndent: endIndent,
      color: color ?? GlassColors.glassBorder,
      height: height,
      axis: axis,
    );
  }
}
