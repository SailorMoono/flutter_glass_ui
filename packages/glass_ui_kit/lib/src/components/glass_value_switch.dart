import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';

/// kit 的玻璃开关。
///
/// 命名为 GlassValueSwitch，避免和依赖库的 GlassSwitch 同名冲突。
class GlassValueSwitch extends StatelessWidget {
  const GlassValueSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.inactiveColor = GlassColors.glassBorder,
    this.thumbColor = Colors.white,
    this.width = 58,
    this.height = 26,
    this.settings,
    this.isolated = true,
    this.quality = lg.GlassQuality.premium,
    this.enableHaptics = true,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeColor;
  final Color inactiveColor;
  final Color thumbColor;
  final double width;
  final double height;
  final lg.LiquidGlassSettings? settings;
  final bool isolated;
  final lg.GlassQuality quality;
  final bool enableHaptics;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return lg.GlassIsolationScope(
      isolated: isolated,
      defaultQuality: quality,
      child: lg.GlassSwitch(
        value: value,
        onChanged: onChanged,
        activeColor: activeColor ?? GlassTokens.of(context).primary,
        inactiveColor: inactiveColor,
        thumbColor: thumbColor,
        width: width,
        height: height,
        settings: settings,
        enableHaptics: enableHaptics,
        semanticLabel: semanticLabel,
      ),
    );
  }
}
