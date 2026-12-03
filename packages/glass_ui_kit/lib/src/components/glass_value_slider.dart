import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';

/// kit 的玻璃滑块。
///
/// 特意命名为 GlassValueSlider，避免和依赖库的 GlassSlider 同名冲突。
class GlassValueSlider extends StatelessWidget {
  const GlassValueSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.label,
    this.activeColor,
    this.inactiveColor = GlassColors.glassBorder,
    this.thumbColor = Colors.white,
    this.trackHeight = 6,
    this.thumbRadius = 12,
    this.settings,
    this.isolated = true,
    this.quality = lg.GlassQuality.premium,
  });

  final double value;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;
  final int? divisions;
  final String? label;
  final Color? activeColor;
  final Color inactiveColor;
  final Color thumbColor;
  final double trackHeight;
  final double thumbRadius;
  final lg.LiquidGlassSettings? settings;
  final bool isolated;
  final lg.GlassQuality quality;

  @override
  Widget build(BuildContext context) {
    return lg.GlassIsolationScope(
      isolated: isolated,
      defaultQuality: quality,
      child: lg.GlassSlider(
        value: value,
        onChanged: onChanged,
        onChangeStart: onChangeStart,
        onChangeEnd: onChangeEnd,
        min: min,
        max: max,
        divisions: divisions,
        label: label,
        activeColor: activeColor ?? GlassTokens.of(context).primary,
        inactiveColor: inactiveColor,
        thumbColor: thumbColor,
        trackHeight: trackHeight,
        thumbRadius: thumbRadius,
        settings: settings,
      ),
    );
  }
}
