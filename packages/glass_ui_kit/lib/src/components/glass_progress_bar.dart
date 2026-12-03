import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';

/// kit 的线性玻璃进度条；value 为 null 时显示不确定进度。
class GlassProgressBar extends StatelessWidget {
  const GlassProgressBar({
    super.key,
    this.value,
    this.height = 6,
    this.minWidth = 200,
    this.color,
    this.backgroundColor = GlassColors.glassBorder,
    this.settings,
    this.isolated = true,
    this.quality = lg.GlassQuality.premium,
    this.semanticLabel,
  });

  final double? value;
  final double height;
  final double minWidth;
  final Color? color;
  final Color backgroundColor;
  final lg.LiquidGlassSettings? settings;
  final bool isolated;
  final lg.GlassQuality quality;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return lg.GlassIsolationScope(
      isolated: isolated,
      defaultQuality: quality,
      child: lg.GlassProgressIndicator.linear(
        value: value,
        height: height,
        minWidth: minWidth,
        color: color ?? GlassTokens.of(context).primary,
        backgroundColor: backgroundColor,
        settings: settings,
        semanticLabel: semanticLabel,
      ),
    );
  }
}
