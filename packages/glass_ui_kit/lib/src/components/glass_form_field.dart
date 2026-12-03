import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lg;

import '../tokens.dart';

/// 通用玻璃输入框；命名为 InputField 以避开依赖库同名组件。
class GlassInputField extends StatelessWidget {
  const GlassInputField({
    super.key,
    this.controller,
    this.placeholder,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.maxLines = 1,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
    this.settings,
    this.isolated = true,
    this.quality = lg.GlassQuality.premium,
  });

  final TextEditingController? controller;
  final String? placeholder;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int maxLines;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final lg.LiquidGlassSettings? settings;
  final bool isolated;
  final lg.GlassQuality quality;

  @override
  Widget build(BuildContext context) {
    return lg.GlassIsolationScope(
      isolated: isolated,
      defaultQuality: quality,
      child: lg.GlassTextField(
        controller: controller,
        placeholder: placeholder,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        obscureText: obscureText,
        keyboardType: keyboardType,
        maxLines: maxLines,
        enabled: enabled,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        textStyle: GlassTypography.body,
        placeholderStyle: GlassTypography.captionMuted,
        settings: settings,
      ),
    );
  }
}
