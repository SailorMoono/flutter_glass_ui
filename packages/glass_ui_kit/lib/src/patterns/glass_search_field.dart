import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../glass_settings.dart';
import '../tokens.dart';

/// 统一配置的玻璃搜索框。
class GlassSearchField extends StatelessWidget {
  const GlassSearchField({
    super.key,
    this.controller,
    this.placeholder = '搜索',
    this.onChanged,
    this.settings,
  });

  final TextEditingController? controller;
  final String placeholder;
  final ValueChanged<String>? onChanged;
  final LiquidGlassSettings? settings;

  @override
  Widget build(BuildContext context) {
    return GlassSearchBar(
      controller: controller,
      placeholder: placeholder,
      onChanged: onChanged,
      settings: settings ?? clearGlass,
      placeholderStyle: GlassTypography.captionMuted,
      textStyle: GlassTypography.body,
    );
  }
}
